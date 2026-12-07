package IDP_Jonas.state;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;
import org.springframework.dao.DataAccessException;
import org.springframework.jdbc.core.ConnectionCallback;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.ResultSetExtractor;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.regex.Pattern;
import java.time.Duration;
import java.util.stream.Collectors;

/**
 * What the catalog can't show: the rows in the user tables, and whether privileges and constraints are enforced.
 * Part of every {@link DatabaseState}, so the delta, the diff and the bug signatures work as for the catalog queries.
 *
 * <ul>
 *     <li>{@value #TABLE_DATA}: one row per cell of every user table: schema, table, row key (the primary key, or the
 *     whole row for a table without one), column, and the value under the name of its type (e.g. {@code numeric}), so
 *     the signature of a different value is the type, e.g. {@code tableData / VALUE_DIFF / [numeric]}. Floats and JSON
 *     are compared by value, not by text. A table with more than {@link #maxRowsPerTable} rows is compared by its row
 *     count only.</li>
 *     <li>{@value #PRIVILEGE_ENFORCEMENT}: for every role that is no superuser and every user table (and view):
 *     {@code SET ROLE}, a {@code SELECT count(*)}, and an {@code INSERT}, {@code UPDATE} and {@code DELETE} that touch
 *     no row ({@code WHERE false}), each {@code allowed}, {@code denied} (42501) or {@code unclear} (another error,
 *     no difference). Only with a Cedar license, see {@link #PRIVILEGE_PROBES}.</li>
 *     <li>{@value #CONSTRAINT_ENFORCEMENT}: for every table with rows, in a transaction that is rolled back: one of its
 *     rows inserted again ({@code duplicate_row}, a primary key or unique constraint must reject it), and per column
 *     a copy of a row with NULL in that column ({@code null_value}, NOT NULL must reject it). The SQLSTATE or
 *     {@code ok}. All values are copied (identity columns with {@code OVERRIDING SYSTEM VALUE}), so no sequence
 *     advances.</li>
 * </ul>
 * {@code -Dcompare.data=false} and {@code -Dcompare.probes=false} turn the parts off.
 */
public final class DataSnapshot {

    public static final String TABLE_DATA = "tableData";
    public static final String PRIVILEGE_ENFORCEMENT = "privilegeEnforcement";
    public static final String CONSTRAINT_ENFORCEMENT = "constraintEnforcement";

    static final boolean DATA_ENABLED = !"false".equalsIgnoreCase(System.getProperty("compare.data"));
    static final boolean PROBES_ENABLED = !"false".equalsIgnoreCase(System.getProperty("compare.probes"));
    /**
     * CedarDB without a license (Community Edition) neither grants nor checks privileges, so the privilege probes
     * only run with {@code MY_LICENSE_KEY}; {@code -Dcompare.privileges=true|false} decides explicitly.
     */
    static final boolean PRIVILEGE_PROBES = PROBES_ENABLED && Boolean.parseBoolean(System.getProperty(
            "compare.privileges", String.valueOf(!isBlank(System.getenv("MY_LICENSE_KEY")))));
    static int maxRowsPerTable = Integer.getInteger("compare.maxRowsPerTable", 1000);
    private static final int MAX_TABLES = Integer.getInteger("compare.maxTables", 50);
    private static final int MAX_CELLS = Integer.getInteger("compare.maxCells", 50_000);
    private static final int MAX_PRIVILEGE_PROBES = Integer.getInteger("compare.maxPrivilegeProbes", 40);
    private static final int MAX_NULL_PROBES = Integer.getInteger("compare.maxNullProbes", 40);
    private static final int PROBE_TIMEOUT_SECONDS = 20;

    private static final String NO_KEY = "*";
    private static final String ROW_COUNT = "row_count";
    private static final ObjectMapper JSON = new ObjectMapper()
            .configure(SerializationFeature.ORDER_MAP_ENTRIES_BY_KEYS, true);

    private static final String USER_SCHEMAS = "n.nspname NOT IN ('pg_catalog', 'information_schema', 'pg_toast')";
    private static final String TABLES = """
            SELECT n.nspname AS schema_name, c.relname AS table_name, c.relkind AS kind
            FROM pg_class c
            JOIN pg_namespace n ON n.oid = c.relnamespace
            WHERE c.relkind IN ('r', 'm', 'v') AND %s
            ORDER BY n.nspname, c.relname
            """.formatted(USER_SCHEMAS);
    private static final String COLUMNS = """
            SELECT n.nspname AS schema_name, c.relname AS table_name, a.attname AS column_name,
                   a.attgenerated AS generated, a.attidentity AS identity
            FROM pg_attribute a
            JOIN pg_class c ON c.oid = a.attrelid
            JOIN pg_namespace n ON n.oid = c.relnamespace
            WHERE c.relkind = 'r' AND a.attnum > 0 AND NOT a.attisdropped AND %s
            ORDER BY n.nspname, c.relname, a.attnum
            """.formatted(USER_SCHEMAS);
    private static final String PRIMARY_KEYS = """
            SELECT n.nspname AS schema_name, c.relname AS table_name, a.attname AS column_name
            FROM pg_index i
            JOIN pg_class c ON c.oid = i.indrelid
            JOIN pg_namespace n ON n.oid = c.relnamespace
            JOIN pg_attribute a ON a.attrelid = c.oid AND a.attnum = ANY (i.indkey)
            WHERE i.indisprimary AND %s
            ORDER BY n.nspname, c.relname, a.attnum
            """.formatted(USER_SCHEMAS);
    private static final String ROLES = """
            SELECT rolname FROM pg_roles WHERE NOT rolsuper AND rolname NOT LIKE 'pg\\_%' ORDER BY rolname
            """;

    private DataSnapshot() {
    }

    public static List<String> keyColumnsFor(String key) {
        return switch (key) {
            case TABLE_DATA -> List.of("table_schema", "table_name", "row_key", "column_name");
            case PRIVILEGE_ENFORCEMENT -> List.of("role_name", "table_schema", "table_name");
            case CONSTRAINT_ENFORCEMENT -> List.of("table_schema", "table_name", "column_name");
            default -> List.of();
        };
    }

    /**
     * Cedar can guarantee NOT NULL where PostgreSQL can't (see {@code SystemCatalogQuery.stricterInCedarFor}), so a
     * NULL that only Cedar rejects is no difference.
     */
    /**
     * Types whose values differ between the databases although both are right: the time of {@code DEFAULT now()} (the
     * runs are seconds apart) and {@code gen_random_uuid()}. They are not part of the row key, and their values count as
     * the same if they are at most {@link #TIME_TOLERANCE} apart (times) or both not null (UUIDs).
     */
    static final Set<String> VOLATILE_TYPES = Set.of("timestamp", "timestamptz", "time", "timetz", "uuid");
    static final Duration TIME_TOLERANCE = Duration.ofMinutes(15);

    public static List<StateDiff.Tolerance> tolerancesFor(String key) {
        if (PRIVILEGE_ENFORCEMENT.equals(key)) {
            java.util.function.BiPredicate<Object, Object> eitherUnclear = (postgres, cedar) -> unclear(postgres) || unclear(cedar);
            return List.of(new StateDiff.Tolerance("select", eitherUnclear), new StateDiff.Tolerance("insert", eitherUnclear),
                    new StateDiff.Tolerance("update", eitherUnclear), new StateDiff.Tolerance("delete", eitherUnclear));
        }
        if (!TABLE_DATA.equals(key)) {
            return List.of();
        }
        return List.of(
                new StateDiff.Tolerance("timestamp", DataSnapshot::closeInTime),
                new StateDiff.Tolerance("timestamptz", DataSnapshot::closeInTime),
                new StateDiff.Tolerance("time", DataSnapshot::closeInTime),
                new StateDiff.Tolerance("timetz", DataSnapshot::closeInTime),
                new StateDiff.Tolerance("uuid", (postgres, cedar) -> postgres != null && cedar != null));
    }

    private static final Pattern DATE_TIME = Pattern.compile(
            "(?:(\\d{4,})-(\\d{2})-(\\d{2})[ T])?(\\d{2}):(\\d{2}):(\\d{2})(?:\\.(\\d{1,9}))?([+-]\\d{2}(?::?\\d{2})?)?( BC)?");

    /** Two times (or timestamps) at most {@link #TIME_TOLERANCE} apart; for times of day around midnight too. */
    static boolean closeInTime(Object postgres, Object cedar) {
        if (postgres == null || cedar == null) {
            return false;
        }
        Long first = seconds(postgres.toString());
        Long second = seconds(cedar.toString());
        if (first == null || second == null) {
            return false;
        }
        long difference = Math.abs(first - second);
        boolean timeOfDay = !postgres.toString().contains("-") || postgres.toString().indexOf(':') < 4;
        if (timeOfDay) {
            difference = Math.min(difference, 86_400 - difference);
        }
        return difference <= TIME_TOLERANCE.toSeconds();
    }

    /** Seconds since the epoch (or since midnight for a time of day), ignoring fractions; null if unparsable. */
    private static Long seconds(String text) {
        java.util.regex.Matcher matcher = DATE_TIME.matcher(text.strip());
        if (!matcher.matches()) {
            return null;
        }
        long seconds = Long.parseLong(matcher.group(4)) * 3600 + Long.parseLong(matcher.group(5)) * 60
                + Long.parseLong(matcher.group(6));
        if (matcher.group(8) != null) {
            String offset = matcher.group(8).replace(":", "");
            int sign = offset.startsWith("-") ? -1 : 1;
            int hours = Integer.parseInt(offset.substring(1, 3));
            int minutes = offset.length() >= 5 ? Integer.parseInt(offset.substring(3, 5)) : 0;
            seconds -= sign * (hours * 3600L + minutes * 60L);
        }
        if (matcher.group(1) != null) {
            try {
                seconds += java.time.LocalDate.of(Integer.parseInt(matcher.group(1)), Integer.parseInt(matcher.group(2)),
                        Integer.parseInt(matcher.group(3))).toEpochDay() * 86_400;
            } catch (java.time.DateTimeException e) {
                return null;
            }
        }
        return seconds;
    }

    public static List<StateDiff.StricterInCedar> stricterInCedarFor(String key) {
        if (CONSTRAINT_ENFORCEMENT.equals(key)) {
            return List.of(new StateDiff.StricterInCedar("null_value", "ok", "23502"),
                    new StateDiff.StricterInCedar("null_value", "23505", "23502"));
        }
        return List.of();
    }

    record Table(String schema, String name, String kind) {
        String qualified() {
            return quote(schema) + "." + quote(name);
        }
    }

    /**
     * @param insertable    not a generated column
     * @param identityAlways {@code GENERATED ALWAYS AS IDENTITY}: an INSERT with a value for it needs
     *                       {@code OVERRIDING SYSTEM VALUE}
     */
    record Column(String name, boolean insertable, boolean identityAlways) {
    }

    /**
     * Adds the rows of every enabled part to {@code data}; a part that fails goes to {@code errors} instead, like a
     * failing catalog query.
     */
    static void capture(NamedParameterJdbcTemplate template, Map<String, List<Map<String, Object>>> data,
                        Map<String, String> errors) {
        if (!DATA_ENABLED && !PROBES_ENABLED) {
            return;
        }
        MapSqlParameterSource params = new MapSqlParameterSource();
        List<Table> tables;
        Map<String, List<Column>> columns = new LinkedHashMap<>();
        Map<String, List<String>> primaryKeys = new LinkedHashMap<>();
        List<String> roles;
        try {
            tables = template.queryForList(TABLES, params).stream()
                    .map(row -> new Table(text(row.get("schema_name")), text(row.get("table_name")),
                            text(row.get("kind"))))
                    .toList();
            for (Map<String, Object> row : template.queryForList(COLUMNS, params)) {
                columns.computeIfAbsent(tableKey(row), k -> new ArrayList<>()).add(new Column(
                        text(row.get("column_name")), isBlank(row.get("generated")),
                        "a".equals(text(row.get("identity")))));
            }
            for (Map<String, Object> row : template.queryForList(PRIMARY_KEYS, params)) {
                primaryKeys.computeIfAbsent(tableKey(row), k -> new ArrayList<>()).add(text(row.get("column_name")));
            }
            roles = PRIVILEGE_PROBES ? template.queryForList(ROLES, params).stream()
                    .map(row -> text(row.get("rolname"))).toList() : List.of();
        } catch (DataAccessException e) {
            String error = DatabaseState.firstLine(e);
            if (DATA_ENABLED) {
                errors.put(TABLE_DATA, error);
            }
            if (PRIVILEGE_PROBES) {
                errors.put(PRIVILEGE_ENFORCEMENT, error);
            }
            if (PROBES_ENABLED) {
                errors.put(CONSTRAINT_ENFORCEMENT, error);
            }
            return;
        }
        if (tables.isEmpty()) {
            // nothing to look at, and the common case for the snapshot of a fresh database
            if (DATA_ENABLED) {
                data.put(TABLE_DATA, List.of());
            }
            if (PRIVILEGE_PROBES) {
                data.put(PRIVILEGE_ENFORCEMENT, List.of());
            }
            if (PROBES_ENABLED) {
                data.put(CONSTRAINT_ENFORCEMENT, List.of());
            }
            return;
        }
        List<Table> limited = tables.size() > MAX_TABLES ? tables.subList(0, MAX_TABLES) : tables;
        JdbcTemplate jdbc = template.getJdbcTemplate();
        if (DATA_ENABLED) {
            run(TABLE_DATA, data, errors, () -> tableData(jdbc, limited, primaryKeys));
        }
        if (PRIVILEGE_PROBES) {
            run(PRIVILEGE_ENFORCEMENT, data, errors, () -> privilegeProbes(jdbc, limited, columns, roles));
        }
        if (PROBES_ENABLED) {
            run(CONSTRAINT_ENFORCEMENT, data, errors, () -> constraintProbes(jdbc, limited, columns));
        }
    }

    private interface Part {
        List<Map<String, Object>> rows();
    }

    private static void run(String key, Map<String, List<Map<String, Object>>> data, Map<String, String> errors,
                            Part part) {
        try {
            data.put(key, part.rows());
        } catch (DataAccessException e) {
            errors.put(key, DatabaseState.firstLine(e));
        }
    }

    // ---------------------------------------------------------------- table data

    private static List<Map<String, Object>> tableData(JdbcTemplate jdbc, List<Table> tables,
                                                       Map<String, List<String>> primaryKeys) {
        List<Map<String, Object>> cells = new ArrayList<>();
        for (Table table : tables) {
            if (table.kind().equals("v")) {
                continue;
            }
            Long count = jdbc.queryForObject("SELECT count(*) FROM " + table.qualified(), Long.class);
            if (count == null || count > maxRowsPerTable || cells.size() + count > MAX_CELLS) {
                cells.add(cell(table, NO_KEY, NO_KEY, ROW_COUNT, String.valueOf(count)));
                continue;
            }
            List<String> keyColumns = primaryKeys.getOrDefault(table.schema() + "." + table.name(), List.of());
            jdbc.query("SELECT * FROM " + table.qualified(), (ResultSetExtractor<Void>) resultSet -> {
                ResultSetMetaData meta = resultSet.getMetaData();
                while (resultSet.next()) {
                    Map<String, String> values = new LinkedHashMap<>();
                    Map<String, String> types = new LinkedHashMap<>();
                    for (int i = 1; i <= meta.getColumnCount(); i++) {
                        String type = meta.getColumnTypeName(i);
                        String column = meta.getColumnLabel(i);
                        values.put(column, normalizeValue(type, resultSet.getString(i)));
                        types.put(column, type == null ? "unknown" : type.toLowerCase());
                    }
                    // the primary key; or, without one (or with a key of now() or a random UUID), every column whose
                    // value is the same in both databases
                    boolean stableKey = !keyColumns.isEmpty() && values.keySet().containsAll(keyColumns)
                            && keyColumns.stream().noneMatch(column -> VOLATILE_TYPES.contains(types.get(column)));
                    String rowKey = stableKey
                            ? keyColumns.stream().map(values::get).map(String::valueOf).collect(Collectors.joining("|"))
                            : "(" + values.keySet().stream()
                                    .filter(column -> !VOLATILE_TYPES.contains(types.get(column)))
                                    .map(column -> String.valueOf(values.get(column)))
                                    .collect(Collectors.joining(",")) + ")";
                    values.forEach((column, value) ->
                            cells.add(cell(table, rowKey, column, types.get(column), value)));
                }
                return null;
            });
        }
        return cells;
    }

    private static Map<String, Object> cell(Table table, String rowKey, String column, String type, String value) {
        Map<String, Object> cell = new LinkedHashMap<>();
        cell.put("table_schema", table.schema());
        cell.put("table_name", table.name());
        cell.put("row_key", rowKey);
        cell.put("column_name", column);
        cell.put(type, value);
        return cell;
    }

    /** Floats by their value (the text depends on extra_float_digits), JSON by its content (not its formatting). */
    static String normalizeValue(String type, String value) {
        if (value == null || type == null) {
            return value;
        }
        try {
            return switch (type.toLowerCase()) {
                case "float4", "float8" -> {
                    double number = Double.parseDouble(value);
                    yield type.equalsIgnoreCase("float4") ? Float.toString((float) number) : Double.toString(number);
                }
                case "json", "jsonb" -> JSON.writeValueAsString(sorted(JSON.readTree(value)));
                default -> value;
            };
        } catch (Exception e) {
            return value;
        }
    }

    private static Object sorted(JsonNode node) {
        return JSON.convertValue(node, Object.class);
    }

    // ---------------------------------------------------------------- privilege probes

    private static List<Map<String, Object>> privilegeProbes(JdbcTemplate jdbc, List<Table> tables,
                                                             Map<String, List<Column>> columns, List<String> roles) {
        if (roles.isEmpty()) {
            return List.of();
        }
        List<Map<String, Object>> rows = new ArrayList<>();
        jdbc.execute((ConnectionCallback<Void>) connection -> {
            String user = currentUser(connection);
            try {
                int probes = 0;
                for (String role : roles) {
                    for (Table table : tables) {
                        if (probes++ >= MAX_PRIVILEGE_PROBES) {
                            return null;
                        }
                        rows.add(privilegeRow(connection, role, table,
                                columns.getOrDefault(table.schema() + "." + table.name(), List.of())));
                    }
                }
                return null;
            } finally {
                execute(connection, "RESET ROLE");
                String after = currentUser(connection);
                if (!Objects.equals(user, after)) {
                    throw new SQLException("RESET ROLE did not restore the user (" + user + " -> " + after + ")");
                }
            }
        });
        return rows;
    }

    private static Map<String, Object> privilegeRow(Connection connection, String role, Table table,
                                                    List<Column> columns) {
        Map<String, Object> row = new LinkedHashMap<>();
        row.put("role_name", role);
        row.put("table_schema", table.schema());
        row.put("table_name", table.name());
        String setRole = setRole(connection, role);
        if (!setRole.equals("allowed")) {
            row.put("set_role", setRole);
            return row;
        }
        try {
            // a real read: Cedar checks no privilege for a query it knows reads nothing (WHERE false)
            row.put("select", probe(connection, "SELECT count(*) FROM " + table.qualified()));
            if (table.kind().equals("r")) {
                String column = columns.stream().filter(each -> each.insertable() && !each.identityAlways())
                        .map(Column::name).findFirst().orElse(null);
                if (column != null) {
                    row.put("insert", probe(connection, "INSERT INTO " + table.qualified() + " (" + quote(column)
                            + ") SELECT NULL WHERE false"));
                    row.put("update", probe(connection, "UPDATE " + table.qualified() + " SET " + quote(column)
                            + " = NULL WHERE false"));
                }
                row.put("delete", probe(connection, "DELETE FROM " + table.qualified() + " WHERE false"));
            }
        } finally {
            execute(connection, "RESET ROLE");
        }
        return row;
    }

    /**
     * {@code allowed}, {@code denied} (insufficient privilege) or {@code unclear <SQLSTATE>} for any other error: it
     * may come before the privilege check (Cedar checks NOT NULL on {@code INSERT ... SELECT NULL WHERE false} before
     * the privilege), so it says nothing about the privilege and is no difference (see {@link #tolerancesFor}).
     */
    private static String probe(Connection connection, String sql) {
        try (Statement statement = connection.createStatement()) {
            statement.setQueryTimeout(PROBE_TIMEOUT_SECONDS);
            statement.execute(sql);
            return "allowed";
        } catch (SQLException e) {
            return "42501".equals(e.getSQLState()) ? "denied" : UNCLEAR + e.getSQLState();
        }
    }

    private static final String UNCLEAR = "unclear ";

    private static boolean unclear(Object value) {
        return value != null && value.toString().startsWith(UNCLEAR);
    }

    /** SET ROLE itself: {@code allowed} or its SQLSTATE. */
    private static String setRole(Connection connection, String role) {
        try (Statement statement = connection.createStatement()) {
            statement.setQueryTimeout(PROBE_TIMEOUT_SECONDS);
            statement.execute("SET ROLE " + quote(role));
            return "allowed";
        } catch (SQLException e) {
            return String.valueOf(e.getSQLState());
        }
    }

    // ---------------------------------------------------------------- constraint probes

    private static List<Map<String, Object>> constraintProbes(JdbcTemplate jdbc, List<Table> tables,
                                                              Map<String, List<Column>> columns) {
        List<Map<String, Object>> rows = new ArrayList<>();
        jdbc.execute((ConnectionCallback<Void>) connection -> {
            int nullProbes = 0;
            for (Table table : tables) {
                if (!table.kind().equals("r")) {
                    continue;
                }
                Long count = count(connection, table);
                if (count == null || count == 0) {
                    continue;
                }
                // every value is copied from an existing row, also of identity columns: no sequence is advanced
                List<Column> insertable = columns.getOrDefault(table.schema() + "." + table.name(), List.of())
                        .stream().filter(Column::insertable).toList();
                if (insertable.isEmpty()) {
                    continue;
                }
                String columnList = insertable.stream().map(column -> quote(column.name()))
                        .collect(Collectors.joining(", "));
                String insert = "INSERT INTO " + table.qualified() + " (" + columnList + ")"
                        + (insertable.stream().anyMatch(Column::identityAlways) ? " OVERRIDING SYSTEM VALUE" : "");
                String from = " FROM " + table.qualified() + " LIMIT 1";
                rows.add(constraintRow(table, NO_KEY, "duplicate_row",
                        inRolledBackTransaction(connection, insert + " SELECT " + columnList + from)));
                for (Column column : insertable) {
                    if (nullProbes++ >= MAX_NULL_PROBES) {
                        break;
                    }
                    String select = insertable.stream()
                            .map(other -> other == column ? "NULL" : quote(other.name()))
                            .collect(Collectors.joining(", "));
                    rows.add(constraintRow(table, column.name(), "null_value",
                            inRolledBackTransaction(connection, insert + " SELECT " + select + from)));
                }
            }
            return null;
        });
        return rows;
    }

    private static Map<String, Object> constraintRow(Table table, String column, String probe, String result) {
        Map<String, Object> row = new LinkedHashMap<>();
        row.put("table_schema", table.schema());
        row.put("table_name", table.name());
        row.put("column_name", column);
        row.put(probe, result);
        return row;
    }

    /** {@code ok} or the SQLSTATE; the statement never stays, it runs in a transaction that is rolled back. */
    private static String inRolledBackTransaction(Connection connection, String sql) throws SQLException {
        connection.setAutoCommit(false);
        try (Statement statement = connection.createStatement()) {
            statement.setQueryTimeout(PROBE_TIMEOUT_SECONDS);
            statement.execute(sql);
            return "ok";
        } catch (SQLException e) {
            return String.valueOf(e.getSQLState());
        } finally {
            connection.rollback();
            connection.setAutoCommit(true);
        }
    }

    // ---------------------------------------------------------------- helpers

    private static Long count(Connection connection, Table table) throws SQLException {
        try (Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery("SELECT count(*) FROM " + table.qualified())) {
            return resultSet.next() ? resultSet.getLong(1) : null;
        }
    }

    private static String currentUser(Connection connection) throws SQLException {
        try (Statement statement = connection.createStatement();
             ResultSet resultSet = statement.executeQuery("SELECT current_user")) {
            return resultSet.next() ? resultSet.getString(1) : null;
        }
    }

    private static void execute(Connection connection, String sql) {
        try (Statement statement = connection.createStatement()) {
            statement.execute(sql);
        } catch (SQLException ignored) {
            // checked by the caller (current_user)
        }
    }

    private static String tableKey(Map<String, Object> row) {
        return text(row.get("schema_name")) + "." + text(row.get("table_name"));
    }

    private static String text(Object value) {
        return value == null ? null : value.toString();
    }

    private static boolean isBlank(Object value) {
        return value == null || value.toString().isBlank();
    }

    static String quote(String identifier) {
        return '"' + identifier.replace("\"", "\"\"") + '"';
    }
}
