package IDP_Jonas.state;

import IDP_Jonas.SystemCatalogQuery;
import org.springframework.dao.DataAccessException;
import org.springframework.jdbc.CannotGetJdbcConnectionException;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Arrays;
import java.util.LinkedHashMap;

/**
 * Snapshot of all enabled {@link SystemCatalogQuery} results, keyed by {@link SystemCatalogQuery#getKey()}.
 * A query that fails (e.g. Cedar's information_schema.columns on an INTERVAL column) does not abort the snapshot:
 * its error is kept instead of its rows, and {@link #diff} reports it as {@link IDP_Jonas.state.StateDiff.DiffKind#QUERY_FAILED}.
 */
public class DatabaseState {

    private final Map<String, List<Map<String, Object>>> data;
    /** key -> first line of the error, for queries that failed */
    private final Map<String, String> errors;

    public DatabaseState(NamedParameterJdbcTemplate template) {
        this.data = new HashMap<>();
        this.errors = new HashMap<>();
        MapSqlParameterSource params = new MapSqlParameterSource();

        // the stability checks are not part of the state: they are checked once after the migration
        List<SystemCatalogQuery> queries = Arrays.stream(SystemCatalogQuery.values())
                .filter(query -> query.isEnabled() && !query.name().startsWith("STABILITY_"))
                .toList();
        for (int i = 0; i < queries.size(); i++) {
            SystemCatalogQuery query = queries.get(i);
            try {
                data.put(query.getKey(), normalized(query, template.queryForList(query.getSql(), params)));
            } catch (CannotGetJdbcConnectionException e) {
                // the server is gone: every further query would wait for the connection timeout again
                String error = firstLine(e);
                for (SystemCatalogQuery remaining : queries.subList(i, queries.size())) {
                    errors.put(remaining.getKey(), error);
                }
                for (String key : List.of(DataSnapshot.TABLE_DATA, DataSnapshot.PRIVILEGE_ENFORCEMENT,
                        DataSnapshot.CONSTRAINT_ENFORCEMENT)) {
                    errors.put(key, error);
                }
                return;
            } catch (DataAccessException e) {
                errors.put(query.getKey(), firstLine(e));
            }
        }
        DataSnapshot.capture(template, data, errors);
    }

    /** The rows with the expression columns of {@code query} normalized, see {@link ExpressionNormalizer}. */
    private static List<Map<String, Object>> normalized(SystemCatalogQuery query, List<Map<String, Object>> rows) {
        List<String> columns = query.normalizedColumns();
        if (columns.isEmpty() || rows == null) {
            return rows;
        }
        List<Map<String, Object>> result = new ArrayList<>(rows.size());
        for (Map<String, Object> row : rows) {
            Map<String, Object> copy = new LinkedHashMap<>(row);
            for (String column : columns) {
                copy.computeIfPresent(column, (name, value) -> ExpressionNormalizer.normalize(value));
            }
            result.add(copy);
        }
        return result;
    }

    private DatabaseState(Map<String, List<Map<String, Object>>> data, Map<String, String> errors) {
        this.data = data;
        this.errors = errors;
    }

    public static DatabaseState of(Map<String, List<Map<String, Object>>> data) {
        return new DatabaseState(data, Map.of());
    }

    /** @param errors key -> error, for queries that failed */
    public static DatabaseState of(Map<String, List<Map<String, Object>>> data, Map<String, String> errors) {
        return new DatabaseState(data, errors);
    }

    /** Tables whose catalog query failed, with the error. */
    public Map<String, String> errors() {
        return Map.copyOf(errors);
    }

    static String firstLine(DataAccessException e) {
        String message = e.getMostSpecificCause().getMessage();
        return message == null ? e.getClass().getSimpleName()
                : message.lines().map(String::strip).filter(line -> !line.isEmpty()).findFirst().orElse("");
    }

    /** A table whose query failed before or after has no computable delta, so the delta keeps the error. */
    public DatabaseState calculateDelta(DatabaseState beforeState) {
        Map<String, List<Map<String, Object>>> deltaMap = new HashMap<>();
        Map<String, String> deltaErrors = new HashMap<>(beforeState.errors);
        deltaErrors.putAll(this.errors);

        for (String key : this.data.keySet()) {
            if (deltaErrors.containsKey(key)) {
                continue;
            }
            List<Map<String, Object>> delta = new ArrayList<>(this.data.get(key));
            if (beforeState.data.containsKey(key)) {
                // as a multiset: a row of the table data that a second run inserted again is new, although an equal
                // row was there before
                Map<Map<String, Object>, Integer> before = new HashMap<>();
                for (Map<String, Object> row : beforeState.data.get(key)) {
                    before.merge(row, 1, Integer::sum);
                }
                delta.removeIf(row -> {
                    Integer count = before.get(row);
                    if (count == null) {
                        return false;
                    }
                    if (count == 1) {
                        before.remove(row);
                    } else {
                        before.put(row, count - 1);
                    }
                    return true;
                });
            }
            deltaMap.put(key, delta);
        }
        return new DatabaseState(deltaMap, deltaErrors);
    }

    /**
     * Compares this state (Cedar) against {@code expected} (Postgres) and returns every differing system table.
     */
    public StateDiff diff(DatabaseState expected) {
        return StateDiff.compute(expected.data, expected.errors, this.data, this.errors,
                SystemCatalogQuery::keyColumnsFor, SystemCatalogQuery::stricterInCedarFor, DataSnapshot::tolerancesFor);
    }
}
