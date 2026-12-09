package IDP_Jonas;

import IDP_Jonas.bugs.BugEvidence;
import IDP_Jonas.bugs.BugRegistry;
import IDP_Jonas.bugs.BugSignature;
import IDP_Jonas.bugs.BugTriage;
import IDP_Jonas.bugs.Detection;
import IDP_Jonas.bugs.KnownLimitations;
import IDP_Jonas.bugs.Triage;
import IDP_Jonas.execution.MigrationResult;
import IDP_Jonas.execution.MigrationExecutionException;
import IDP_Jonas.execution.MigrationExecutor;
import IDP_Jonas.execution.SqlScriptSplitter;
import IDP_Jonas.issues.DuplicateCheck;
import IDP_Jonas.issues.GithubIssues;
import IDP_Jonas.issues.IssueReport;
import IDP_Jonas.llm.LlmClient;
import IDP_Jonas.reduce.DatabaseResetter;
import IDP_Jonas.reduce.LlmCandidateProposer;
import IDP_Jonas.reduce.LlmClients;
import IDP_Jonas.reduce.Reducer;
import IDP_Jonas.reduce.ReproducerOracle;
import IDP_Jonas.results.OutcomeStore;
import IDP_Jonas.state.DatabaseState;
import IDP_Jonas.state.StateDiff;
import com.fasterxml.jackson.databind.JsonNode;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.condition.EnabledIfSystemProperty;
import org.junit.jupiter.api.parallel.Execution;
import org.junit.jupiter.api.parallel.ExecutionMode;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.opentest4j.TestAbortedException;
import org.springframework.boot.convert.DurationStyle;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.datasource.DelegatingDataSource;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import com.github.dockerjava.api.exception.NotModifiedException;
import com.github.dockerjava.api.model.ExposedPort;
import com.github.dockerjava.api.model.Ports;
import org.testcontainers.DockerClientFactory;
import org.testcontainers.containers.GenericContainer;
import org.testcontainers.containers.PostgreSQLContainer;
import org.testcontainers.containers.wait.strategy.Wait;
import org.testcontainers.lifecycle.Startables;
import org.testcontainers.utility.DockerImageName;

import javax.sql.DataSource;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.time.Duration;
import java.util.*;
import java.util.concurrent.CompletableFuture;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static org.assertj.core.api.Assertions.assertThat;
import java.util.concurrent.locks.ReentrantLock;
import java.util.concurrent.BlockingDeque;
import java.util.concurrent.LinkedBlockingDeque;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.sql.SQLException;

@Execution(ExecutionMode.CONCURRENT)
class MigrationCompatibilityTest {

    private static final MigrationExecutor.TransactionMode TRANSACTION_MODE = MigrationExecutor.TransactionMode.AUTOCOMMIT;
    private static final Duration STATEMENT_TIMEOUT = Duration.ofSeconds(120);
    private static final Duration REDUCTION_STATEMENT_TIMEOUT = Duration.ofSeconds(30);
    private static final Duration CEDAR_STARTUP_TIMEOUT = Duration.ofMinutes(2);
    // longer than the statement timeout, so only a server that hangs and ignores the cancel runs into it
    private static final Duration SOCKET_TIMEOUT = STATEMENT_TIMEOUT.plusMinutes(1);
    private static final int LIVENESS_TIMEOUT_SECONDS = 20;
    private static final int CRASH_LOG_LINES = 30;
    // Cedar normally stops within a second after SIGTERM, anything above this is not a clean shutdown
    private static final int CEDAR_STOP_TIMEOUT_SECONDS = 60;
    private static final Pattern CEDAR_LISTENING = Pattern.compile("Listening on ");
    // Without a limit a Cedar that grows too much eats the shared Docker memory and the OOM killer
    // hits a container of some other test instead.
    private static final long CEDAR_MEMORY_BYTES = parseMemory(System.getProperty("cedar.memory", "2g"));
    private static final boolean AUTO_REDUCE =
            !"false".equalsIgnoreCase(System.getProperty("bugRegistry.autoReduce", "true"));
    private static final boolean AUTO_ISSUE = Boolean.getBoolean("bugRegistry.autoIssue");
    private static final BugRegistry BUG_REGISTRY =
            new BugRegistry(Paths.get(System.getProperty("bugRegistry.dir", "bug_registry")));
    private static final Path MIGRATIONS_DIR =
            Paths.get(System.getProperty("migrations.dir", "src/test/resources/migrations"));
    private static final OutcomeStore OUTCOMES =
            new OutcomeStore(Paths.get(System.getProperty("migrations.outcomes", "results/outcomes.json")));
    private static final KnownLimitations KNOWN_LIMITATIONS = KnownLimitations.load();

    private static final Progress DELTA_PROGRESS = new Progress("delta");
    private static final Progress REDUCE_PROGRESS = new Progress("reduce");
    private static final Progress REFINE_PROGRESS = new Progress("refine");
    private static final Progress ISSUE_PROGRESS = new Progress("issue");

    // two bugs of the same group running in parallel must not both open an issue
    private static final ReentrantLock ISSUE_LOCK = new ReentrantLock();
    private final List<String> progressNotes = new ArrayList<>();

    private static final String DB_PASSWORD = System.getenv().getOrDefault("CEDAR_PASSWORD", "iAmAHighlySecure!Password!1");
    private static final String LICENSE_KEY = System.getenv("MY_LICENSE_KEY");
    // Tests per container pair. Default 1 so nothing left over from an earlier migration (e.g. Cedar's
    // memory usage) can influence the next one. With more, DatabaseResetter resets and verifies in between.
    private static final int CONTAINER_REUSE = Math.max(1, Integer.getInteger("containers.reuse", 1));
    private static final BlockingDeque<Slot> IDLE_SLOTS = new LinkedBlockingDeque<>();
    // these lines contain the license holder and key, keep them out of crash reports
    private static final Pattern LICENSE_LOG_LINE = Pattern.compile("(?i)license (registered to|\\.key)|license\\.key=");

    private static final class Slot {
        PostgreSQLContainer<?> postgres;
        GenericContainer<?> cedar;
        DatabaseConnections postgresConnections;
        DatabaseConnections cedarConnections;
        DatabaseResetter postgresResetter;
        DatabaseResetter cedarResetter;
        int uses;
        boolean discard;

        void stop() {
            if (postgresConnections != null) postgresConnections.close();
            if (cedarConnections != null) cedarConnections.close();
            if (postgres != null) postgres.stop();
            if (cedar != null) cedar.stop();
        }
    }

    /** The containers of the running test. */
    private Slot slot;
    private NamedParameterJdbcTemplate postgresTemplate;
    private NamedParameterJdbcTemplate cedarTemplate;
    private MigrationExecutor postgresExecutor;
    private MigrationExecutor cedarExecutor;
    private MigrationExecutor postgresRollbackExecutor;
    private MigrationExecutor cedarRollbackExecutor;
    /** Verified state of both databases before the migration of this test (the reset or the fresh start). */
    private DatabaseState postgresClean;
    private DatabaseState cedarClean;

    private static PostgreSQLContainer<?> newPostgresContainer() {
        return new PostgreSQLContainer<>("postgres:16-alpine")
                .withDatabaseName("postgres")
                .withUsername("postgres")
                .withPassword("iAmAHighlySecure!Password!1")
                .withTmpFs(Map.of("/var/lib/postgresql/data", "rw"))
                .withCommand("postgres", "-c", "fsync=off", "-c", "full_page_writes=off")
                .withStartupAttempts(3);
    }

    private static GenericContainer<?> newCedarContainer() {
        return new GenericContainer<>(DockerImageName.parse("cedardb/cedardb"))
                .withExposedPorts(5432)
                .withEnv("CEDAR_PASSWORD", DB_PASSWORD)
                .withEnv("LICENSE_KEY", LICENSE_KEY)
                // with 8 tests in parallel, each with its own containers, a start can take well over 30 s
                .withStartupTimeout(CEDAR_STARTUP_TIMEOUT)
                .withStartupAttempts(3)
                // not forListeningPort: during init Cedar runs a temporary server (to create the user) that already
                // listens and is then restarted, so the first connection could hit the restart ("Connection reset").
                // Only the final server logs "Listening on".
                .waitingFor(Wait.forLogMessage(".*Listening on .*\\n", 1))
                // no swap on top, so the limit is the memory Cedar really has
                .withCreateContainerCmdModifier(cmd -> cmd.getHostConfig()
                        .withMemory(CEDAR_MEMORY_BYTES).withMemorySwap(CEDAR_MEMORY_BYTES));
    }

    // 2g, 1536m, 512k or plain bytes
    static long parseMemory(String value) {
        String text = value.strip().toLowerCase(Locale.ROOT);
        long factor = switch (text.isEmpty() ? ' ' : text.charAt(text.length() - 1)) {
            case 'g' -> 1024L * 1024 * 1024;
            case 'm' -> 1024L * 1024;
            case 'k' -> 1024L;
            default -> 1;
        };
        String number = factor == 1 ? text : text.substring(0, text.length() - 1);
        return Long.parseLong(number.strip()) * factor;
    }

    private static String cedarJdbcUrl(GenericContainer<?> cedarContainer) {
        return cedarBaseUrl(cedarContainer) + "&socketTimeout=" + SOCKET_TIMEOUT.toSeconds();
    }

    private static String cedarBaseUrl(GenericContainer<?> cedarContainer) {
        return "jdbc:postgresql://" + cedarContainer.getHost() + ":" + cedarPort(cedarContainer)
                + "/postgres?user=postgres&password=" + DB_PASSWORD;
    }

    // getFirstMappedPort() keeps returning the port of the first start, but Docker assigns a new one on restart
    private static int cedarPort(GenericContainer<?> cedarContainer) {
        try {
            Ports.Binding[] bindings = cedarContainer.getCurrentContainerInfo().getNetworkSettings().getPorts()
                    .getBindings().get(ExposedPort.tcp(5432));
            if (bindings != null && bindings.length > 0) {
                return Integer.parseInt(bindings[0].getHostPortSpec());
            }
        } catch (RuntimeException e) {
            // stopped or removed: no current binding, the port of the start is as good as any
        }
        return cedarContainer.getFirstMappedPort();
    }

    /** docker stop + start on the same container. Returns null if Cedar came back, otherwise what went wrong. */
    static Detection.Crash restartCedarServer(GenericContainer<?> container, DatabaseConnections connections) {
        var docker = DockerClientFactory.instance().client();
        String id = container.getContainerId();
        long listeningBefore = countListening(container);
        try {
            docker.stopContainerCmd(id).withTimeout(CEDAR_STOP_TIMEOUT_SECONDS).exec();
        } catch (NotModifiedException e) {
            return new Detection.Crash(Detection.Crash.CONTAINER_STOPPED, describeStopped(container));
        }
        var state = docker.inspectContainerCmd(id).exec().getState();
        Long exitCode = state.getExitCodeLong();
        if (exitCode == null || exitCode != 0) {
            return new Detection.Crash(Detection.Crash.NO_CLEAN_SHUTDOWN, "docker stop (SIGTERM, killed after "
                    + CEDAR_STOP_TIMEOUT_SECONDS + " s): exit code " + exitCode
                    + (Boolean.TRUE.equals(state.getOOMKilled()) ? ", killed because it ran out of memory" : "")
                    + lastLogLines(container));
        }
        docker.startContainerCmd(id).exec();
        long deadline = System.nanoTime() + CEDAR_STARTUP_TIMEOUT.toNanos();
        while (countListening(container) <= listeningBefore) {
            if (!container.isRunning()) {
                return new Detection.Crash(Detection.Crash.CONTAINER_STOPPED, "after the restart: "
                        + describeStopped(container));
            }
            if (System.nanoTime() > deadline) {
                return new Detection.Crash(Detection.Crash.NOT_RESPONDING, "not listening " + CEDAR_STARTUP_TIMEOUT
                        .toSeconds() + " s after the restart" + lastLogLines(container));
            }
            try {
                Thread.sleep(250);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new IllegalStateException("interrupted while waiting for the restarted Cedar", e);
            }
        }
        connections.retarget(cedarJdbcUrl(container), "postgres", DB_PASSWORD);
        return checkAlive(container, cedarBaseUrl(container), "postgres", DB_PASSWORD);
    }

    private static long countListening(GenericContainer<?> container) {
        return CEDAR_LISTENING.matcher(container.getLogs()).results().count();
    }

    private static DatabaseConnections postgresConnections(PostgreSQLContainer<?> container) {
        return new DatabaseConnections(container.getJdbcUrl(), container.getUsername(), container.getPassword());
    }

    private static DatabaseConnections cedarConnections(GenericContainer<?> container) {
        return new DatabaseConnections(cedarJdbcUrl(container), "postgres", DB_PASSWORD);
    }

    private Detection.Crash checkCedarAlive() {
        return checkAlive(slot.cedar, cedarBaseUrl(slot.cedar), "postgres", DB_PASSWORD);
    }

    private Detection.Crash checkPostgresAlive() {
        return checkAlive(slot.postgres, slot.postgres.getJdbcUrl(), slot.postgres.getUsername(),
                slot.postgres.getPassword());
    }

    /** null if the container runs and answers SELECT 1, otherwise how it died. */
    private static Detection.Crash checkAlive(GenericContainer<?> container, String jdbcUrl, String user,
                                              String password) {
        if (!container.isRunning()) {
            return new Detection.Crash(Detection.Crash.CONTAINER_STOPPED, describeStopped(container));
        }
        int timeout = LIVENESS_TIMEOUT_SECONDS;
        String probeUrl = jdbcUrl + (jdbcUrl.contains("?") ? "&" : "?")
                + "connectTimeout=" + timeout + "&socketTimeout=" + timeout + "&loginTimeout=" + timeout;
        try (Connection connection = DriverManager.getConnection(probeUrl, user, password);
             Statement statement = connection.createStatement()) {
            statement.setQueryTimeout(timeout);
            statement.execute("SELECT 1");
            return null;
        } catch (SQLException e) {
            if (!container.isRunning()) {
                // the container was still shutting down at the first check
                return new Detection.Crash(Detection.Crash.CONTAINER_STOPPED, describeStopped(container));
            }
            return new Detection.Crash(Detection.Crash.NOT_RESPONDING, "SELECT 1 failed: "
                    + Progress.firstLine(String.valueOf(e.getMessage())) + lastLogLines(container));
        }
    }

    private static String describeStopped(GenericContainer<?> container) {
        String state;
        try {
            var containerState = container.getCurrentContainerInfo().getState();
            state = "exit code " + containerState.getExitCodeLong()
                    + (Boolean.TRUE.equals(containerState.getOOMKilled()) ? ", killed because it ran out of memory" : "");
        } catch (RuntimeException e) {
            state = "state unknown: " + e.getMessage();
        }
        return state + lastLogLines(container);
    }

    static String lastLogLines(GenericContainer<?> container) {
        try {
            return lastLogLines(container.getLogs());
        } catch (RuntimeException e) {
            return "\n(container log not available: " + e.getMessage() + ")";
        }
    }

    static String lastLogLines(String log) {
        List<String> lines = log.lines().filter(line -> !LICENSE_LOG_LINE.matcher(line).find()).toList();
        return "\nLast " + Math.min(CRASH_LOG_LINES, lines.size()) + " lines of the container log:\n"
                + String.join("\n", lines.subList(Math.max(0, lines.size() - CRASH_LOG_LINES), lines.size()));
    }

    @BeforeEach
    void setUpDatabases() {
        Slot taken = IDLE_SLOTS.pollFirst();
        if (taken != null && taken.uses >= CONTAINER_REUSE) {
            taken.stop();
            taken = null;
        }
        if (taken != null && !prepareForReuse(taken)) {
            taken.stop();
            taken = null;
        }
        if (taken == null) {
            taken = startSlot();
        }
        bind(taken);
    }

    private Slot startSlot() {
        Slot started = new Slot();
        started.postgres = newPostgresContainer();
        started.cedar = newCedarContainer();
        try {
            Startables.deepStart(started.postgres, started.cedar).join();
            started.postgresConnections = postgresConnections(started.postgres);
            started.cedarConnections = cedarConnections(started.cedar);
            CompletableFuture<DatabaseResetter> cedarResetter = CompletableFuture.supplyAsync(() ->
                    new DatabaseResetter(started.cedarConnections.template(), () -> restartCedar(started)));
            started.postgresResetter = new DatabaseResetter(started.postgresConnections.template(),
                    () -> restartPostgres(started));
            started.cedarResetter = cedarResetter.join();
        } catch (RuntimeException e) {
            started.stop();
            throw e;
        }
        return started;
    }

    private boolean prepareForReuse(Slot reused) {
        if (checkAlive(reused.postgres, reused.postgres.getJdbcUrl(), reused.postgres.getUsername(),
                reused.postgres.getPassword()) != null
                || checkAlive(reused.cedar, cedarBaseUrl(reused.cedar), "postgres", DB_PASSWORD) != null) {
            return false;
        }
        try {
            CompletableFuture<Void> cedarReset = CompletableFuture.runAsync(reused.cedarResetter::reset);
            reused.postgresResetter.reset();
            cedarReset.join();
            return true;
        } catch (RuntimeException e) {
            System.out.println("Reset of reused containers failed, starting new ones: " + Progress.firstLine(e.toString()));
            return false;
        }
    }

    private void bind(Slot taken) {
        slot = taken;
        slot.uses++;
        slot.postgresResetter.resetCounters();
        slot.cedarResetter.resetCounters();
        postgresTemplate = slot.postgresConnections.template();
        cedarTemplate = slot.cedarConnections.template();
        postgresExecutor = createMigrationExecutor(slot.postgresConnections.migrations());
        cedarExecutor = createMigrationExecutor(slot.cedarConnections.migrations());
        postgresRollbackExecutor = new MigrationExecutor(slot.postgresConnections.migrations(),
                MigrationExecutor.TransactionMode.ROLLBACK, STATEMENT_TIMEOUT);
        cedarRollbackExecutor = new MigrationExecutor(slot.cedarConnections.migrations(),
                MigrationExecutor.TransactionMode.ROLLBACK, STATEMENT_TIMEOUT);
        postgresClean = slot.postgresResetter.baseline();
        cedarClean = slot.cedarResetter.baseline();
    }

    // used by the resetters when even a hard reset doesn't get the database clean again
    private static void restartPostgres(Slot target) {
        target.postgres.stop();
        target.postgres = newPostgresContainer();
        target.postgres.start();
        target.postgresConnections.retarget(target.postgres.getJdbcUrl(), target.postgres.getUsername(),
                target.postgres.getPassword());
    }

    private static void restartCedar(Slot target) {
        target.cedar.stop();
        target.cedar = newCedarContainer();
        target.cedar.start();
        target.cedarConnections.retarget(cedarJdbcUrl(target.cedar), "postgres", DB_PASSWORD);
    }

    private Resetters newResetters() {
        return new Resetters(slot.postgresResetter, slot.cedarResetter);
    }

    private static MigrationExecutor createMigrationExecutor(DataSource dataSource) {
        return new MigrationExecutor(dataSource, TRANSACTION_MODE, STATEMENT_TIMEOUT);
    }

    private Detection.Database postgresDatabase() {
        return new Detection.Database(postgresTemplate, postgresExecutor, this::checkPostgresAlive,
                postgresRollbackExecutor);
    }

    private Detection.Database cedarDatabase() {
        return new Detection.Database(cedarTemplate, cedarExecutor, this::checkCedarAlive, cedarRollbackExecutor,
                () -> restartCedarServer(slot.cedar, slot.cedarConnections));
    }

    @AfterEach
    void tearDownContainers() {
        if (slot == null) {
            return;
        }
        if (slot.discard || CONTAINER_REUSE <= 1) {
            slot.stop();
        } else {
            IDLE_SLOTS.addFirst(slot);
        }
        slot = null;
    }

    @Test
    void testSingleSQL() throws IOException {
        String testfile = "test.sql";
        System.out.println("Starting test for: " + testfile);
        String sqlQuery = Files.readString((MIGRATIONS_DIR.resolve(testfile)));
        DatabaseState pgBefore = new DatabaseState(postgresTemplate);
        DatabaseState cedarBefore = new DatabaseState(cedarTemplate);
        postgresExecutor.execute(sqlQuery).throwIfFailed();
        cedarExecutor.execute(sqlQuery).throwIfFailed();
        DatabaseState pgAfter = new DatabaseState(postgresTemplate);
        DatabaseState cedarAfter = new DatabaseState(cedarTemplate);

        DatabaseState pgDelta = pgAfter.calculateDelta(pgBefore);
        DatabaseState cedarDelta = cedarAfter.calculateDelta(cedarBefore);

        assertNoDiff(cedarDelta.diff(pgDelta));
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
        // the same containers (memory limit, wait strategy, timeouts) as every other test, but started for this one
        try (PostgreSQLContainer<?> freshPostgres = newPostgresContainer();
             GenericContainer<?> freshCedar = newCedarContainer()) {
            Startables.deepStart(freshPostgres, freshCedar).join();
            try (DatabaseConnections postgresConnections = postgresConnections(freshPostgres);
                 DatabaseConnections cedarConnections = cedarConnections(freshCedar)) {
                System.out.println("Starting test for: " + testfile);
                String sqlQuery = Files.readString(MIGRATIONS_DIR.resolve(testfile));

                DatabaseState pgBefore = new DatabaseState(postgresConnections.template());
                DatabaseState cedarBefore = new DatabaseState(cedarConnections.template());

                createMigrationExecutor(postgresConnections.migrations()).execute(sqlQuery).throwIfFailed();
                createMigrationExecutor(cedarConnections.migrations()).execute(sqlQuery).throwIfFailed();
                DatabaseState pgDelta = new DatabaseState(postgresConnections.template()).calculateDelta(pgBefore);
                DatabaseState cedarDelta = new DatabaseState(cedarConnections.template()).calculateDelta(cedarBefore);

                assertNoDiff(cedarDelta.diff(pgDelta));
            }
        }
    }

    // main test, see README for the outcomes and -Dmigrations.select
    @ParameterizedTest(name = "Compare state DELTA for {0}", allowZeroInvocations = true)
    @MethodSource("provideDeltaFiles")
    void testSqlStatementDeltaAgainstBothDatabases(Path sqlFilePath) throws Exception {
        String testCase = sqlFilePath.getFileName().toString();
        DELTA_PROGRESS.start(testCase);
        String outcome = OutcomeStore.Outcome.ERROR.name();
        String detail = "";
        Classification classification = null;
        try {
            System.out.println("Current test file: " + sqlFilePath);
            classification = compareDelta(sqlFilePath);
            OUTCOMES.record(testCase, classification.outcome(), classification.signatures(), classification.detail(),
                    cedarVersion());
            outcome = classification.outcome().name();
            detail = classification.detail();
            switch (classification.outcome()) {
                case SUCCESS -> {
                }
                case BUG -> Assertions.fail(classification.detail() + (classification.signatures().isEmpty() ? ""
                        : "\nBugs: " + String.join(", ", classification.signatures())));
                default -> Assumptions.abort(classification.outcome() + ": " + classification.detail());
            }
        } catch (Throwable e) {
            if (classification == null) {
                detail = Progress.firstLine(e.toString());
                OUTCOMES.record(testCase, OutcomeStore.Outcome.ERROR, List.of(), detail, null);
                if (slot != null) {
                    // the test broke off somewhere: don't hand containers in an unknown state to the next test
                    slot.discard = true;
                }
            }
            throw e;
        } finally {
            List<String> parts = new ArrayList<>();
            if (!detail.isEmpty()) {
                parts.add(detail);
            }
            parts.addAll(progressNotes);
            DELTA_PROGRESS.finish(testCase, outcome, String.join("; ", parts));
        }
    }

    private record Classification(OutcomeStore.Outcome outcome, List<String> signatures, String detail) {
    }

    private Classification compareDelta(Path sqlFilePath) throws IOException {
        String sqlQuery = Files.readString(sqlFilePath);
        Detection detection = runAndDetect(sqlQuery);
        if (detection.cedarCrashed() && slot.uses > 1) {
            // the crash could come from what earlier migrations left in the reused Cedar (e.g. its memory): only a
            // crash on freshly started containers counts
            System.out.println("Cedar crashed on reused containers, confirming on fresh ones: " + sqlFilePath.getFileName());
            Slot reused = slot;
            reused.stop();
            slot = null;
            bind(startSlot());
            detection = runAndDetect(sqlQuery);
            progressNotes.add(detection.cedarCrashed() ? "crash confirmed on fresh containers"
                    : "crash on reused containers not confirmed on fresh ones");
        }
        if (detection.cedarCrashed()) {
            slot.discard = true;
        }
        progressNotes.add("phases: " + detection.phases());
        // the resetters took their baseline when the containers were started, while the databases were clean
        Resetters resetters = captureBaselineForAutoReduction();
        List<BugRegistry.Registration> registrations = registerBugs(sqlFilePath, sqlQuery, detection);
        try {
            return classify(sqlQuery, detection,
                    registrations.stream().map(BugRegistry.Registration::signatureId).toList());
        } finally {
            // after the stability checks in classify, because the reduction resets the databases they look at
            autoReduceNewBugs(registrations, resetters);
        }
    }

    // known limitations are detected the same way as in the issue triage
    private Classification classify(String sql, Detection detection, List<String> signatureIds) {
        MigrationResult postgresResult = detection.postgres();
        MigrationResult cedarResult = detection.cedar();
        if (detection.cedarCrashed()) {
            // no stability checks: there is no Cedar left to check
            return new Classification(OutcomeStore.Outcome.BUG, signatureIds,
                    "Cedar crashed (" + detection.cedarCrash().kind() + ") " + (cedarResult.isSuccessful()
                            ? "after the migration" : "at statement " + (cedarResult.failedStatementIndex() + 1)
                            + " of " + cedarResult.statements().size()));
        }
        if (!postgresResult.isSuccessful() && !cedarResult.isSuccessful()) {
            return new Classification(OutcomeStore.Outcome.BOTH_FAIL, List.of(),
                    "Postgres: " + Progress.firstLine(postgresResult.errorDescription()));
        }
        if (!postgresResult.isSuccessful()) {
            return new Classification(OutcomeStore.Outcome.BUG, signatureIds,
                    "Postgres failed but Cedar succeeded: " + Progress.firstLine(postgresResult.errorDescription()));
        }
        if (!cedarResult.isSuccessful()) {
            String error = Progress.firstLine(cedarResult.errorDescription());
            if (BugSignature.isLicenseLimitation(cedarResult)) {
                return new Classification(OutcomeStore.Outcome.LICENSE_MISSING, List.of(), error);
            }
            if (BugSignature.isNotImplemented(cedarResult)) {
                return new Classification(OutcomeStore.Outcome.KNOWN_LIMITATION, List.of(), error);
            }
            Optional<KnownLimitations.Match> rule = KNOWN_LIMITATIONS.classify(BugSignature.Kind.CEDAR_FAILURE,
                    cedarResult.sqlState(), cedarResult.errorMessage(), sql);
            if (rule.isPresent() && rule.get().verdict() == Triage.Verdict.KNOWN_LIMITATION) {
                return new Classification(OutcomeStore.Outcome.KNOWN_LIMITATION, signatureIds,
                        error + " (" + rule.get().rule() + ")");
            }
            if (triagedAsKnownLimitation(signatureIds)) {
                return new Classification(OutcomeStore.Outcome.KNOWN_LIMITATION, signatureIds, error + " (triage)");
            }
            return new Classification(OutcomeStore.Outcome.BUG, signatureIds, "Cedar: " + error);
        }
        if (!signatureIds.isEmpty()) {
            OutcomeStore.Outcome outcome = triagedAsKnownLimitation(signatureIds)
                    ? OutcomeStore.Outcome.KNOWN_LIMITATION : OutcomeStore.Outcome.BUG;
            // a failure in the rollback or second run has no diff
            String detail = detection.diff().isEmpty()
                    ? detection.signatures().stream().map(BugSignature::describe).collect(Collectors.joining("; "))
                    : Progress.firstLine(detection.diff().describe());
            return new Classification(outcome, signatureIds, detail);
        }
        try {
            assertDatabaseStability(cedarTemplate, "cedar");
            assertDatabaseStability(postgresTemplate, "postgres");
        } catch (AssertionError e) {
            return new Classification(OutcomeStore.Outcome.BUG, List.of(), Progress.firstLine(e.getMessage()));
        }
        return new Classification(OutcomeStore.Outcome.SUCCESS, List.of(), "");
    }

    private static boolean triagedAsKnownLimitation(List<String> signatureIds) {
        return !signatureIds.isEmpty() && signatureIds.stream().allMatch(id -> {
            Triage triage = BUG_REGISTRY.triage(BUG_REGISTRY.directoryOf(id));
            return triage != null && triage.verdict() == Triage.Verdict.KNOWN_LIMITATION;
        });
    }

    private record Resetters(DatabaseResetter postgres, DatabaseResetter cedar) {
    }

    // must be called before the migration runs, the baseline has to be the clean database
    private Resetters captureBaselineForAutoReduction() {
        if (!AUTO_REDUCE) {
            return null;
        }
        return newResetters();
    }

    // a failed reduction is only logged, it must not change the result of the test itself
    private void autoReduceNewBugs(List<BugRegistry.Registration> registrations, Resetters resetters) {
        if (resetters == null) {
            return;
        }
        for (BugRegistry.Registration registration : registrations) {
            if (!registration.isNew()) {
                continue;
            }
            try {
                System.out.println("Auto reduction of new bug " + registration.signatureId() + " started");
                ReductionOutcome outcome = reduceAndStore(BUG_REGISTRY.read(registration.directory()),
                        resetters.postgres(), resetters.cedar());
                System.out.println("Auto reduction of " + registration.signatureId() + ": " + outcome.status());
                progressNotes.add("auto reduction " + registration.signatureId() + ": " + outcome.status()
                        + " (" + describe(outcome.result()) + ")");
                if (AUTO_ISSUE && BugRegistry.STATUS_DONE.equals(outcome.status())) {
                    IssueOutcome issue = triageAndFileIssue(BUG_REGISTRY.read(registration.directory()), resetters);
                    progressNotes.add("issue " + registration.signatureId() + ": " + issue.outcome()
                            + (issue.detail().isEmpty() ? "" : " (" + issue.detail() + ")"));
                }
            } catch (RuntimeException e) {
                System.out.println("Auto reduction of " + registration.signatureId() + " failed: " + e);
                progressNotes.add("auto reduction " + registration.signatureId() + " failed: "
                        + Progress.firstLine(e.toString()));
            }
        }
    }

    private Detection runAndDetect(String sqlQuery) {
        // the clean state of the reset (or of the fresh start) is the state before the migration
        return Detection.run(SqlScriptSplitter.splitIntoStatements(sqlQuery),
                postgresDatabase(), postgresClean, cedarDatabase(), cedarClean);
    }

    // Shrinks every registered bug without reproducer.sql. Options: see README.
    @ParameterizedTest(name = "Reduce {0}", allowZeroInvocations = true)
    @MethodSource("provideBugsToReduce")
    @EnabledIfSystemProperty(named = "bugRegistry.reduce", matches = "true")
    void reduceRegisteredBug(String signatureId) {
        REDUCE_PROGRESS.start(signatureId);
        String status = "ERROR";
        String detail = "";
        try {
            BugRegistry.RegisteredBug bug = BUG_REGISTRY.read(BUG_REGISTRY.directoryOf(signatureId));
            Resetters resetters = newResetters();
            ReductionOutcome outcome = reduceAndStore(bug, resetters.postgres(), resetters.cedar());
            Reducer.Result result = outcome.result();
            status = outcome.status();
            detail = describe(result);
            if (result.status() != Reducer.Status.REDUCED) {
                Assumptions.abort(result.status() + ": " + result.log().get(result.log().size() - 1));
            }
            assertThat(outcome.status())
                    .as("reproducer reproduces on two runs and in fresh containers: " + outcome.meta().get("freshCheck"))
                    .isEqualTo(BugRegistry.STATUS_DONE);
        } catch (RuntimeException | Error e) {
            if ("ERROR".equals(status)) {
                detail = Progress.firstLine(e.toString());
            }
            throw e;
        } finally {
            REDUCE_PROGRESS.finish(signatureId, status, detail);
        }
    }

    // The mechanical steps can't shrink inside an expression, so some reproducers stay long (huge INSERT ... WITH,
    // long GRANT lists). This runs the LLM loop again starting from reproducer.sql and only replaces it if the
    // result is smaller and still passes the fresh-container check.
    @ParameterizedTest(name = "Refine {0}", allowZeroInvocations = true)
    @MethodSource("provideBugsToRefine")
    @EnabledIfSystemProperty(named = "bugRegistry.refine", matches = "true")
    void refineReproducerWithLlm(String signatureId) {
        REFINE_PROGRESS.start(signatureId);
        String outcome = "ERROR";
        String detail = "";
        try {
            BugRegistry.RegisteredBug bug = BUG_REGISTRY.read(BUG_REGISTRY.directoryOf(signatureId));
            List<String> start = reproducerStatements(bug);
            Resetters resetters = newResetters();
            long startNanos = System.nanoTime();
            Reducer.Result result = new Reducer(newOracle(bug, resetters.postgres(), resetters.cedar()),
                    message -> System.out.println(signatureId + ": " + message), newLlmProposer(bug), llmLimits())
                    .reduce(start);
            Map<String, Object> meta = new LinkedHashMap<>(result.toMeta());
            meta.put("hardResets", Map.of("postgres", resetters.postgres().hardResets(),
                    "cedar", resetters.cedar().hardResets()));
            meta.put("restarts", Map.of("postgres", resetters.postgres().restarts(),
                    "cedar", resetters.cedar().restarts()));

            String reproducer = null;
            if (result.status() != Reducer.Status.REDUCED) {
                outcome = result.status().name();
            } else if (!result.verified()) {
                outcome = "NOT_VERIFIED";
            } else if (sqlLength(result.reproducer()) >= sqlLength(start)) {
                outcome = "NOT_SMALLER";
            } else {
                String freshOutcome = checkInFreshContainers(bug, result.reproducer());
                meta.put("freshCheck", freshOutcome == null ? "reproduced" : freshOutcome);
                if (freshOutcome == null) {
                    outcome = "IMPROVED";
                    reproducer = renderReproducer(bug, result.reproducer(), refinedOrigin(bug, result));
                } else {
                    outcome = "FRESH_CHECK_FAILED";
                }
            }
            meta.put("outcome", outcome);
            meta.put("seconds", Duration.ofNanos(System.nanoTime() - startNanos).toSeconds());
            BUG_REGISTRY.storeRefinement(bug.directory(), reproducer, meta);
            detail = describe(result);
            System.out.println(signatureId + ": refinement " + outcome);
            // NOT_SMALLER is fine: the reproducer is already as small as the LLM can make it
            if (!"IMPROVED".equals(outcome) && !"NOT_SMALLER".equals(outcome)) {
                Assumptions.abort(outcome + ", reproducer.sql unchanged: " + detail);
            }
        } catch (RuntimeException | Error e) {
            if ("ERROR".equals(outcome)) {
                detail = Progress.firstLine(e.toString());
            }
            throw e;
        } finally {
            REFINE_PROGRESS.finish(signatureId, outcome, detail);
        }
    }

    // The reproducer is run again on fresh containers first, so the issue shows its own error and bugs that the
    // current Cedar image no longer has are not filed.
    @ParameterizedTest(name = "Issue for {0}", allowZeroInvocations = true)
    @MethodSource("provideBugsForIssues")
    @EnabledIfSystemProperty(named = "bugRegistry.issues", matches = "true")
    void createGithubIssue(String signatureId) {
        ISSUE_PROGRESS.start(signatureId);
        String outcome = "ERROR";
        String detail = "";
        try {
            BugRegistry.RegisteredBug bug = BUG_REGISTRY.read(BUG_REGISTRY.directoryOf(signatureId));
            IssueOutcome result = triageAndFileIssue(bug, newResetters());
            outcome = result.outcome();
            detail = result.detail();
            if (!result.filed()) {
                Assumptions.abort(outcome + ": " + detail);
            }
        } catch (RuntimeException | Error e) {
            if ("ERROR".equals(outcome)) {
                detail = Progress.firstLine(e.toString());
            }
            throw e;
        } finally {
            ISSUE_PROGRESS.finish(signatureId, outcome, detail);
        }
    }

    // outcome: CREATED, EXISTING, LINKED, DUPLICATE, GROUPED, DRY_RUN, KNOWN_LIMITATION, UNSURE or NOT_REPRODUCED
    private record IssueOutcome(String outcome, String detail, boolean filed) {
    }

    private IssueOutcome triageAndFileIssue(BugRegistry.RegisteredBug bug, Resetters resetters) {
        Path directory = bug.directory();
        JsonNode previous = BUG_REGISTRY.meta(directory).path("issue");
        if (isDryRun() && "DRY_RUN".equals(previous.path("status").asText()) && previous.has("groupedWith")) {
            return new IssueOutcome("GROUPED", "dry run, in issue.md of " + previous.path("groupedWith").asText(), true);
        }
        List<String> statements = reproducerStatements(bug);
        DatabaseState postgresBefore = resetters.postgres().reset();
        DatabaseState cedarBefore = resetters.cedar().reset();
        Detection detection = Detection.run(statements, postgresDatabase(), postgresBefore, cedarDatabase(), cedarBefore);
        String cedarVersion = cedarVersion();
        Optional<BugSignature> signature = detection.signatures().stream()
                .filter(candidate -> candidate.canonical().equals(bug.canonical()))
                .findFirst();
        if (signature.isEmpty()) {
            String observed = "postgres " + (detection.postgres().isSuccessful() ? "ok"
                    : BugSignature.normalizeMessage(detection.postgres().errorMessage()))
                    + ", cedar " + (detection.cedar().isSuccessful() ? "ok"
                    : BugSignature.normalizeMessage(detection.cedar().errorMessage()))
                    + ", signatures " + detection.signatures().stream().map(BugSignature::canonical).toList();
            Map<String, Object> issue = new LinkedHashMap<>();
            issue.put("status", "NOT_REPRODUCED");
            issue.put("observed", observed);
            issue.put("cedarVersion", cedarVersion);
            BUG_REGISTRY.storeIssue(directory, issue);
            return new IssueOutcome("NOT_REPRODUCED", observed, false);
        }

        BugEvidence own = evidence(bug, statements, detection, signature.get(), cedarVersion);
        // every other registered bug this reproducer produces, and whose reproducer produces this bug too: very likely
        // the same cause, so one issue. One direction alone is no evidence, a reproducer often still produces bugs
        // with other causes (e.g. a NUMERIC column in the reproducer of a RETURNS TABLE bug).
        List<BugEvidence> related = new ArrayList<>();
        // the related bugs whose existing issue this bug may be linked to: not by a generic signature like
        // pg_constraint / MISSING_ROWS, which bugs with different causes share
        List<BugEvidence> linkable = new ArrayList<>();
        for (BugSignature other : detection.signatures()) {
            Path otherDirectory = BUG_REGISTRY.directoryOf(other);
            if (other.equals(signature.get()) || !Files.isRegularFile(otherDirectory.resolve(BugRegistry.META_FILE))) {
                continue;
            }
            Triage otherTriage = BUG_REGISTRY.triage(otherDirectory);
            BugRegistry.RegisteredBug otherBug = BUG_REGISTRY.read(otherDirectory);
            if ((otherTriage == null || otherTriage.verdict() != Triage.Verdict.KNOWN_LIMITATION)
                    && reproducesToo(otherBug, bug.canonical(), resetters)) {
                BugEvidence otherEvidence = evidence(otherBug, statements, detection, other, cedarVersion);
                related.add(otherEvidence);
                if (!other.isGeneric()) {
                    linkable.add(otherEvidence);
                }
            }
        }
        BugEvidence evidence = related.isEmpty() ? own : own.withDiff(Stream.concat(Stream.of(own), related.stream())
                .map(each -> "[" + each.canonical() + "]\n" + describeDifference(each))
                .collect(Collectors.joining("\n\n")));

        Triage triage = BUG_REGISTRY.triage(directory);
        if (triage == null || triage.isLlmFailure()
                || (!triage.isManual() && Boolean.getBoolean("bugRegistry.retriage"))) {
            triage = newTriage().triage(evidence);
            BUG_REGISTRY.storeTriage(directory, triage);
        }
        boolean file = triage.verdict() == Triage.Verdict.BUG
                || (triage.verdict() == Triage.Verdict.UNSURE && Boolean.getBoolean("bugRegistry.issueUnsure"));
        if (!file) {
            BUG_REGISTRY.storeIssue(directory, Map.of("status", "NOT_FILED", "verdict", triage.verdict().name()));
            return new IssueOutcome(triage.verdict().name(), triage.source() + ": " + triage.reason(), false);
        }

        IssueReport report = IssueReport.of(evidence, related, triage);
        // serialized: two bugs of one group (or two duplicates) running in parallel must not both create an issue
        ISSUE_LOCK.lock();
        try {
            return fileIssue(bug, evidence, related, linkable, triage, report);
        } finally {
            ISSUE_LOCK.unlock();
        }
    }

    private boolean reproducesToo(BugRegistry.RegisteredBug other, String canonical, Resetters resetters) {
        if (!Files.exists(other.directory().resolve(BugRegistry.REPRODUCER_FILE))) {
            return false;
        }
        DatabaseState postgresBefore = resetters.postgres().reset();
        DatabaseState cedarBefore = resetters.cedar().reset();
        Detection detection = Detection.run(reproducerStatements(other), postgresDatabase(), postgresBefore,
                cedarDatabase(), cedarBefore);
        return detection.signatures().stream().anyMatch(signature -> signature.canonical().equals(canonical));
    }

    // Existing issues are never commented on, a bug that belongs to one is only linked in meta.json.
    private IssueOutcome fileIssue(BugRegistry.RegisteredBug bug, BugEvidence evidence, List<BugEvidence> related,
                                   List<BugEvidence> linkable, Triage triage, IssueReport report) {
        Path directory = bug.directory();
        JsonNode ownIssue = BUG_REGISTRY.meta(directory).path("issue");
        if (ownIssue.has("number")) {
            // another bug of the group was filed while this one was triaged
            return new IssueOutcome("EXISTING", ownIssue.path("url").asText(), true);
        }
        if (isDryRun()) {
            if (ownIssue.path("status").asText().equals("DRY_RUN") && ownIssue.has("groupedWith")) {
                return new IssueOutcome("GROUPED", "dry run, in issue.md of " + ownIssue.path("groupedWith").asText(), true);
            }
            try {
                Files.writeString(directory.resolve("issue.md"), "# " + report.title() + "\n\n" + report.body());
            } catch (IOException e) {
                throw new UncheckedIOException(e);
            }
            BUG_REGISTRY.storeIssue(directory, Map.of("status", "DRY_RUN", "title", report.title()));
            for (BugEvidence other : related) {
                BUG_REGISTRY.storeIssue(BUG_REGISTRY.directoryOf(other.signatureId()),
                        Map.of("status", "DRY_RUN", "groupedWith", bug.signatureId()));
            }
            return new IssueOutcome("DRY_RUN", report.title() + " -> " + directory.resolve("issue.md")
                    + (related.isEmpty() ? "" : ", groups " + related.size() + " more"), true);
        }

        GithubIssues github = new GithubIssues(LlmClients.setting("github.repo", ""), System.getenv("GITHUB_TOKEN"));
        List<GithubIssues.TrackedIssue> tracked = github.trackedIssues();

        // 1. this bug already has an issue (found by its marker), or a bug of its group has one
        Optional<GithubIssues.Issue> own = github.findBySignature(bug.signatureId(), tracked);
        if (own.isPresent()) {
            // only this bug: the others of the group carry their own marker if they are on this issue
            storeIssueFor(github, own.get(), "EXISTING", report.title(), bug.signatureId(), List.of(), null);
            return new IssueOutcome("EXISTING", own.get().url(), true);
        }
        for (BugEvidence other : linkable) {
            Optional<GithubIssues.Issue> groupIssue = issueOf(other.signatureId(), github, tracked);
            if (groupIssue.isPresent()) {
                storeIssueFor(github, groupIssue.get(), "LINKED", report.title(), bug.signatureId(), related, null);
                return new IssueOutcome("LINKED", groupIssue.get().url() + " (group of " + other.signatureId() + ")", true);
            }
        }

        // 2. same cause as an open issue, according to the LLM
        DuplicateCheck.Verdict duplicate = newDuplicateCheck()
                .map(check -> check.check(report, tracked))
                .orElse(new DuplicateCheck.Verdict(null, "duplicate check off"));
        if (duplicate.isDuplicate()) {
            GithubIssues.TrackedIssue target = tracked.stream()
                    .filter(issue -> issue.number() == duplicate.duplicateOf()).findFirst().orElseThrow();
            storeIssueFor(github, target.issue(), "DUPLICATE", report.title(), bug.signatureId(), related,
                    duplicate.reason());
            return new IssueOutcome("DUPLICATE", target.url() + ": " + duplicate.reason(), true);
        }

        // 3. new issue for the whole group
        try {
            Files.writeString(directory.resolve("issue.md"), "# " + report.title() + "\n\n" + report.body());
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
        List<String> labels = IssueReport.labels(
                Arrays.stream(LlmClients.setting("github.labels", "").split(",")).map(String::strip).toList(),
                bug.kind());
        GithubIssues.Issue issue = github.create(report.title(), report.body(), labels);
        storeIssueFor(github, issue, "CREATED", report.title(), bug.signatureId(), related, null);
        System.out.println(bug.signatureId() + ": issue CREATED " + issue.url()
                + (related.isEmpty() ? "" : " for " + (related.size() + 1) + " signatures"));
        return new IssueOutcome("CREATED", issue.url() + (related.isEmpty() ? "" : ", groups " + related.size() + " more"), true);
    }

    private static boolean isDryRun() {
        String token = System.getenv("GITHUB_TOKEN");
        return token == null || token.isBlank() || Boolean.getBoolean("github.dryRun");
    }

    private static Optional<GithubIssues.Issue> issueOf(String signatureId, GithubIssues github,
                                                        List<GithubIssues.TrackedIssue> tracked) {
        JsonNode issue = BUG_REGISTRY.meta(BUG_REGISTRY.directoryOf(signatureId)).path("issue");
        if (issue.has("number")) {
            return Optional.of(new GithubIssues.Issue(issue.path("number").asInt(), issue.path("url").asText()));
        }
        return github.findBySignature(signatureId, tracked);
    }

    private static void storeIssueFor(GithubIssues github, GithubIssues.Issue issue, String status, String title,
                                      String signatureId, List<BugEvidence> related, String reason) {
        Map<String, Object> meta = new LinkedHashMap<>();
        meta.put("status", status);
        meta.put("repository", github.repository());
        meta.put("number", issue.number());
        meta.put("url", issue.url());
        meta.put("title", title);
        if (reason != null) {
            meta.put("reason", reason);
        }
        BUG_REGISTRY.storeIssue(BUG_REGISTRY.directoryOf(signatureId), meta);
        for (BugEvidence other : related) {
            Path otherDirectory = BUG_REGISTRY.directoryOf(other.signatureId());
            if (BUG_REGISTRY.meta(otherDirectory).path("issue").has("number")) {
                continue;
            }
            Map<String, Object> grouped = new LinkedHashMap<>(meta);
            grouped.put("status", "GROUPED");
            grouped.put("groupedWith", signatureId);
            BUG_REGISTRY.storeIssue(otherDirectory, grouped);
        }
    }

    private static Optional<DuplicateCheck> newDuplicateCheck() {
        if ("false".equalsIgnoreCase(System.getProperty("bugRegistry.duplicateCheck"))) {
            return Optional.empty();
        }
        try {
            LlmClient client = LlmClients.fromConfiguration();
            return Optional.of(new DuplicateCheck(client, client.defaultModel()));
        } catch (RuntimeException e) {
            System.out.println("LLM duplicate check unavailable: " + e.getMessage());
            return Optional.empty();
        }
    }

    private static BugEvidence evidence(BugRegistry.RegisteredBug bug, List<String> statements, Detection detection,
                                        BugSignature signature, String cedarVersion) {
        // the run of the phase the bug belongs to, e.g. the one inside BEGIN ... ROLLBACK
        BugSignature.Phase phase = BugSignature.Phase.of(bug.canonical());
        MigrationResult failed = switch (bug.kind()) {
            case CEDAR_FAILURE, CEDAR_CRASH -> detection.cedar(phase);
            case POSTGRES_ONLY_FAILURE -> detection.postgres(phase);
            case STATE_MISMATCH -> null;
        };
        int migrations = BUG_REGISTRY.meta(bug.directory()).path("hitCount").asInt(1);
        if (bug.kind() == BugSignature.Kind.CEDAR_CRASH) {
            return new BugEvidence(bug.signatureId(), bug.kind(), bug.canonical(), statements, failed.sqlState(),
                    describeCrash(detection), failed.failedStatement(), null, cedarVersion, migrations);
        }
        return new BugEvidence(bug.signatureId(), bug.kind(), bug.canonical(), statements,
                failed == null ? null : failed.sqlState(),
                failed == null ? null : failed.errorMessage(),
                failed == null ? null : failed.failedStatement(),
                failed == null ? signature.evidence(detection.diff()) : null,
                cedarVersion, migrations);
    }

    private static String describeCrash(Detection detection) {
        MigrationResult cedarResult = detection.cedar();
        BugSignature.Phase phase = detection.signatures().isEmpty() ? BugSignature.Phase.MIGRATION
                : detection.signatures().get(0).phase();
        String where = phase == BugSignature.Phase.RESTART ? "(every statement had succeeded before)"
                : cedarResult.isSuccessful() ? "after every statement succeeded (during the catalog snapshot)"
                : "at " + cedarResult.errorDescription();
        String run = switch (phase) {
            case MIGRATION -> "";
            case ROLLBACK -> " in the run inside BEGIN ... ROLLBACK";
            case SECOND_RUN -> " in the second run";
            case RESTART -> " when it was restarted after the migration";
        };
        return "CedarDB crashed (" + detection.cedarCrash().kind() + ")" + run + " " + where + "\n"
                + detection.cedarCrash().detail();
    }

    private String cedarVersion() {
        try {
            return cedarTemplate.getJdbcTemplate().queryForObject("SELECT version()", String.class);
        } catch (RuntimeException e) {
            return null;
        }
    }

    private static String describeDifference(BugEvidence evidence) {
        if (evidence.diff() != null) {
            return evidence.diff().strip();
        }
        String error = "[" + evidence.sqlState() + "] " + evidence.errorFirstLine();
        return evidence.failedStatement() == null ? error : error + "\nin: " + evidence.failedStatement().strip();
    }

    private static BugTriage newTriage() {
        if ("false".equalsIgnoreCase(System.getProperty("bugRegistry.triageLlm"))) {
            return new BugTriage(KNOWN_LIMITATIONS, null, null);
        }
        try {
            LlmClient client = LlmClients.fromConfiguration();
            return new BugTriage(KNOWN_LIMITATIONS, client, client.defaultModel());
        } catch (RuntimeException e) {
            System.out.println("LLM triage unavailable, using rules only: " + e.getMessage());
            return new BugTriage(KNOWN_LIMITATIONS, null, null);
        }
    }

    // bugs already triaged as KNOWN_LIMITATION are skipped here, so no containers are started for them
    static Stream<String> provideBugsForIssues() {
        String only = System.getProperty("bugRegistry.only", "");
        boolean retriage = Boolean.getBoolean("bugRegistry.retriage");
        return ISSUE_PROGRESS.track(BUG_REGISTRY.list().stream()
                .filter(bug -> bug.signatureId().contains(only))
                .filter(bug -> BugRegistry.STATUS_DONE.equals(bug.status()))
                .filter(bug -> Files.exists(bug.directory().resolve(BugRegistry.REPRODUCER_FILE)))
                .filter(bug -> !BUG_REGISTRY.meta(bug.directory()).path("issue").has("number"))
                .filter(bug -> {
                    Triage triage = BUG_REGISTRY.triage(bug.directory());
                    return triage == null || triage.verdict() != Triage.Verdict.KNOWN_LIMITATION
                            || (retriage && !triage.isManual());
                })
                .map(BugRegistry.RegisteredBug::signatureId));
    }

    private static String describe(Reducer.Result result) {
        if (result.reproducer() == null) {
            return result.log().isEmpty() ? "" : Progress.firstLine(result.log().get(result.log().size() - 1));
        }
        String text = result.original().size() + " -> " + result.reproducer().size() + " statements, "
                + sqlLength(result.original()) + " -> " + sqlLength(result.reproducer()) + " characters, "
                + result.oracleRuns() + " oracle runs";
        if (result.llm() != null) {
            text += ", " + result.llm().calls() + " LLM calls (" + result.llm().accepted() + " accepted, "
                    + result.llm().stopReason() + ")";
        }
        return text;
    }

    // same measure as Reducer.Result#toMeta()
    private static int sqlLength(List<String> statements) {
        return String.join(";\n", statements).length();
    }

    private static List<String> reproducerStatements(BugRegistry.RegisteredBug bug) {
        try {
            String sql = Files.readString(bug.directory().resolve(BugRegistry.REPRODUCER_FILE));
            String withoutHeader = sql.lines()
                    .dropWhile(line -> line.startsWith("--") || line.isBlank())
                    .collect(Collectors.joining("\n"));
            return SqlScriptSplitter.splitIntoStatements(withoutHeader);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    private static String refinedOrigin(BugRegistry.RegisteredBug bug, Reducer.Result result) {
        String text = SqlScriptSplitter.splitIntoStatements(bug.originalSql()).size() + " -> "
                + result.original().size() + " statements mechanically, then refined with LLM to "
                + result.reproducer().size() + " statements, " + result.oracleRuns() + " oracle runs";
        if (result.llm() != null) {
            text += ", " + result.llm().calls() + " LLM calls (" + result.llm().accepted() + " accepted)";
        }
        return text;
    }

    private record ReductionOutcome(Reducer.Result result, String status, Map<String, Object> meta) {
    }

    // the resetters must have taken their baseline on a clean database
    private ReductionOutcome reduceAndStore(BugRegistry.RegisteredBug bug, DatabaseResetter postgresResetter,
                                            DatabaseResetter cedarResetter) {
        String signatureId = bug.signatureId();
        ReproducerOracle oracle = newOracle(bug, postgresResetter, cedarResetter);
        Reducer.CandidateProposer proposer = Boolean.getBoolean("bugRegistry.llm") ? newLlmProposer(bug) : null;

        long start = System.nanoTime();
        Reducer.Result result = new Reducer(oracle, message -> System.out.println(signatureId + ": " + message),
                proposer, llmLimits()).reduce(SqlScriptSplitter.splitIntoStatements(bug.originalSql()));
        Map<String, Object> meta = new LinkedHashMap<>(result.toMeta());
        meta.put("hardResets", Map.of("postgres", postgresResetter.hardResets(), "cedar", cedarResetter.hardResets()));
        meta.put("restarts", Map.of("postgres", postgresResetter.restarts(), "cedar", cedarResetter.restarts()));

        String status;
        if (result.status() != Reducer.Status.REDUCED) {
            status = result.status().name();
        } else if (!result.verified()) {
            status = "NOT_VERIFIED";
        } else {
            String freshOutcome = checkInFreshContainers(bug, result.reproducer());
            meta.put("freshCheck", freshOutcome == null ? "reproduced" : freshOutcome);
            status = freshOutcome == null ? BugRegistry.STATUS_DONE : "FRESH_CHECK_FAILED";
        }
        meta.put("seconds", Duration.ofNanos(System.nanoTime() - start).toSeconds());
        System.out.println(signatureId + ": " + status);

        String reproducer = result.reproducer() == null ? null : renderReproducer(bug, result.reproducer(), reducedOrigin(result));
        BUG_REGISTRY.storeReduction(bug.directory(), status, reproducer, meta);
        return new ReductionOutcome(result, status, meta);
    }

    private ReproducerOracle newOracle(BugRegistry.RegisteredBug bug, DatabaseResetter postgresResetter,
                                       DatabaseResetter cedarResetter) {
        return new ReproducerOracle(bug.kind(), bug.canonical(),
                reductionDatabase(postgresTemplate, slot.postgresConnections.migrations(), this::checkPostgresAlive,
                        null),
                postgresResetter,
                reductionDatabase(cedarTemplate, slot.cedarConnections.migrations(), this::checkCedarAlive,
                        () -> restartCedarServer(slot.cedar, slot.cedarConnections)),
                cedarResetter);
    }

    private static Reducer.CandidateProposer newLlmProposer(BugRegistry.RegisteredBug bug) {
        LlmClient client = LlmClients.fromConfiguration();
        return new LlmCandidateProposer(client, client.defaultModel(), bug.kind(), bug.canonical(), bug.details());
    }

    private static Reducer.LlmLimits llmLimits() {
        return new Reducer.LlmLimits(
                Integer.getInteger("bugRegistry.llmCalls", Reducer.LlmLimits.DEFAULT.maxCalls()),
                DurationStyle.detectAndParse(System.getProperty("bugRegistry.timeLimit",
                        DurationStyle.SIMPLE.print(Reducer.LlmLimits.DEFAULT.timeLimit()))));
    }

    // migrations must not be the pool of template, otherwise SET ROLE etc. of a candidate leaks into the snapshots
    private static Detection.Database reductionDatabase(NamedParameterJdbcTemplate template, DataSource migrations,
                                                        Detection.Liveness liveness, Detection.Restart restart) {
        return new Detection.Database(template,
                new MigrationExecutor(migrations, TRANSACTION_MODE, REDUCTION_STATEMENT_TIMEOUT),
                liveness,
                new MigrationExecutor(migrations, MigrationExecutor.TransactionMode.ROLLBACK, REDUCTION_STATEMENT_TIMEOUT),
                restart);
    }

    // Final check in new containers, so the reproducer can't depend on leftovers of the reset.
    // Returns null if it reproduces.
    private String checkInFreshContainers(BugRegistry.RegisteredBug bug, List<String> reproducer) {
        try (PostgreSQLContainer<?> freshPostgres = newPostgresContainer();
             GenericContainer<?> freshCedar = newCedarContainer()) {
            Startables.deepStart(freshPostgres, freshCedar).join();
            try (DatabaseConnections postgresConnections = postgresConnections(freshPostgres);
                 DatabaseConnections cedarConnections = cedarConnections(freshCedar)) {
                // on a fresh database the reset only takes the baseline and verifies it, it drops nothing
                ReproducerOracle freshOracle = new ReproducerOracle(bug.kind(), bug.canonical(),
                        reductionDatabase(postgresConnections.template(), postgresConnections.migrations(),
                                () -> checkAlive(freshPostgres, freshPostgres.getJdbcUrl(),
                                        freshPostgres.getUsername(), freshPostgres.getPassword()), null),
                        new DatabaseResetter(postgresConnections.template()),
                        reductionDatabase(cedarConnections.template(), cedarConnections.migrations(),
                                () -> checkAlive(freshCedar, cedarBaseUrl(freshCedar), "postgres", DB_PASSWORD),
                                () -> restartCedarServer(freshCedar, cedarConnections)),
                        new DatabaseResetter(cedarConnections.template()));
                Reducer.Verdict verdict = freshOracle.test(reproducer);
                return Reducer.accepts(reproducer, verdict) ? null
                        : "not reproduced in fresh containers: " + verdict.outcome();
            }
        }
    }

    private static String reducedOrigin(Reducer.Result result) {
        String text = result.original().size() + " -> " + result.reproducer().size() + " statements, "
                + result.oracleRuns() + " oracle runs";
        if (result.llm() != null) {
            text += ", " + result.llm().calls() + " LLM calls (" + result.llm().accepted() + " accepted)";
        }
        return text;
    }

    private static String renderReproducer(BugRegistry.RegisteredBug bug, List<String> reproducer, String origin) {
        StringBuilder sql = new StringBuilder()
                .append("-- Reproducer for ").append(bug.signatureId()).append('\n')
                .append("-- Signature: ").append(bug.canonical()).append('\n')
                .append("-- Reduced from ").append(bug.firstMigration()).append(": ").append(origin);
        sql.append('\n')
                .append(bug.kind() == BugSignature.Kind.POSTGRES_ONLY_FAILURE
                        ? "-- Postgres fails at the last statement, Cedar runs everything\n"
                        : "-- Postgres runs every statement cleanly\n");
        switch (BugSignature.Phase.of(bug.canonical())) {
            case MIGRATION -> {
            }
            case ROLLBACK -> sql.append("-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before\n");
            case SECOND_RUN -> sql.append("-- Run twice in a row: the difference shows up in the second run\n");
            case RESTART -> sql.append("-- Run, then restart CedarDB (docker stop + docker start): the state must stay the same\n");
        }
        sql.append('\n');
        for (String statement : reproducer) {
            sql.append(statement).append(";\n\n");
        }
        return sql.toString().stripTrailing() + "\n";
    }

    static Stream<String> provideBugsToReduce() {
        String only = System.getProperty("bugRegistry.only", "");
        boolean reduceAll = Boolean.getBoolean("bugRegistry.reduceAll");
        return REDUCE_PROGRESS.track(BUG_REGISTRY.list().stream()
                .filter(bug -> bug.signatureId().contains(only))
                .filter(bug -> !BugSignature.isNotImplementedMessage(bug.canonical()))
                .filter(bug -> reduceAll || !Files.exists(bug.directory().resolve(BugRegistry.REPRODUCER_FILE)))
                .map(BugRegistry.RegisteredBug::signatureId));
    }

    static Stream<String> provideBugsToRefine() {
        String only = System.getProperty("bugRegistry.only", "");
        int minLength = Integer.getInteger("bugRegistry.refineMinLength", 300);
        boolean again = Boolean.getBoolean("bugRegistry.refineAgain");
        return REFINE_PROGRESS.track(BUG_REGISTRY.list().stream()
                .filter(bug -> bug.signatureId().contains(only))
                .filter(bug -> Files.exists(bug.directory().resolve(BugRegistry.REPRODUCER_FILE)))
                .filter(bug -> again || !BUG_REGISTRY.hasRefinement(bug.directory()))
                .filter(bug -> sqlLength(reproducerStatements(bug)) >= minLength)
                .map(BugRegistry.RegisteredBug::signatureId));
    }

    private static List<BugRegistry.Registration> registerBugs(Path sqlFilePath, String sqlQuery, Detection detection) {
        List<BugRegistry.Registration> registrations = new ArrayList<>();
        for (BugSignature signature : detection.signatures()) {
            BugSignature.Phase phase = signature.phase();
            String details = switch (signature.kind()) {
                case CEDAR_FAILURE -> detection.cedar(phase).errorDescription();
                case POSTGRES_ONLY_FAILURE -> detection.postgres(phase).errorDescription();
                case STATE_MISMATCH -> signature.evidence(detection.diff());
                case CEDAR_CRASH -> describeCrash(detection);
            };
            BugRegistry.Registration registration =
                    BUG_REGISTRY.register(signature, sqlFilePath.getFileName().toString(), sqlQuery, details);
            System.out.println((registration.isNew() ? "NEW bug " : "Known bug (" + registration.hitCount() + " migrations) ")
                    + registration.signatureId() + " <- " + sqlFilePath.getFileName() + ": " + signature.describe());
            registrations.add(registration);
        }
        return registrations;
    }

    private static void assertNoDiff(StateDiff diff) {
        if (!diff.isEmpty()) {
            Assertions.fail(diff.describe());
        }
    }

    @Test
    void testSequentialMigrationsWithoutRestart() throws Exception {
        System.out.println("Starting sequential migrations test...");
        List<Path> sqlFiles = provideSqlFiles().toList();
        DatabaseState pgInitial = new DatabaseState(postgresTemplate);
        DatabaseState cedarInitial = new DatabaseState(cedarTemplate);

        for (Path sqlFilePath : sqlFiles) {
            System.out.println("Executing sequential migration: " + sqlFilePath.getFileName());
            String sqlQuery = Files.readString(sqlFilePath);
            MigrationResult postgresResult = postgresExecutor.execute(sqlQuery);
            MigrationResult cedarResult = cedarExecutor.execute(sqlQuery);
            boolean pgFailed = !postgresResult.isSuccessful();
            boolean cedarFailed = !cedarResult.isSuccessful();
            if (cedarFailed && !pgFailed && BugSignature.isNotImplemented(cedarResult)) {
                System.out.println("  -> Cedar does not implement a feature of " + sqlFilePath.getFileName()
                        + " yet, not a mismatch: " + cedarResult.errorMessage());
                continue;
            }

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
        assertNoDiff(cedarTotalDelta.diff(pgTotalDelta));
    }

    static Stream<Path> provideSqlFiles() throws IOException {
        var selected = OUTCOMES.selection(System.getProperty("migrations.select", "untested"));
        return sqlFilesIn(MIGRATIONS_DIR)
                .filter(path -> selected.test(path.getFileName().toString()))
                .sorted();
    }

    static Stream<Path> provideDeltaFiles() throws IOException {
        return DELTA_PROGRESS.track(provideSqlFiles());
    }

    private static Stream<Path> sqlFilesIn(Path sqlDirectory) throws IOException {
        return Files.walk(sqlDirectory)
                .filter(Files::isRegularFile)
                .filter(path -> path.toString().endsWith(".sql"));
    }

    // additional validation after each query
    private static final String INVALID_INDEXES_SQL = """
            SELECT c.relname AS index_name
            FROM pg_index i
            JOIN pg_class c ON i.indexrelid = c.oid
            WHERE i.indisvalid = false
            """;
    private static final String PUBLIC_VIEWS_SQL = """
            SELECT table_name
            FROM information_schema.views
            WHERE table_schema = 'public'
            """;
    private static final String HANGING_TRANSACTIONS_SQL = """
            SELECT query
            FROM pg_stat_activity
            WHERE state = 'idle in transaction'
              AND pid <> pg_backend_pid()
            """;

    private void assertDatabaseStability(NamedParameterJdbcTemplate template, String dbName) {
        try {
            String invalidIndexSql = INVALID_INDEXES_SQL;
            List<String> invalidIndexes = template.queryForList(invalidIndexSql, Map.of(), String.class);
            assertThat(invalidIndexes)
                    .as(dbName + ": Invalid indexes found (e.g., due to an aborted CREATE INDEX CONCURRENTLY)")
                    .isEmpty();
        } catch (Exception e) {
            System.out.println(dbName + " (Warning): System table 'pg_index' is not supported or encountered an error. " + e.getMessage());
        }

        try {
            String viewsSql = PUBLIC_VIEWS_SQL;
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
            String txSql = HANGING_TRANSACTIONS_SQL;
            List<String> hangingTx = template.queryForList(txSql, Map.of(), String.class);
            assertThat(hangingTx)
                    .as(dbName + ": Hanging queries ('idle in transaction') found. A transaction was not closed properly!")
                    .isEmpty();
        } catch (Exception e) {
            System.out.println(dbName + " (Warning): System view 'pg_stat_activity' is not supported. " + e.getMessage());
        }
    }
}
