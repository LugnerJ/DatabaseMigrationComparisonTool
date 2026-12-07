package IDP_Jonas.state;

import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.Map;
import java.util.function.Function;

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

    @Test
    void queryFailingOnlyInCedarIsADifference() {
        StateDiff diff = StateDiff.compute(
                Map.of("infoSchemaColumns", List.of(ORDERS), "pg_class", List.of(ITEMS)), Map.of(),
                Map.of("pg_class", List.of(ITEMS)),
                Map.of("infoSchemaColumns", "ERROR: invalid number format for integer: no digits found in \"INTERVAL\""),
                table -> List.of());

        assertThat(diff.tables()).hasSize(1);
        StateDiff.TableDiff tableDiff = diff.tables().get(0);
        assertThat(tableDiff.table()).isEqualTo("infoSchemaColumns");
        assertThat(tableDiff.queryFailure()).startsWith("cedar: ERROR: invalid number format");
        assertThat(tableDiff.describe()).isEqualTo(
                "infoSchemaColumns: query failed in cedar: ERROR: invalid number format for integer: no digits found in \"INTERVAL\"\n");
    }

    @Test
    void queryFailingInBothDatabasesIsNotADifference() {
        StateDiff diff = StateDiff.compute(
                Map.of(), Map.of("infoSchemaColumns", "ERROR: boom"),
                Map.of(), Map.of("infoSchemaColumns", "ERROR: other boom"),
                table -> List.of());
        assertThat(diff.isEmpty()).isTrue();
    }

    @Test
    void deltaKeepsAFailedQuery() {
        DatabaseState before = DatabaseState.of(Map.of("pg_class", List.of(ORDERS), "infoSchemaColumns", List.of()));
        DatabaseState postgresDelta = DatabaseState.of(
                Map.of("pg_class", List.of(ORDERS, ITEMS), "infoSchemaColumns", List.of(ITEMS))).calculateDelta(before);
        DatabaseState cedarDelta = DatabaseState.of(Map.of("pg_class", List.of(ORDERS, ITEMS)),
                Map.of("infoSchemaColumns", "ERROR: boom")).calculateDelta(before);

        assertThat(cedarDelta.errors()).containsEntry("infoSchemaColumns", "ERROR: boom");
        StateDiff diff = cedarDelta.diff(postgresDelta);
        assertThat(diff.tables()).extracting(StateDiff.TableDiff::table).containsExactly("infoSchemaColumns");
        assertThat(diff.tables().get(0).queryFailure()).isEqualTo("cedar: ERROR: boom");
    }

    private static Map<String, Object> attribute(boolean notNull, int typmod) {
        return Map.of("nspname", "public", "relname", "orders", "attnum", 1, "attnotnull", notNull, "atttypmod", typmod);
    }

    private static StateDiff diffPgAttribute(Map<String, Object> postgres, Map<String, Object> cedar) {
        return StateDiff.compute(Map.of("pg_attribute", List.of(postgres)), Map.of(), Map.of("pg_attribute", List.of(cedar)),
                Map.of(), IDP_Jonas.SystemCatalogQuery::keyColumnsFor, IDP_Jonas.SystemCatalogQuery::stricterInCedarFor);
    }

    @Test
    void notNullOnlyInCedarIsNoDifference() {
        assertThat(diffPgAttribute(attribute(false, -1), attribute(true, -1)).isEmpty()).isTrue();
    }

    @Test
    void notNullOnlyInPostgresIsStillADifference() {
        StateDiff diff = diffPgAttribute(attribute(true, -1), attribute(false, -1));
        assertThat(diff.tables()).singleElement().satisfies(table -> assertThat(table.valueDiffColumns())
                .containsExactly("attnotnull"));
    }

    @Test
    void stricterNotNullInCedarDoesNotHideOtherDifferencesOfTheRow() {
        StateDiff diff = diffPgAttribute(attribute(false, -1), attribute(true, 2490378));
        assertThat(diff.tables()).singleElement().satisfies(table -> assertThat(table.valueDiffColumns())
                .containsExactly("atttypmod"));
    }

    @Test
    void isNullableNoOnlyInCedarIsNoDifference() {
        Map<String, Object> postgres = Map.of("table_schema", "public", "table_name", "t", "column_name", "id",
                "is_nullable", "YES");
        Map<String, Object> cedar = Map.of("table_schema", "public", "table_name", "t", "column_name", "id",
                "is_nullable", "NO");
        Function<String, List<String>> keys = IDP_Jonas.SystemCatalogQuery::keyColumnsFor;
        Function<String, List<StateDiff.StricterInCedar>> stricter = IDP_Jonas.SystemCatalogQuery::stricterInCedarFor;

        assertThat(StateDiff.compute(Map.of("infoSchemaColumns", List.of(postgres)), Map.of(),
                Map.of("infoSchemaColumns", List.of(cedar)), Map.of(), keys, stricter).isEmpty()).isTrue();
        assertThat(StateDiff.compute(Map.of("infoSchemaColumns", List.of(cedar)), Map.of(),
                Map.of("infoSchemaColumns", List.of(postgres)), Map.of(), keys, stricter).isEmpty()).isFalse();
    }
}
