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

@Slf4j
@Component
public class ConcurrentMigrationGenerator {

    private final MigrationSqlGenerationService generationService;

    public ConcurrentMigrationGenerator(MigrationSqlGenerationService generationService) {
        this.generationService = generationService;
    }

    public void generate(int runs, int threads) {
        if (runs <= 0) {
            return;
        }
        if (threads < 1) {
            throw new IllegalArgumentException("threads must be at least 1, was " + threads);
        }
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
                            generationService.generateAndSaveMigration();
                            completed.incrementAndGet();
                        } catch (RuntimeException e) {
                            firstFailure.compareAndSet(null, e);
                            remaining.set(0);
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
    }

    private static int claimRun(AtomicInteger remaining, int runs) {
        int before = remaining.getAndUpdate(left -> left > 0 ? left - 1 : 0);
        return before > 0 ? runs - before + 1 : 0;
    }
}
