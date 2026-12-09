package IDP_Jonas.reduce;

import IDP_Jonas.state.DatabaseState;
import IDP_Jonas.state.StateDiff;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

/**
 * Resets a database to the baseline taken when the resetter was created, without restarting the container.
 * <p>
 * Drops everything a migration can create and compares a full snapshot against the baseline. If something is left,
 * tries a hard reset (recreates {@code public}), and if that doesn't help either, restarts the container. Without a
 * restart callback it throws instead, so nothing is ever run on a dirty database.
 */
public final class DatabaseResetter {

    public static final class ResetFailedException extends IllegalStateException {
        public ResetFailedException(String message) {
            super(message);
        }
    }

    private static final String NAMES_OF_DATABASES = "SELECT datname FROM pg_database";
    private static final String NAMES_OF_ROLES = "SELECT rolname FROM pg_roles";
    private static final String NAMES_OF_SCHEMAS = "SELECT nspname FROM pg_namespace";
    private static final String NAMES_OF_EXTENSIONS = "SELECT extname FROM pg_extension";
    private static final String NAMES_OF_EVENT_TRIGGERS = "SELECT evtname FROM pg_event_trigger";
    private static final String NAMES_OF_PUBLICATIONS = "SELECT pubname FROM pg_publication";
    private static final String PUBLIC_RELATIONS = """
            SELECT c.relname AS name, c.relkind::text AS kind
            FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
            WHERE n.nspname = 'public' AND c.relkind IN ('r', 'p', 'v', 'm', 'S', 'f', 'c')
            """;
    private static final String PUBLIC_ROUTINES = """
            SELECT p.proname AS name, pg_get_function_identity_arguments(p.oid) AS arguments
            FROM pg_proc p JOIN pg_namespace n ON n.oid = p.pronamespace
            WHERE n.nspname = 'public'
            """;
    private static final String PUBLIC_TYPES = """
            SELECT t.typname AS name, t.typtype::text AS kind
            FROM pg_type t JOIN pg_namespace n ON n.oid = t.typnamespace
            WHERE n.nspname = 'public' AND t.typtype IN ('e', 'd', 'r', 'm', 'b')
            """;
    private static final String PUBLIC_COMMENT =
            "SELECT obj_description(oid, 'pg_namespace') FROM pg_namespace WHERE nspname = 'public'";

    private final NamedParameterJdbcTemplate template;
    private final JdbcTemplate jdbc;
    private final Runnable restart;
    private DatabaseState baseline;
    private Set<String> baselineDatabases;
    private Set<String> baselineRoles;
    private Set<String> baselineSchemas;
    private Set<String> baselineExtensions;
    private Set<String> baselineEventTriggers;
    private Set<String> baselinePublications;
    /** Comment on {@code public} in the baseline: Postgres has "standard public schema", Cedar has none. */
    private String baselinePublicComment;
    private int resets;
    private int hardResets;
    private int restarts;

    public DatabaseResetter(NamedParameterJdbcTemplate template) {
        this(template, null);
    }

    // call on a fresh database; restart may be null
    public DatabaseResetter(NamedParameterJdbcTemplate template, Runnable restart) {
        this.template = template;
        this.jdbc = template.getJdbcTemplate();
        this.restart = restart;
        captureBaseline();
    }

    private void captureBaseline() {
        baseline = new DatabaseState(template);
        baselineDatabases = names(NAMES_OF_DATABASES);
        baselineRoles = names(NAMES_OF_ROLES);
        baselineSchemas = names(NAMES_OF_SCHEMAS);
        baselineExtensions = names(NAMES_OF_EXTENSIONS);
        baselineEventTriggers = names(NAMES_OF_EVENT_TRIGGERS);
        baselinePublications = names(NAMES_OF_PUBLICATIONS);
        List<String> comment = strings(PUBLIC_COMMENT);
        baselinePublicComment = comment.isEmpty() ? null : comment.get(0);
    }

    public DatabaseState reset() {
        resets++;
        List<String> errors = new ArrayList<>();
        softReset(errors);
        DatabaseState state = new DatabaseState(template);
        StateDiff difference = state.diff(baseline);
        Set<String> leftoverDatabases = added(NAMES_OF_DATABASES, baselineDatabases);
        if (difference.isEmpty() && leftoverDatabases.isEmpty()) {
            return state;
        }

        hardResets++;
        hardReset(errors);
        softReset(errors);
        state = new DatabaseState(template);
        difference = state.diff(baseline);
        leftoverDatabases = added(NAMES_OF_DATABASES, baselineDatabases);
        if (difference.isEmpty() && leftoverDatabases.isEmpty()) {
            return state;
        }
        String failure = "Reset did not restore the baseline.\n" + difference.describe()
                + (leftoverDatabases.isEmpty() ? "" : "Databases still there: " + leftoverDatabases + "\n")
                + (errors.isEmpty() ? "" : "Failed reset statements:\n  " + String.join("\n  ", errors));
        if (restart == null) {
            throw new ResetFailedException(failure);
        }

        // a freshly started container is clean by definition, so it becomes the new baseline
        System.out.println("Restarting the container, reset failed: " + failure.lines().limit(3).toList());
        restarts++;
        restart.run();
        captureBaseline();
        return baseline;
    }

    public int resets() {
        return resets;
    }

    public DatabaseState baseline() {
        return baseline;
    }

    public void resetCounters() {
        resets = 0;
        hardResets = 0;
        restarts = 0;
    }

    public int hardResets() {
        return hardResets;
    }

    public int restarts() {
        return restarts;
    }

    private void softReset(List<String> errors) {
        // first, so objects owned by the new roles in those databases don't block DROP ROLE
        for (String database : added(NAMES_OF_DATABASES, baselineDatabases)) {
            dropDatabase(database, errors);
        }
        Set<String> newRoles = added(NAMES_OF_ROLES, baselineRoles);
        for (String role : newRoles) {
            execute("DROP OWNED BY " + quote(role) + " CASCADE", errors);
        }
        for (String trigger : added(NAMES_OF_EVENT_TRIGGERS, baselineEventTriggers)) {
            execute("DROP EVENT TRIGGER IF EXISTS " + quote(trigger) + " CASCADE", errors);
        }
        for (String publication : added(NAMES_OF_PUBLICATIONS, baselinePublications)) {
            execute("DROP PUBLICATION IF EXISTS " + quote(publication) + " CASCADE", errors);
        }
        for (String schema : added(NAMES_OF_SCHEMAS, baselineSchemas)) {
            execute("DROP SCHEMA IF EXISTS " + quote(schema) + " CASCADE", errors);
        }
        for (String extension : added(NAMES_OF_EXTENSIONS, baselineExtensions)) {
            execute("DROP EXTENSION IF EXISTS " + quote(extension) + " CASCADE", errors);
        }
        for (Map<String, Object> relation : rows(PUBLIC_RELATIONS)) {
            String keyword = switch (String.valueOf(relation.get("kind"))) {
                case "v" -> "VIEW";
                case "m" -> "MATERIALIZED VIEW";
                case "S" -> "SEQUENCE";
                case "f" -> "FOREIGN TABLE";
                case "c" -> "TYPE";
                default -> "TABLE";
            };
            execute("DROP " + keyword + " IF EXISTS public." + quote(relation.get("name")) + " CASCADE", errors);
        }
        for (Map<String, Object> routine : rows(PUBLIC_ROUTINES)) {
            execute("DROP ROUTINE IF EXISTS public." + quote(routine.get("name"))
                    + "(" + routine.get("arguments") + ") CASCADE", errors);
        }
        for (Map<String, Object> type : rows(PUBLIC_TYPES)) {
            String keyword = "d".equals(String.valueOf(type.get("kind"))) ? "DOMAIN" : "TYPE";
            execute("DROP " + keyword + " IF EXISTS public." + quote(type.get("name")) + " CASCADE", errors);
        }
        for (String role : newRoles) {
            execute("DROP ROLE IF EXISTS " + quote(role), errors);
        }
    }

    /**
     * Recreates public with the Postgres 16 defaults; also undoes changed privileges and comments on it. The comment
     * is restored as it was in the baseline, because Cedar has none.
     */
    private void hardReset(List<String> errors) {
        // settings for new sessions (ALTER DATABASE / ALTER ROLE ... SET) would carry over to the next migration
        List<String> database = strings("SELECT current_database()");
        if (!database.isEmpty()) {
            execute("ALTER DATABASE " + quote(database.get(0)) + " RESET ALL", errors);
        }
        execute("ALTER ROLE CURRENT_USER RESET ALL", errors);
        execute("DROP SCHEMA IF EXISTS public CASCADE", errors);
        execute("CREATE SCHEMA public", errors);
        execute("ALTER SCHEMA public OWNER TO pg_database_owner", errors);
        execute("GRANT USAGE ON SCHEMA public TO PUBLIC", errors);
        execute("COMMENT ON SCHEMA public IS " + (baselinePublicComment == null
                ? "NULL" : "'" + baselinePublicComment.replace("'", "''") + "'"), errors);
    }

    /** FORCE ends open sessions on the database; plain DROP DATABASE is the fallback if FORCE is rejected. */
    private void dropDatabase(String database, List<String> errors) {
        List<String> forceErrors = new ArrayList<>();
        execute("DROP DATABASE IF EXISTS " + quote(database) + " WITH (FORCE)", forceErrors);
        if (!forceErrors.isEmpty()) {
            errors.addAll(forceErrors);
            execute("DROP DATABASE IF EXISTS " + quote(database), errors);
        }
    }

    private Set<String> added(String namesQuery, Set<String> baselineNames) {
        Set<String> current = names(namesQuery);
        current.removeAll(baselineNames);
        return current;
    }

    private Set<String> names(String sql) {
        return new HashSet<>(strings(sql));
    }

    private List<String> strings(String sql) {
        try {
            List<String> values = new ArrayList<>(jdbc.queryForList(sql, String.class));
            values.removeIf(Objects::isNull);
            return values;
        } catch (RuntimeException e) {
            return List.of();
        }
    }

    private List<Map<String, Object>> rows(String sql) {
        try {
            return jdbc.queryForList(sql);
        } catch (RuntimeException e) {
            return List.of();
        }
    }

    private void execute(String sql, List<String> errors) {
        try {
            jdbc.execute(sql);
        } catch (RuntimeException e) {
            errors.add(sql + " -> " + e.getMessage());
        }
    }

    private static String quote(Object identifier) {
        return '"' + String.valueOf(identifier).replace("\"", "\"\"") + '"';
    }
}
