package IDP_Jonas.results;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.function.Predicate;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class OutcomeStoreTest {

    @TempDir
    Path dir;

    @Test
    void recordReplacesTheEntryOfAMigration() {
        OutcomeStore store = new OutcomeStore(dir.resolve("results/outcomes.json"));

        store.record("V2__.sql", OutcomeStore.Outcome.BUG, List.of("sig"), "error", "v1");
        store.record("V1__.sql", OutcomeStore.Outcome.SUCCESS, List.of(), "", null);
        store.record("V2__.sql", OutcomeStore.Outcome.SUCCESS, List.of(), "", "v2");

        assertThat(store.readAll()).containsOnlyKeys("V1__.sql", "V2__.sql");
        assertThat(store.readAll().get("V2__.sql").outcome()).isEqualTo(OutcomeStore.Outcome.SUCCESS);
        assertThat(store.readAll().get("V2__.sql").cedarVersion()).isEqualTo("v2");
    }

    @Test
    void parallelRecordsAreNotLost() throws Exception {
        OutcomeStore store = new OutcomeStore(dir.resolve("outcomes.json"));
        ExecutorService executor = Executors.newFixedThreadPool(8);
        for (int i = 0; i < 100; i++) {
            String name = "V" + i + "__.sql";
            executor.submit(() -> store.record(name, OutcomeStore.Outcome.SUCCESS, List.of(), "", null));
        }
        executor.shutdown();
        assertThat(executor.awaitTermination(1, TimeUnit.MINUTES)).isTrue();

        assertThat(store.readAll()).hasSize(100);
        assertThat(Files.list(dir).map(path -> path.getFileName().toString()))
                .doesNotContain("outcomes.json.tmp");
    }

    @Test
    void selection() {
        OutcomeStore store = new OutcomeStore(dir.resolve("outcomes.json"));
        store.record("bug.sql", OutcomeStore.Outcome.BUG, List.of(), "", null);
        store.record("error.sql", OutcomeStore.Outcome.ERROR, List.of(), "", null);
        store.record("limit.sql", OutcomeStore.Outcome.KNOWN_LIMITATION, List.of(), "", null);
        store.record("ok.sql", OutcomeStore.Outcome.SUCCESS, List.of(), "", null);

        Predicate<String> untested = store.selection("untested");
        Predicate<String> failed = store.selection("failed");
        Predicate<String> mixed = store.selection(" untested, limitations ");

        assertThat(List.of("new.sql", "bug.sql", "ok.sql")).filteredOn(untested).containsExactly("new.sql");
        assertThat(List.of("bug.sql", "error.sql", "limit.sql", "new.sql")).filteredOn(failed)
                .containsExactly("bug.sql", "error.sql");
        assertThat(List.of("new.sql", "limit.sql", "ok.sql")).filteredOn(mixed).containsExactly("new.sql", "limit.sql");
        assertThat(List.of("new.sql", "ok.sql")).filteredOn(store.selection("all")).hasSize(2);
        assertThat(List.of("ok.sql")).filteredOn(store.selection("success")).hasSize(1);
        assertThatThrownBy(() -> store.selection("nonsense")).hasMessageContaining("NONSENSE");
    }
}
