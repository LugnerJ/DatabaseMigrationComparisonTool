package IDP_Jonas.bugs;

import IDP_Jonas.state.StateDiff;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;

import static org.assertj.core.api.Assertions.assertThat;

class BugRegistryTest {

    private static final BugSignature SIGNATURE =
            BugSignature.mismatch("pg_attribute", StateDiff.DiffKind.VALUE_DIFF, List.of("attnotnull"));

    @TempDir
    Path root;

    @Test
    void firstHitClaimsLaterHitsCount() throws Exception {
        BugRegistry registry = new BugRegistry(root);

        BugRegistry.Registration first = registry.register(SIGNATURE, "V1__.sql", "CREATE TABLE a (x int);", "diff 1");
        BugRegistry.Registration second = registry.register(SIGNATURE, "V2__.sql", "CREATE TABLE b (x int);", "diff 2");
        BugRegistry.Registration rerun = registry.register(SIGNATURE, "V2__.sql", "CREATE TABLE b (x int);", "diff 2");

        assertThat(first.isNew()).isTrue();
        assertThat(second.isNew()).isFalse();
        assertThat(second.hitCount()).isEqualTo(2);
        assertThat(rerun.hitCount()).isEqualTo(2);

        Path directory = root.resolve(SIGNATURE.id());
        assertThat(Files.readString(directory.resolve(BugRegistry.ORIGINAL_FILE))).isEqualTo("CREATE TABLE a (x int);");
        JsonNode meta = new ObjectMapper().readTree(directory.resolve(BugRegistry.META_FILE).toFile());
        assertThat(meta.get("hitCount").asInt()).isEqualTo(2);
        assertThat(meta.get("firstMigration").asText()).isEqualTo("V1__.sql");
        assertThat(meta.get("signature").get("columns").get(0).asText()).isEqualTo("attnotnull");
        assertThat(meta.get("details").asText()).isEqualTo("diff 1");
    }

    @Test
    void onlyOneOfManyParallelHitsClaimsTheSignature() throws Exception {
        BugRegistry registry = new BugRegistry(root);
        int threads = 8;
        int hits = 64;
        ExecutorService executor = Executors.newFixedThreadPool(threads);
        try {
            List<Callable<BugRegistry.Registration>> tasks = new ArrayList<>();
            for (int i = 0; i < hits; i++) {
                String name = "V" + i + "__.sql";
                tasks.add(() -> registry.register(SIGNATURE, name, "-- " + name, name));
            }
            int newCount = 0;
            for (Future<BugRegistry.Registration> future : executor.invokeAll(tasks)) {
                if (future.get().isNew()) {
                    newCount++;
                }
            }
            assertThat(newCount).isEqualTo(1);
        } finally {
            executor.shutdownNow();
        }
        JsonNode meta = new ObjectMapper().readTree(root.resolve(SIGNATURE.id()).resolve(BugRegistry.META_FILE).toFile());
        assertThat(meta.get("hitCount").asInt()).isEqualTo(hits);
        assertThat(meta.get("migrations")).hasSize(hits);
    }
}
