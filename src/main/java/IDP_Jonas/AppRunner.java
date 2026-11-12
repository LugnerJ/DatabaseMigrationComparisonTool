package IDP_Jonas;

import IDP_Jonas.service.MigrationSqlGenerationService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class AppRunner implements CommandLineRunner {

    @Value("${migration.generation-runs}")
    private int generationRuns;

    private final MigrationSqlGenerationService migrationSqlGenerationService;

    public AppRunner(MigrationSqlGenerationService migrationSqlGenerationService) {
        this.migrationSqlGenerationService = migrationSqlGenerationService;
    }

    @Override
    public void run(String... args) {
        for (int i = 0; i < generationRuns; i++) {
            migrationSqlGenerationService.generateAndSaveMigration();
        }
    }
}
