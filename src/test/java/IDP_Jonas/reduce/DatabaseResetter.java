package IDP_Jonas.reduce;

import IDP_Jonas.state.DatabaseState;
import IDP_Jonas.state.StateDiff;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Brings a database back to the state it had when this resetter was created, without restarting the container.
 * <p>
 * The reset drops everything a migration can add (roles, schemas, extensions, objects in {@code public}, event
 * triggers, publications), then takes a full catalog snapshot and compares it with the baseline snapshot. If they
 * differ, it tries again with a hard reset that also recreates {@code public}; if that still differs it throws, so a
 * candidate is never judged on a dirty database. The verified snapshot is returned and serves as the "before" state.
 */
public final class DatabaseResetter {

    public static final class ResetFailedException extends IllegalStateException {
        public ResetFailedException(String message) {
            super(message);
        }
    }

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

    private final NamedParameterJdbcTemplate template;
    private final JdbcTemplate jdbc;
    private final DatabaseState baseline;
    private final Set<String> baselineRoles;
    private final Set<String> baselineSchemas;
    private final Set<String> baselineExtensions;
    private final Set<String> baselineEventTriggers;
    private final Set<String> baselinePublications;
    private int resets;
    private int hardResets;

    /** Captures the baseline; call this on a fresh database. */
    public DatabaseResetter(NamedParameterJdbcTemplate template) {
        this.template = template;
        this.jdbc = template.getJdbcTemplate();
        this.baseline = new DatabaseState(template);
        this.baselineRoles = names(NAMES_OF_ROLES);
        this.baselineSchemas = names(NAMES_OF_SCHEMAS);
        this.baselineExtensions = names(NAMES_OF_EXTENSIONS);
        this.baselineEventTriggers = names(NAMES_OF_EVENT_TRIGGERS);
        this.baselinePublications = names(NAMES_OF_PUBLICATIONS);
    }

    /** @return the verified catalog state after the reset, equal to the baseline */
    public DatabaseState reset() {
        resets++;
        List<String> errors = new ArrayList<>();
        softReset(errors);
        DatabaseState state = new DatabaseState(template);
        StateDiff difference = state.diff(baseline);
        if (difference.isEmpty()) {
            return state;
        }

        hardResets++;
        hardReset(errors);
        softReset(errors);
        state = new DatabaseState(template);
        difference = state.diff(baseline);
        if (difference.isEmpty()) {
            return state;
        }
        throw new ResetFailedException("Reset did not restore the baseline.\n" + difference.describe()
                + (errors.isEmpty() ? "" : "Failed reset statements:\n  " + String.join("\n  ", errors)));
    }

    public int resets() {
        return resets;
    }

    public int hardResets() {
        return hardResets;
    }

    private void softReset(List<String> errors) {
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

    /** Recreates public with the Postgres 16 defaults; also undoes changed privileges and comments on it. */
    private void hardReset(List<String> errors) {
        execute("DROP SCHEMA IF EXISTS public CASCADE", errors);
        execute("CREATE SCHEMA public", errors);
        execute("ALTER SCHEMA public OWNER TO pg_database_owner", errors);
        execute("GRANT USAGE ON SCHEMA public TO PUBLIC", errors);
        execute("COMMENT ON SCHEMA public IS 'standard public schema'", errors);
    }

    private Set<String> added(String namesQuery, Set<String> baselineNames) {
        Set<String> current = names(namesQuery);
        current.removeAll(baselineNames);
        return current;
    }

    /** Catalog tables Cedar does not have simply count as empty. */
    private Set<String> names(String sql) {
        try {
            return new HashSet<>(jdbc.queryForList(sql, String.class));
        } catch (RuntimeException e) {
            return new HashSet<>();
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
