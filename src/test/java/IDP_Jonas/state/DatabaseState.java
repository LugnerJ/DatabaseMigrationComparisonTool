package IDP_Jonas.state;

import IDP_Jonas.SystemCatalogQuery;
import org.springframework.dao.DataAccessException;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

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

        for (SystemCatalogQuery query : SystemCatalogQuery.values()) {
            if (query.isEnabled()) {
                try {
                    data.put(query.getKey(), template.queryForList(query.getSql(), params));
                } catch (DataAccessException e) {
                    errors.put(query.getKey(), firstLine(e));
                }
            }
        }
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

    private static String firstLine(DataAccessException e) {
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
                Set<Map<String, Object>> beforeSet = new HashSet<>(beforeState.data.get(key));
                delta.removeIf(beforeSet::contains);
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
                SystemCatalogQuery::keyColumnsFor, SystemCatalogQuery::stricterInCedarFor);
    }
}
