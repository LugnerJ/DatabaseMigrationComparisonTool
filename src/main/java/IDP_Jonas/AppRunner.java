package IDP_Jonas;

import IDP_Jonas.service.MigrationSqlGenerationService;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class AppRunner implements CommandLineRunner {

    private static final int GENERATION_RUNS = 300;

    private final MigrationSqlGenerationService migrationSqlGenerationService;

    public AppRunner(MigrationSqlGenerationService migrationSqlGenerationService) {
        this.migrationSqlGenerationService = migrationSqlGenerationService;
    }

    @Override
    public void run(String... args) {
        for (int i = 0; i < GENERATION_RUNS; i++) {
            migrationSqlGenerationService.generateAndSaveMigration();
        }
    }
}
