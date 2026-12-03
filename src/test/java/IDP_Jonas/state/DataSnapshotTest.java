package IDP_Jonas.state;

import org.junit.jupiter.api.Test;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;

class DataSnapshotTest {

    @Test
    void floatsAreComparedByValue() {
        assertThat(DataSnapshot.normalizeValue("float8", "1e+20")).isEqualTo(DataSnapshot.normalizeValue("float8", "100000000000000000000"));
        assertThat(DataSnapshot.normalizeValue("float8", "1.1")).isNotEqualTo(DataSnapshot.normalizeValue("float8", "1.10001"));
        assertThat(DataSnapshot.normalizeValue("float4", "NaN")).isEqualTo("NaN");
    }

    @Test
    void jsonIsComparedByContent() {
        assertThat(DataSnapshot.normalizeValue("jsonb", "{\"b\": 1, \"a\": [1, 2]}"))
                .isEqualTo(DataSnapshot.normalizeValue("jsonb", "{\"a\":[1,2],\"b\":1}"));
        assertThat(DataSnapshot.normalizeValue("json", "{\"a\": 1}"))
                .isNotEqualTo(DataSnapshot.normalizeValue("json", "{\"a\": 2}"));
    }

    @Test
    void numericKeepsItsScale() {
        // 5.00 and 5 are the same number, but a NUMERIC(10,2) column must show 5.00 in both
        assertThat(DataSnapshot.normalizeValue("numeric", "5.00")).isEqualTo("5.00");
        assertThat(DataSnapshot.normalizeValue("numeric", null)).isNull();
    }

    @Test
    void aDifferentValueIsSignedByTheTypeOfItsColumn() {
        Map<String, Object> postgres = cell("12.50");
        Map<String, Object> cedar = cell("12.5");
        StateDiff diff = DatabaseState.of(Map.of(DataSnapshot.TABLE_DATA, List.of(cedar)))
                .diff(DatabaseState.of(Map.of(DataSnapshot.TABLE_DATA, List.of(postgres))));

        assertThat(diff.tables()).singleElement().satisfies(table -> {
            assertThat(table.valueDiffs()).hasSize(1);
            assertThat(table.valueDiffColumns()).containsExactly("numeric");
        });
    }

    @Test
    void aRowInsertedTwiceIsInTheDelta() {
        Map<String, Object> row = cell("1");
        DatabaseState before = DatabaseState.of(Map.of(DataSnapshot.TABLE_DATA, List.of(row)));
        DatabaseState after = DatabaseState.of(Map.of(DataSnapshot.TABLE_DATA, List.of(new HashMap<>(row), new HashMap<>(row))));

        DatabaseState delta = after.calculateDelta(before);

        StateDiff againstEmpty = delta.diff(DatabaseState.of(Map.of(DataSnapshot.TABLE_DATA, List.of())));
        assertThat(againstEmpty.tables()).singleElement()
                .satisfies(table -> assertThat(table.extraRows()).hasSize(1));
    }

    @Test
    void largeTablesAreComparedQuickly() {
        List<Map<String, Object>> postgres = new ArrayList<>();
        List<Map<String, Object>> cedar = new ArrayList<>();
        for (int i = 0; i < 50_000; i++) {
            Map<String, Object> cell = new HashMap<>();
            cell.put("table_schema", "public");
            cell.put("table_name", "t");
            cell.put("row_key", String.valueOf(i));
            cell.put("column_name", "v");
            cell.put("int4", String.valueOf(i));
            postgres.add(cell);
            Map<String, Object> copy = new HashMap<>(cell);
            if (i == 4711) {
                copy.put("int4", "0");
            }
            cedar.add(copy);
        }
        long start = System.nanoTime();
        StateDiff diff = DatabaseState.of(Map.of(DataSnapshot.TABLE_DATA, cedar))
                .diff(DatabaseState.of(Map.of(DataSnapshot.TABLE_DATA, postgres)));

        assertThat((System.nanoTime() - start) / 1_000_000).isLessThan(5_000);
        assertThat(diff.tables()).singleElement().satisfies(table -> {
            assertThat(table.missingRows()).isEmpty();
            assertThat(table.extraRows()).isEmpty();
            assertThat(table.valueDiffs()).hasSize(1);
        });
    }

    private static Map<String, Object> cell(String value) {
        Map<String, Object> cell = new HashMap<>();
        cell.put("table_schema", "public");
        cell.put("table_name", "orders");
        cell.put("row_key", "1");
        cell.put("column_name", "total");
        cell.put("numeric", value);
        return cell;
    }

    @Test
    void timesOfNowAndRandomUuidsAreNoDifference() {
        assertThat(DataSnapshot.closeInTime("2026-12-02 13:28:50.52174", "2026-12-02 13:28:50.804773")).isTrue();
        assertThat(DataSnapshot.closeInTime("2026-12-02 13:28:50+00", "2026-12-02 14:29:10+01")).isTrue();
        assertThat(DataSnapshot.closeInTime("23:59:50", "00:00:05")).isTrue();
        // a time shifted by a time zone, or another day, still is a difference
        assertThat(DataSnapshot.closeInTime("2026-12-02 13:28:50", "2026-12-02 14:28:50")).isFalse();
        assertThat(DataSnapshot.closeInTime("2026-12-02 13:28:50", "2026-12-03 13:28:50")).isFalse();
        assertThat(DataSnapshot.closeInTime("2026-12-02 13:28:50", null)).isFalse();

        Map<String, Object> postgres = cell("x");
        postgres.remove("numeric");
        postgres.put("timestamp", "2026-12-02 13:28:50.52174");
        Map<String, Object> cedar = new HashMap<>(postgres);
        cedar.put("timestamp", "2026-12-02 13:28:51.004773");
        StateDiff diff = DatabaseState.of(Map.of(DataSnapshot.TABLE_DATA, List.of(cedar)))
                .diff(DatabaseState.of(Map.of(DataSnapshot.TABLE_DATA, List.of(postgres))));
        assertThat(diff.isEmpty()).isTrue();
    }

    @Test
    void anUnclearPrivilegeProbeIsNoDifference() {
        Map<String, Object> postgres = new HashMap<>(Map.of("role_name", "r", "table_schema", "app", "table_name", "t",
                "insert", "denied", "select", "denied"));
        Map<String, Object> cedar = new HashMap<>(postgres);
        cedar.put("insert", "unclear 23502");
        cedar.put("select", "allowed");
        StateDiff diff = DatabaseState.of(Map.of(DataSnapshot.PRIVILEGE_ENFORCEMENT, List.of(cedar)))
                .diff(DatabaseState.of(Map.of(DataSnapshot.PRIVILEGE_ENFORCEMENT, List.of(postgres))));
        assertThat(diff.tables()).singleElement()
                .satisfies(table -> assertThat(table.valueDiffColumns()).containsExactly("select"));
    }
}
