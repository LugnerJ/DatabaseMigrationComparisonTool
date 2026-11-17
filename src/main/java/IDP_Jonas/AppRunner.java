package IDP_Jonas;

import IDP_Jonas.service.ConcurrentMigrationGenerator;
import IDP_Jonas.service.MigrationSqlGenerationService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class AppRunner implements CommandLineRunner {

    @Value("${migration.generation-runs}")
    private int generationRuns;

    /** 1 runs the generations one after another, more runs that many generations at the same time. */
    @Value("${migration.concurrency:1}")
    private int concurrency;

    private final MigrationSqlGenerationService migrationSqlGenerationService;
    private final ConcurrentMigrationGenerator concurrentMigrationGenerator;

    public AppRunner(MigrationSqlGenerationService migrationSqlGenerationService,
                     ConcurrentMigrationGenerator concurrentMigrationGenerator) {
        this.migrationSqlGenerationService = migrationSqlGenerationService;
        this.concurrentMigrationGenerator = concurrentMigrationGenerator;
    }

    @Override
    public void run(String... args) {
        if (concurrency > 1) {
            concurrentMigrationGenerator.generate(generationRuns, concurrency);
            return;
        }
        for (int i = 0; i < generationRuns; i++) {
            migrationSqlGenerationService.generateAndSaveMigration();
        }
    }
}
