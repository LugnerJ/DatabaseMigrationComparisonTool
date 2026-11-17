package IDP_Jonas.service;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class ConcurrentMigrationGeneratorTest {

    @Test
    void runsExactlyTheRequestedNumberOfTimesOnAllThreads() {
        AtomicInteger executed = new AtomicInteger();
        Set<String> threadNames = ConcurrentHashMap.newKeySet();
        AtomicInteger running = new AtomicInteger();
        AtomicInteger maxRunning = new AtomicInteger();

        int completed = ConcurrentMigrationGenerator.runConcurrently(500, 8, () -> {
            maxRunning.accumulateAndGet(running.incrementAndGet(), Math::max);
            threadNames.add(Thread.currentThread().getName());
            Thread.onSpinWait();
            executed.incrementAndGet();
            running.decrementAndGet();
        });

        assertThat(completed).isEqualTo(500);
        assertThat(executed).hasValue(500);
        assertThat(maxRunning.get()).isLessThanOrEqualTo(8);
        assertThat(threadNames).allMatch(name -> name.startsWith("migration-generator-"));
    }

    @Test
    void reallyRunsInParallel() throws InterruptedException {
        // the 4 runs only get past the latch if all 4 run at the same time
        CountDownLatch allStarted = new CountDownLatch(4);
        int completed = ConcurrentMigrationGenerator.runConcurrently(4, 4, () -> {
            allStarted.countDown();
            try {
                assertThat(allStarted.await(10, TimeUnit.SECONDS)).isTrue();
            } catch (InterruptedException e) {
                throw new IllegalStateException(e);
            }
        });
        assertThat(completed).isEqualTo(4);
    }

    @Test
    void usesNoMoreThreadsThanRuns() {
        Set<String> threadNames = ConcurrentHashMap.newKeySet();
        ConcurrentMigrationGenerator.runConcurrently(2, 16, () -> threadNames.add(Thread.currentThread().getName()));
        assertThat(threadNames.size()).isLessThanOrEqualTo(2);
        assertThat(ConcurrentMigrationGenerator.runConcurrently(0, 4, () -> { })).isZero();
    }

    @Test
    void stopsClaimingRunsAfterAFailureAndRethrowsIt() {
        AtomicInteger started = new AtomicInteger();
        IllegalStateException usageLimit = new IllegalStateException("usage limit reached");

        assertThatThrownBy(() -> ConcurrentMigrationGenerator.runConcurrently(1_000, 4, () -> {
            if (started.incrementAndGet() == 10) {
                throw usageLimit;
            }
        })).isSameAs(usageLimit);

        // at most the runs already in progress on the other 3 threads finish after the failure
        assertThat(started.get()).isLessThanOrEqualTo(10 + 3);
    }

    @Test
    void concurrentRunsInTheSameSecondGetDifferentFiles(@TempDir Path directory) throws Exception {
        int writers = 20;
        CountDownLatch start = new CountDownLatch(1);
        List<Future<Path>> files = new ArrayList<>();
        try (ExecutorService executor = Executors.newFixedThreadPool(writers)) {
            for (int i = 0; i < writers; i++) {
                String sql = "SELECT " + i + ";";
                files.add(executor.submit(() -> {
                    start.await();
                    return MigrationSqlGenerationService.writeToNewFile(directory, "20261117_120000", sql);
                }));
            }
            start.countDown();
        }

        Set<String> contents = ConcurrentHashMap.newKeySet();
        for (Future<Path> file : files) {
            contents.add(Files.readString(file.get()));
        }
        assertThat(contents).hasSize(writers);
        try (var listing = Files.list(directory)) {
            assertThat(listing.map(path -> path.getFileName().toString()))
                    .hasSize(writers)
                    .contains("V20261117_120000__.sql", "V20261117_120000_2__.sql")
                    .allMatch(name -> name.matches("V20261117_120000(_\\d+)?__\\.sql"));
        }
    }
}
