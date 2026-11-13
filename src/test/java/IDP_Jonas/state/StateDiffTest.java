package IDP_Jonas.state;

import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;

class StateDiffTest {

    private static final Map<String, Object> ORDERS = Map.of("schema_name", "public", "relname", "orders", "relkind", "r");
    private static final Map<String, Object> ITEMS = Map.of("schema_name", "public", "relname", "items", "relkind", "r");

    @Test
    void equalDeltasHaveNoDiffRegardlessOfOrder() {
        StateDiff diff = StateDiff.compute(
                Map.of("pg_class", List.of(ORDERS, ITEMS)),
                Map.of("pg_class", List.of(ITEMS, ORDERS)),
                table -> List.of("schema_name", "relname"));
        assertThat(diff.isEmpty()).isTrue();
    }

    @Test
    void reportsEveryDifferingTable() {
        Map<String, Object> pgAttr = Map.of("relname", "orders", "attnum", 1, "attnotnull", true, "atthasdef", false);
        Map<String, Object> cedarAttr = Map.of("relname", "orders", "attnum", 1, "attnotnull", false, "atthasdef", false);

        StateDiff diff = StateDiff.compute(
                Map.of("pg_class", List.of(ORDERS, ITEMS),
                        "pg_attribute", List.of(pgAttr),
                        "pg_roles", List.of()),
                Map.of("pg_class", List.of(ORDERS, Map.of("schema_name", "public", "relname", "extra", "relkind", "v")),
                        "pg_attribute", List.of(cedarAttr),
                        "pg_roles", List.of()),
                table -> table.equals("pg_class") ? List.of("schema_name", "relname") : List.of("relname", "attnum"));

        assertThat(diff.tables()).extracting(StateDiff.TableDiff::table).containsExactly("pg_attribute", "pg_class");

        StateDiff.TableDiff attribute = diff.tables().get(0);
        assertThat(attribute.missingRows()).isEmpty();
        assertThat(attribute.extraRows()).isEmpty();
        assertThat(attribute.valueDiffs()).singleElement()
                .satisfies(valueDiff -> assertThat(valueDiff.columns()).containsExactly("attnotnull"));

        StateDiff.TableDiff pgClass = diff.tables().get(1);
        assertThat(pgClass.missingRows()).containsExactly(ITEMS);
        assertThat(pgClass.extraRows()).extracting(row -> row.get("relname")).containsExactly("extra");
        assertThat(pgClass.valueDiffs()).isEmpty();

        assertThat(diff.describe()).contains("attnotnull: postgres=true, cedar=false", "only in Postgres", "only in Cedar");
    }

    @Test
    void withoutKeyColumnsRowsAreMissingAndExtra() {
        StateDiff diff = StateDiff.compute(
                Map.of("PgDescription", List.of(Map.of("objsubid", 0, "description", "a"))),
                Map.of("PgDescription", List.of(Map.of("objsubid", 0, "description", "b"))),
                table -> List.of());
        StateDiff.TableDiff table = diff.tables().get(0);
        assertThat(table.missingRows()).hasSize(1);
        assertThat(table.extraRows()).hasSize(1);
        assertThat(table.valueDiffs()).isEmpty();
    }

    @Test
    void duplicateRowsAreCounted() {
        StateDiff diff = StateDiff.compute(
                Map.of("t", List.of(ORDERS, ORDERS)),
                Map.of("t", List.of(ORDERS)),
                table -> List.of());
        assertThat(diff.tables().get(0).missingRows()).containsExactly(ORDERS);
    }
}
