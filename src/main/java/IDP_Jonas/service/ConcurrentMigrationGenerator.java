package IDP_Jonas.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

/**
 * Runs the migration generation on several threads. Every thread repeatedly claims one run from a shared
 * {@link AtomicInteger} until none are left, so exactly {@code runs} generations happen, no matter how many threads.
 * <p>
 * If a run throws (e.g. the LLM's usage limit is reached), no further runs are claimed, the runs already in progress
 * finish, and the first exception is rethrown, the same way the sequential loop stops on the first exception.
 */
@Slf4j
@Component
public class ConcurrentMigrationGenerator {

    private final MigrationSqlGenerationService generationService;

    public ConcurrentMigrationGenerator(MigrationSqlGenerationService generationService) {
        this.generationService = generationService;
    }

    /** @return the number of runs that were executed */
    public int generate(int runs, int threads) {
        return runConcurrently(runs, threads, generationService::generateAndSaveMigration);
    }

    /**
     * Runs {@code task} exactly {@code runs} times on {@code threads} threads (fewer if one run throws).
     *
     * @return the number of runs that completed without an exception
     */
    static int runConcurrently(int runs, int threads, Runnable task) {
        if (runs <= 0) {
            return 0;
        }
        if (threads < 1) {
            throw new IllegalArgumentException("threads must be at least 1, was " + threads);
        }
        // runs that still have to be started; a run is claimed by decrementing, it never goes below 0
        AtomicInteger remaining = new AtomicInteger(runs);
        AtomicInteger completed = new AtomicInteger();
        AtomicReference<RuntimeException> firstFailure = new AtomicReference<>();
        int workers = Math.min(threads, runs);

        try (ExecutorService executor = Executors.newFixedThreadPool(workers,
                Thread.ofPlatform().name("migration-generator-", 1).factory())) {
            List<Future<?>> futures = new ArrayList<>();
            for (int i = 0; i < workers; i++) {
                futures.add(executor.submit(() -> {
                    int run;
                    while ((run = claimRun(remaining, runs)) > 0) {
                        try {
                            log.info("Starting generation run {}/{}", run, runs);
                            task.run();
                            completed.incrementAndGet();
                        } catch (RuntimeException e) {
                            firstFailure.compareAndSet(null, e);
                            remaining.set(0); // the other threads stop after their current run
                            log.error("Generation run {}/{} failed, no new runs are started", run, runs, e);
                        }
                    }
                }));
            }
            for (Future<?> future : futures) {
                future.get();
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException("Interrupted while generating migrations", e);
        } catch (ExecutionException e) {
            throw new IllegalStateException("Generation worker failed", e.getCause());
        }

        if (firstFailure.get() != null) {
            throw firstFailure.get();
        }
        log.info("Finished {} generation runs on {} threads", completed.get(), workers);
        return completed.get();
    }

    /** Atomically takes one run; @return its 1-based number, or 0 if no runs are left. */
    private static int claimRun(AtomicInteger remaining, int runs) {
        int before = remaining.getAndUpdate(left -> left > 0 ? left - 1 : 0);
        return before > 0 ? runs - before + 1 : 0;
    }
}
