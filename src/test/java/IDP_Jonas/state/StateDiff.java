package IDP_Jonas.state;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.SortedSet;
import java.util.TreeSet;
import java.util.function.Function;

/**
 * Every system table whose delta differs between Postgres (expected) and Cedar (actual).
 * Rows are compared as multisets, so a different row order alone is not a difference. A catalog query that fails in
 * only one of the databases is a difference too ({@link DiffKind#QUERY_FAILED}).
 */
public record StateDiff(List<TableDiff> tables) {

    public static final StateDiff EMPTY = new StateDiff(List.of());

    private static final int MAX_ROWS_IN_DESCRIPTION = 10;

    public enum DiffKind {
        /** row only in Postgres */
        MISSING_ROWS,
        /** row only in Cedar */
        EXTRA_ROWS,
        /** same key columns in both, other columns differ */
        VALUE_DIFF,
        /** the catalog query itself failed in one database, so its rows can't be compared */
        QUERY_FAILED
    }

    /**
     * A column in which Cedar may be stricter than Postgres without that being a bug. Cedar can sometimes guarantee
     * NOT NULL where Postgres can't (e.g. for the columns of {@code CREATE TABLE ... AS SELECT}), so Postgres
     * {@code postgresValue} and Cedar {@code cedarValue} is no difference. The opposite direction still is one.
     *
     * @param column        lower-cased column name
     * @param postgresValue the weaker value in Postgres, compared as text, e.g. {@code false} or {@code YES}
     * @param cedarValue    the stricter value in Cedar, compared as text, e.g. {@code true} or {@code NO}
     */
    public record StricterInCedar(String column, String postgresValue, String cedarValue) {

        boolean tolerates(Map<String, Object> expected, Map<String, Object> actual) {
            return postgresValue.equals(String.valueOf(value(expected, column)))
                    && cedarValue.equals(String.valueOf(value(actual, column)));
        }

        private static Object value(Map<String, Object> row, String column) {
            for (Map.Entry<String, Object> entry : row.entrySet()) {
                if (entry.getKey().equalsIgnoreCase(column)) {
                    return entry.getValue();
                }
            }
            return null;
        }
    }

    /**
     * Two different values of a column that still count as the same, e.g. the time of {@code DEFAULT now()}, which
     * differs between the databases by the seconds between their runs.
     *
     * @param column     lower-cased column name
     * @param equivalent whether the Postgres value and the Cedar value count as the same
     */
    public record Tolerance(String column, java.util.function.BiPredicate<Object, Object> equivalent) {
    }

    /**
     * @param columns lower-cased names of the columns whose values differ
     */
    public record RowValueDiff(Map<String, Object> expected, Map<String, Object> actual, SortedSet<String> columns) {
    }

    /**
     * @param queryFailure null, or which database's catalog query failed and its error, e.g.
     *                     {@code cedar: ERROR: invalid number format for integer: no digits found in "INTERVAL"}
     */
    public record TableDiff(String table,
                            List<Map<String, Object>> missingRows,
                            List<Map<String, Object>> extraRows,
                            List<RowValueDiff> valueDiffs,
                            String queryFailure) {

        public TableDiff(String table, List<Map<String, Object>> missingRows, List<Map<String, Object>> extraRows,
                         List<RowValueDiff> valueDiffs) {
            this(table, missingRows, extraRows, valueDiffs, null);
        }

        public boolean isEmpty() {
            return missingRows.isEmpty() && extraRows.isEmpty() && valueDiffs.isEmpty() && queryFailure == null;
        }

        /** Every column that differs in at least one row, e.g. {@code [atthasdef, attnotnull]}. */
        public SortedSet<String> valueDiffColumns() {
            SortedSet<String> result = new TreeSet<>();
            for (RowValueDiff valueDiff : valueDiffs) {
                result.addAll(valueDiff.columns());
            }
            return result;
        }

        /**
         * Only the part of this diff of one mismatch type.
         *
         * @param column for {@link DiffKind#VALUE_DIFF}: the rows where this column differs; ignored otherwise
         */
        public TableDiff only(DiffKind kind, String column) {
            return switch (kind) {
                case MISSING_ROWS -> new TableDiff(table, missingRows, List.of(), List.of());
                case EXTRA_ROWS -> new TableDiff(table, List.of(), extraRows, List.of());
                case VALUE_DIFF -> new TableDiff(table, List.of(), List.of(), valueDiffs.stream()
                        .filter(valueDiff -> column == null || valueDiff.columns().contains(column))
                        .toList());
                case QUERY_FAILED -> new TableDiff(table, List.of(), List.of(), List.of(), queryFailure);
            };
        }

        public String describe() {
            if (queryFailure != null) {
                return table + ": query failed in " + queryFailure + "\n";
            }
            StringBuilder sb = new StringBuilder();
            sb.append(table).append(": ")
                    .append(missingRows.size()).append(" missing in Cedar, ")
                    .append(extraRows.size()).append(" extra in Cedar, ")
                    .append(valueDiffs.size()).append(" with different values\n");
            appendRows(sb, "  - only in Postgres: ", missingRows);
            appendRows(sb, "  + only in Cedar:    ", extraRows);
            for (int i = 0; i < Math.min(valueDiffs.size(), MAX_ROWS_IN_DESCRIPTION); i++) {
                RowValueDiff valueDiff = valueDiffs.get(i);
                sb.append("  ~ ").append(valueDiff.columns()).append(" in ").append(valueDiff.expected()).append('\n');
                for (String column : valueDiff.columns()) {
                    sb.append("      ").append(column)
                            .append(": postgres=").append(valueDiff.expected().get(column))
                            .append(", cedar=").append(valueDiff.actual().get(column)).append('\n');
                }
            }
            if (valueDiffs.size() > MAX_ROWS_IN_DESCRIPTION) {
                sb.append("  ~ ... ").append(valueDiffs.size() - MAX_ROWS_IN_DESCRIPTION).append(" more\n");
            }
            return sb.toString();
        }

        private static void appendRows(StringBuilder sb, String prefix, List<Map<String, Object>> rows) {
            for (int i = 0; i < Math.min(rows.size(), MAX_ROWS_IN_DESCRIPTION); i++) {
                sb.append(prefix).append(rows.get(i)).append('\n');
            }
            if (rows.size() > MAX_ROWS_IN_DESCRIPTION) {
                sb.append(prefix).append("... ").append(rows.size() - MAX_ROWS_IN_DESCRIPTION).append(" more\n");
            }
        }
    }

    public boolean isEmpty() {
        return tables.isEmpty();
    }

    /** The same differences with {@code prefix} in front of every table name, e.g. {@code rollback:pg_class}. */
    public StateDiff withTablePrefix(String prefix) {
        if (prefix.isEmpty()) {
            return this;
        }
        return new StateDiff(tables.stream()
                .map(table -> new TableDiff(prefix + table.table(), table.missingRows(), table.extraRows(),
                        table.valueDiffs(), table.queryFailure()))
                .toList());
    }

    /** The differences of both, e.g. of two runs of a migration whose tables carry different prefixes. */
    public StateDiff plus(StateDiff other) {
        if (other.isEmpty()) {
            return this;
        }
        if (isEmpty()) {
            return other;
        }
        List<TableDiff> all = new ArrayList<>(tables);
        all.addAll(other.tables);
        return new StateDiff(Collections.unmodifiableList(all));
    }

    public String describe() {
        if (isEmpty()) {
            return "No differences";
        }
        StringBuilder sb = new StringBuilder("Delta mismatch in ").append(tables.size()).append(" system table(s):\n");
        for (TableDiff table : tables) {
            sb.append(table.describe());
        }
        return sb.toString();
    }

    /**
     * @param expected   Postgres rows per table
     * @param actual     Cedar rows per table
     * @param keyColumns key columns per table; rows with equal keys are reported as {@link DiffKind#VALUE_DIFF}
     */
    public static StateDiff compute(Map<String, List<Map<String, Object>>> expected,
                                    Map<String, List<Map<String, Object>>> actual,
                                    Function<String, List<String>> keyColumns) {
        return compute(expected, Map.of(), actual, Map.of(), keyColumns);
    }

    /**
     * @param expectedErrors tables whose catalog query failed in Postgres, with the error
     * @param actualErrors   same for Cedar; a table that failed in both databases is not compared and not a difference
     */
    public static StateDiff compute(Map<String, List<Map<String, Object>>> expected,
                                    Map<String, String> expectedErrors,
                                    Map<String, List<Map<String, Object>>> actual,
                                    Map<String, String> actualErrors,
                                    Function<String, List<String>> keyColumns) {
        return compute(expected, expectedErrors, actual, actualErrors, keyColumns, table -> List.of());
    }

    /**
     * @param stricterInCedar per table the columns in which a stricter Cedar value is no difference; only applies to
     *                        rows paired by their key columns
     */
    public static StateDiff compute(Map<String, List<Map<String, Object>>> expected,
                                    Map<String, String> expectedErrors,
                                    Map<String, List<Map<String, Object>>> actual,
                                    Map<String, String> actualErrors,
                                    Function<String, List<String>> keyColumns,
                                    Function<String, List<StricterInCedar>> stricterInCedar) {
        return compute(expected, expectedErrors, actual, actualErrors, keyColumns, stricterInCedar,
                table -> List.of());
    }

    /**
     * @param tolerances per table the columns whose different values can still count as the same; only applies to
     *                   rows paired by their key columns
     */
    public static StateDiff compute(Map<String, List<Map<String, Object>>> expected,
                                    Map<String, String> expectedErrors,
                                    Map<String, List<Map<String, Object>>> actual,
                                    Map<String, String> actualErrors,
                                    Function<String, List<String>> keyColumns,
                                    Function<String, List<StricterInCedar>> stricterInCedar,
                                    Function<String, List<Tolerance>> tolerances) {
        Set<String> tableNames = new TreeSet<>(expected.keySet());
        tableNames.addAll(actual.keySet());
        tableNames.addAll(expectedErrors.keySet());
        tableNames.addAll(actualErrors.keySet());

        List<TableDiff> tableDiffs = new ArrayList<>();
        for (String table : tableNames) {
            String expectedError = expectedErrors.get(table);
            String actualError = actualErrors.get(table);
            if (expectedError != null || actualError != null) {
                if (expectedError == null) {
                    tableDiffs.add(new TableDiff(table, List.of(), List.of(), List.of(), "cedar: " + actualError));
                } else if (actualError == null) {
                    tableDiffs.add(new TableDiff(table, List.of(), List.of(), List.of(), "postgres: " + expectedError));
                }
                continue;
            }
            TableDiff tableDiff = compareTable(table,
                    expected.getOrDefault(table, List.of()),
                    actual.getOrDefault(table, List.of()),
                    keyColumns.apply(table), stricterInCedar.apply(table), tolerances.apply(table));
            if (!tableDiff.isEmpty()) {
                tableDiffs.add(tableDiff);
            }
        }
        return new StateDiff(Collections.unmodifiableList(tableDiffs));
    }

    private static TableDiff compareTable(String table, List<Map<String, Object>> expectedRows,
                                          List<Map<String, Object>> actualRows, List<String> keyColumns,
                                          List<StricterInCedar> stricterInCedar, List<Tolerance> tolerances) {
        // multiset difference in linear time: the table data can have tens of thousands of rows
        Map<Map<String, Object>, Integer> unmatched = new HashMap<>();
        for (Map<String, Object> row : actualRows) {
            unmatched.merge(row, 1, Integer::sum);
        }
        List<Map<String, Object>> missing = new ArrayList<>();
        for (Map<String, Object> row : expectedRows) {
            Integer count = unmatched.get(row);
            if (count == null) {
                missing.add(row);
            } else if (count == 1) {
                unmatched.remove(row);
            } else {
                unmatched.put(row, count - 1);
            }
        }
        List<Map<String, Object>> extra = new ArrayList<>();
        for (Map<String, Object> row : actualRows) {
            Integer count = unmatched.get(row);
            if (count != null) {
                extra.add(row);
                if (count == 1) {
                    unmatched.remove(row);
                } else {
                    unmatched.put(row, count - 1);
                }
            }
        }

        List<RowValueDiff> valueDiffs = new ArrayList<>();
        if (!keyColumns.isEmpty() && !missing.isEmpty() && !extra.isEmpty()) {
            Map<List<Object>, List<Map<String, Object>>> extraByKey = new HashMap<>();
            for (Map<String, Object> row : extra) {
                extraByKey.computeIfAbsent(key(row, keyColumns), k -> new ArrayList<>()).add(row);
            }
            Set<Map<String, Object>> paired = Collections.newSetFromMap(new java.util.IdentityHashMap<>());
            Iterator<Map<String, Object>> missingIterator = missing.iterator();
            while (missingIterator.hasNext()) {
                Map<String, Object> expectedRow = missingIterator.next();
                List<Map<String, Object>> candidates = extraByKey.get(key(expectedRow, keyColumns));
                Map<String, Object> match = candidates == null || candidates.isEmpty() ? null : candidates.remove(0);
                if (match != null) {
                    paired.add(match);
                    missingIterator.remove();
                    SortedSet<String> columns = new TreeSet<>(differingColumns(expectedRow, match));
                    for (StricterInCedar tolerance : stricterInCedar) {
                        if (columns.contains(tolerance.column()) && tolerance.tolerates(expectedRow, match)) {
                            columns.remove(tolerance.column());
                        }
                    }
                    for (Tolerance tolerance : tolerances) {
                        if (columns.contains(tolerance.column()) && tolerance.equivalent()
                                .test(expectedRow.get(tolerance.column()), match.get(tolerance.column()))) {
                            columns.remove(tolerance.column());
                        }
                    }
                    if (!columns.isEmpty()) {
                        valueDiffs.add(new RowValueDiff(expectedRow, match, Collections.unmodifiableSortedSet(columns)));
                    }
                }
            }
            extra.removeIf(paired::contains);
        }
        return new TableDiff(table, List.copyOf(missing), List.copyOf(extra), List.copyOf(valueDiffs));
    }

    private static List<Object> key(Map<String, Object> row, List<String> keyColumns) {
        List<Object> key = new ArrayList<>(keyColumns.size());
        for (String keyColumn : keyColumns) {
            key.add(row.get(keyColumn));
        }
        return key;
    }

    private static SortedSet<String> differingColumns(Map<String, Object> expected, Map<String, Object> actual) {
        Set<String> columns = new HashSet<>(expected.keySet());
        columns.addAll(actual.keySet());
        SortedSet<String> differing = new TreeSet<>();
        for (String column : columns) {
            if (!Objects.equals(expected.get(column), actual.get(column))) {
                differing.add(column.toLowerCase(Locale.ROOT));
            }
        }
        return Collections.unmodifiableSortedSet(differing);
    }
}
