package IDP_Jonas.state;

import IDP_Jonas.SystemCatalogQuery;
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
 */
public class DatabaseState {

    private final Map<String, List<Map<String, Object>>> data;

    public DatabaseState(NamedParameterJdbcTemplate template) {
        this.data = new HashMap<>();
        MapSqlParameterSource params = new MapSqlParameterSource();

        for (SystemCatalogQuery query : SystemCatalogQuery.values()) {
            if (query.isEnabled()) {
                data.put(query.getKey(), template.queryForList(query.getSql(), params));
            }
        }
    }

    private DatabaseState(Map<String, List<Map<String, Object>>> data) {
        this.data = data;
    }

    public static DatabaseState of(Map<String, List<Map<String, Object>>> data) {
        return new DatabaseState(data);
    }

    public DatabaseState calculateDelta(DatabaseState beforeState) {
        Map<String, List<Map<String, Object>>> deltaMap = new HashMap<>();

        for (String key : this.data.keySet()) {
            List<Map<String, Object>> delta = new ArrayList<>(this.data.get(key));
            if (beforeState.data.containsKey(key)) {
                Set<Map<String, Object>> beforeSet = new HashSet<>(beforeState.data.get(key));
                delta.removeIf(beforeSet::contains);
            }
            deltaMap.put(key, delta);
        }
        return new DatabaseState(deltaMap);
    }

    /**
     * Compares this state (Cedar) against {@code expected} (Postgres) and returns every differing system table.
     */
    public StateDiff diff(DatabaseState expected) {
        return StateDiff.compute(expected.data, this.data, SystemCatalogQuery::keyColumnsFor);
    }
}
