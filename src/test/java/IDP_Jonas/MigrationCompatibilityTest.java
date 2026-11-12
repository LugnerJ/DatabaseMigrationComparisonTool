package IDP_Jonas;

import IDP_Jonas.execution.MigrationResult;
import IDP_Jonas.execution.MigrationExecutionException;
import IDP_Jonas.execution.MigrationExecutor;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.parallel.Execution;
import org.junit.jupiter.api.parallel.ExecutionMode;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import org.testcontainers.containers.GenericContainer;
import org.testcontainers.containers.PostgreSQLContainer;
import org.testcontainers.containers.wait.strategy.Wait;
import org.testcontainers.lifecycle.Startables;
import org.testcontainers.utility.DockerImageName;

import javax.sql.DataSource;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.Duration;
import java.util.*;
import java.util.stream.Stream;

import static org.assertj.core.api.Assertions.assertThat;

@Execution(ExecutionMode.CONCURRENT)
class MigrationCompatibilityTest {

    private static final MigrationExecutor.TransactionMode TRANSACTION_MODE = MigrationExecutor.TransactionMode.AUTOCOMMIT;
    private static final Duration STATEMENT_TIMEOUT = Duration.ofSeconds(120);

    private final String dbPassword = System.getenv().getOrDefault("CEDAR_PASSWORD", "iAmAHighlySecure!Password!1");
    private final String licenseKey = System.getenv("MY_LICENSE_KEY");

    PostgreSQLContainer<?> postgres = new PostgreSQLContainer<>("postgres:16-alpine")
            .withDatabaseName("postgres")
            .withUsername("postgres")
            .withPassword("iAmAHighlySecure!Password!1")
            .withTmpFs(Map.of("/var/lib/postgresql/data", "rw"))
            .withCommand("postgres", "-c", "fsync=off", "-c", "full_page_writes=off");
    GenericContainer<?> cedar = new GenericContainer<>(DockerImageName.parse("cedardb/cedardb"))
            .withExposedPorts(5432)
            .withEnv("CEDAR_PASSWORD", dbPassword)
            .withEnv("LICENSE_KEY", licenseKey)
            .withStartupTimeout(Duration.ofSeconds(30))
            .waitingFor(Wait.forListeningPort());

    private NamedParameterJdbcTemplate postgresTemplate;
    private NamedParameterJdbcTemplate cedarTemplate;
    private MigrationExecutor postgresExecutor;
    private MigrationExecutor cedarExecutor;

    @BeforeEach
    void setUpDatabases() {
        Startables.deepStart(postgres, cedar).join();
        String cedarJdbcUrl = "jdbc:postgresql://" + cedar.getHost() + ":" + cedar.getFirstMappedPort() + "/postgres?user=postgres&password=" + dbPassword;
        DriverManagerDataSource postgresDataSource = new DriverManagerDataSource(postgres.getJdbcUrl(), postgres.getUsername(), postgres.getPassword());
        DriverManagerDataSource cedarDataSource = new DriverManagerDataSource(cedarJdbcUrl);

        postgresTemplate = new NamedParameterJdbcTemplate(postgresDataSource);
        cedarTemplate = new NamedParameterJdbcTemplate(cedarDataSource);
        postgresExecutor = createMigrationExecutor(postgresDataSource);
        cedarExecutor = createMigrationExecutor(cedarDataSource);
    }

    private static MigrationExecutor createMigrationExecutor(DataSource dataSource) {
        return new MigrationExecutor(dataSource, TRANSACTION_MODE, STATEMENT_TIMEOUT);
    }

    @AfterEach
    void tearDownContainers() {
        if (postgres != null) postgres.stop();
        if (cedar != null) cedar.stop();
    }

    @Test
    void testSingleSQL() throws IOException {
        String testfile = "test.sql";
        System.out.println("Starting test for: " + testfile);
        String sqlQuery = Files.readString((Path.of("src/test/resources/migrations_clean/" + testfile)));
        DatabaseState pgBefore = new DatabaseState(postgresTemplate);
        DatabaseState cedarBefore = new DatabaseState(cedarTemplate);
        postgresExecutor.execute(sqlQuery).throwIfFailed();
        cedarExecutor.execute(sqlQuery).throwIfFailed();
        DatabaseState pgAfter = new DatabaseState(postgresTemplate);
        DatabaseState cedarAfter = new DatabaseState(cedarTemplate);

        DatabaseState pgDelta = pgAfter.calculateDelta(pgBefore);
        DatabaseState cedarDelta = cedarAfter.calculateDelta(cedarBefore);

        cedarDelta.assertMatches(pgDelta);
    }

    @ParameterizedTest
    @ValueSource(strings = {
            "V20260918_145429__.sql",
            "V20260820_180707__.sql",
            "V20260918_164936__.sql",
            "V20260918_165133__.sql",
            "V20260820_152052__.sql",
            "V20260918_170658__.sql",
            "V20260918_134029__.sql",
            "V20260918_160744__.sql",
            "V20260820_172457__.sql",
            "V20260918_135050__.sql",
            "V20260820_162012__.sql",

    })
    void testSingleSQLWithFreshContainers(String testfile) throws Exception {
        System.out.println(testfile);
        try (
                PostgreSQLContainer<?> freshPostgres = new PostgreSQLContainer<>("postgres:16-alpine")
                        .withDatabaseName("postgres")
                        .withUsername("postgres")
                        .withPassword("iAmAHighlySecure!Password!1")
                        .waitingFor(Wait.forSuccessfulCommand("pg_isready -U postgres"));

                GenericContainer<?> freshCedar = new GenericContainer<>(DockerImageName.parse("01417l70.c1.de1.container-registry.ovh.net/internal/cedardb:latest"))
                        .withExposedPorts(5432)
                        .withEnv("CEDAR_PASSWORD", dbPassword)
                        .withEnv("LICENSE_KEY", licenseKey)
                        .waitingFor(Wait.forSuccessfulCommand("pg_isready -U postgres"))
                        .withStartupTimeout(Duration.ofSeconds(30))
        ) {
            Startables.deepStart(freshPostgres, freshCedar).join();

            String cedarJdbcUrl = "jdbc:postgresql://" + freshCedar.getHost() + ":" + freshCedar.getFirstMappedPort() + "/postgres?user=postgres&password=" + dbPassword;
            DriverManagerDataSource postgresDataSource = new DriverManagerDataSource(freshPostgres.getJdbcUrl(), freshPostgres.getUsername(), freshPostgres.getPassword());
            DriverManagerDataSource cedarDataSource = new DriverManagerDataSource(cedarJdbcUrl);

            NamedParameterJdbcTemplate localPgTemplate = new NamedParameterJdbcTemplate(postgresDataSource);
            NamedParameterJdbcTemplate localCedarTemplate = new NamedParameterJdbcTemplate(cedarDataSource);

            System.out.println("Starting test for: " + testfile);
            String sqlQuery = Files.readString((Path.of("src/test/resources/migrations_clean/" + testfile)));

            DatabaseState pgBefore = new DatabaseState(localPgTemplate);
            DatabaseState cedarBefore = new DatabaseState(localCedarTemplate);

            createMigrationExecutor(postgresDataSource).execute(sqlQuery).throwIfFailed();
            createMigrationExecutor(cedarDataSource).execute(sqlQuery).throwIfFailed();
            DatabaseState pgAfter = new DatabaseState(localPgTemplate);
            DatabaseState cedarAfter = new DatabaseState(localCedarTemplate);

            DatabaseState pgDelta = pgAfter.calculateDelta(pgBefore);
            DatabaseState cedarDelta = cedarAfter.calculateDelta(cedarBefore);

            cedarDelta.assertMatches(pgDelta);
        }
    }

    @ParameterizedTest(name = "Compare state DELTA for {0}")
    @MethodSource("provideSqlFiles")
    void testSqlStatementDeltaAgainstBothDatabases(Path sqlFilePath) throws Exception {
        System.out.println("Current test file: " + sqlFilePath);

        String sqlQuery = Files.readString(sqlFilePath);

        DatabaseState pgBefore = new DatabaseState(postgresTemplate);
        DatabaseState cedarBefore = new DatabaseState(cedarTemplate);

        postgresExecutor.execute(sqlQuery).throwIfFailed();
        executeCedarAndHandleKnownIssues(sqlFilePath, sqlQuery);

        DatabaseState pgAfter = new DatabaseState(postgresTemplate);
        DatabaseState cedarAfter = new DatabaseState(cedarTemplate);

        DatabaseState pgDelta = pgAfter.calculateDelta(pgBefore);
        DatabaseState cedarDelta = cedarAfter.calculateDelta(cedarBefore);
        assertDatabaseStability(cedarTemplate, "cedar");
        assertDatabaseStability(postgresTemplate, "postgres");
        cedarDelta.assertMatches(pgDelta);

        moveSqlFile(sqlFilePath, "migrations_success", "successful execution");
    }

    @Test
    void testSequentialMigrationsWithoutRestart() throws Exception {
        System.out.println("Starting sequential migrations test...");
        List<Path> sqlFiles = provideSqlFiles().sorted().toList();
        DatabaseState pgInitial = new DatabaseState(postgresTemplate);
        DatabaseState cedarInitial = new DatabaseState(cedarTemplate);

        for (Path sqlFilePath : sqlFiles) {
            System.out.println("Executing sequential migration: " + sqlFilePath.getFileName());
            String sqlQuery = Files.readString(sqlFilePath);
            MigrationResult postgresResult = postgresExecutor.execute(sqlQuery);
            MigrationResult cedarResult = cedarExecutor.execute(sqlQuery);
            boolean pgFailed = !postgresResult.isSuccessful();
            boolean cedarFailed = !cedarResult.isSuccessful();

            if (pgFailed) {
                System.out.println("  -> Postgres error for " + sqlFilePath.getFileName() + ": " + postgresResult.errorDescription());
            }
            if (cedarFailed) {
                System.out.println("  -> Cedar error for " + sqlFilePath.getFileName() + ": " + cedarResult.errorDescription());
            }
            assertThat(cedarFailed)
                    .as("Behavior mismatch (Success/Error) for script: " + sqlFilePath.getFileName())
                    .isEqualTo(pgFailed);
        }
        System.out.println("All sequential migrations executed. Comparing final accumulated state...");
        DatabaseState pgFinal = new DatabaseState(postgresTemplate);
        DatabaseState cedarFinal = new DatabaseState(cedarTemplate);
        DatabaseState pgTotalDelta = pgFinal.calculateDelta(pgInitial);
        DatabaseState cedarTotalDelta = cedarFinal.calculateDelta(cedarInitial);
        cedarTotalDelta.assertMatches(pgTotalDelta);
    }

    private void executeCedarAndHandleKnownIssues(Path sqlFilePath, String sqlQuery) throws Exception {
        MigrationResult result = cedarExecutor.execute(sqlQuery);
        if (!result.isSuccessful()) {
            String errorMessage = result.errorMessage().toLowerCase();
            if (errorMessage.contains("not implemented yet")) {
                moveSqlFile(sqlFilePath, "migrations_unsupported", "not yet implemented");
                System.out.println(errorMessage);
                Assumptions.abort("Feature is not yet implemented in cedar");
            } else if (errorMessage.contains("unsupported argument types") || errorMessage.contains(".*type \".*\" does not exist.*") || errorMessage.contains("unknown function or overload")) {
                moveSqlFile(sqlFilePath, "migrations_type_errors", "type error");
                Assumptions.abort("Query contains unsupported types");
            } else if (errorMessage.contains("does not exist") || errorMessage.contains("not supported") || errorMessage.contains("not yet supported")) {
                moveSqlFile(sqlFilePath, "known_issues", "known issue");
                Assumptions.abort("Query contains unsupported feature");
            } else {
                throw new MigrationExecutionException(result);
            }
        }
    }

    private void moveSqlFile(Path sqlFilePath, String targetDirectory, String reason) throws IOException {
        Path targetDir = Paths.get("src/test/resources", targetDirectory);
        if (!Files.exists(targetDir)) {
            Files.createDirectories(targetDir);
        }
        Path targetPath = targetDir.resolve(sqlFilePath.getFileName());
        Files.move(sqlFilePath, targetPath, StandardCopyOption.REPLACE_EXISTING);
        System.out.println("File moved due to '" + reason + "': " + sqlFilePath.getFileName());
    }

    static Stream<Path> provideSqlFiles() throws IOException {
        Path sqlDirectory = Paths.get("src/test/resources/migrations_clean");
        return Files.walk(sqlDirectory)
                .filter(Files::isRegularFile)
                .filter(path -> path.toString().endsWith(".sql"));
    }

    // additional validation after each query
    private void assertDatabaseStability(NamedParameterJdbcTemplate template, String dbName) {
        try {
            String invalidIndexSql = SystemCatalogQuery.STABILITY_INVALID_INDEXES.getSql();
            List<String> invalidIndexes = template.queryForList(invalidIndexSql, Map.of(), String.class);
            assertThat(invalidIndexes)
                    .as(dbName + ": Invalid indexes found (e.g., due to an aborted CREATE INDEX CONCURRENTLY)")
                    .isEmpty();
        } catch (Exception e) {
            System.out.println(dbName + " (Warning): System table 'pg_index' is not supported or encountered an error. " + e.getMessage());
        }

        try {
            String viewsSql = SystemCatalogQuery.STABILITY_PUBLIC_VIEWS.getSql();
            List<String> views = template.queryForList(viewsSql, Map.of(), String.class);
            for (String view : views) {
                try {
                    template.getJdbcTemplate().execute("EXPLAIN SELECT * FROM \"" + view + "\"");
                } catch (Exception e) {
                    Assertions.fail(dbName + ": View '" + view + "' is broken after the migration. Cause: " + e.getMessage());
                }
            }
        } catch (AssertionError ae) {
            throw ae;
        } catch (Exception e) {
            System.out.println(dbName + " (Warning): View check via 'information_schema.views' was skipped. " + e.getMessage());
        }

        try {
            String txSql = SystemCatalogQuery.STABILITY_HANGING_TRANSACTIONS.getSql();
            List<String> hangingTx = template.queryForList(txSql, Map.of(), String.class);
            assertThat(hangingTx)
                    .as(dbName + ": Hanging queries ('idle in transaction') found. A transaction was not closed properly!")
                    .isEmpty();
        } catch (Exception e) {
            System.out.println(dbName + " (Warning): System view 'pg_stat_activity' is not supported. " + e.getMessage());
        }
    }

    static class DatabaseState {
        private final Map<String, List<Map<String, Object>>> data;

        public DatabaseState(NamedParameterJdbcTemplate template) {
            this.data = new HashMap<>();
            MapSqlParameterSource params = new MapSqlParameterSource();

            for (SystemCatalogQuery query : SystemCatalogQuery.values()) {
                if (query.isEnabled()) {
                    data.put(query.getKey(), template.queryForList(query.getSql(), params));
                }
            }
        }

        private DatabaseState(Map<String, List<Map<String, Object>>> data) {
            this.data = data;
        }

        public DatabaseState calculateDelta(DatabaseState beforeState) {
            Map<String, List<Map<String, Object>>> deltaMap = new HashMap<>();

            for (String key : this.data.keySet()) {
                List<Map<String, Object>> delta = new ArrayList<>(this.data.get(key));
                if (beforeState.data.containsKey(key)) {
                    Set<Map<String, Object>> beforeSet = new HashSet<>(beforeState.data.get(key));
                    delta.removeIf(beforeSet::contains);
                }
                deltaMap.put(key, delta);
            }
            return new DatabaseState(deltaMap);
        }

        public void assertMatches(DatabaseState expectedDelta) {
            for (String key : this.data.keySet()) {
                assertThat(this.data.get(key))
                        .as("Delta mismatch for System catalog: " + key)
                        .isEqualTo(expectedDelta.data.get(key));
            }
        }
    }
}