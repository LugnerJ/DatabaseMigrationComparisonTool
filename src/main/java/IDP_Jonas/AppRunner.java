package IDP_Jonas;

import IDP_Jonas.service.ConcurrentMigrationGenerator;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class AppRunner implements CommandLineRunner {

    @Value("${migration.generation-runs}")
    private int generationRuns;

    @Value("${migration.concurrency:1}")
    private int concurrency;

    private final ConcurrentMigrationGenerator concurrentMigrationGenerator;

    public AppRunner(ConcurrentMigrationGenerator concurrentMigrationGenerator) {
        this.concurrentMigrationGenerator = concurrentMigrationGenerator;
    }

    @Override
    public void run(String... args) {
        concurrentMigrationGenerator.generate(generationRuns, concurrency);
    }
}
