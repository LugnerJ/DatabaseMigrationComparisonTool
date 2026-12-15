package IDP_Jonas;

import IDP_Jonas.bugs.BugEvidence;
import IDP_Jonas.bugs.BugRegistry;
import IDP_Jonas.bugs.BugSignature;
import IDP_Jonas.bugs.BugTriage;
import IDP_Jonas.bugs.Detection;
import IDP_Jonas.bugs.KnownLimitations;
import IDP_Jonas.bugs.Triage;
import IDP_Jonas.execution.MigrationExecutor;
import IDP_Jonas.execution.MigrationResult;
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
import com.github.dockerjava.api.exception.NotModifiedException;
import com.github.dockerjava.api.model.ExposedPort;
import com.github.dockerjava.api.model.Ports;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.Assumptions;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledIfSystemProperty;
import org.junit.jupiter.api.parallel.Execution;
import org.junit.jupiter.api.parallel.ExecutionMode;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.boot.convert.DurationStyle;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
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
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.Duration;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.BlockingDeque;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.locks.ReentrantLock;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static org.assertj.core.api.Assertions.assertThat;

@Slf4j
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
            Flags.onUnlessFalse("bugRegistry.autoReduce");
    private static final boolean AUTO_ISSUE = Boolean.getBoolean("bugRegistry.autoIssue");
    private static final BugRegistry BUG_REGISTRY =
            new BugRegistry(Paths.get(System.getProperty("bugRegistry.dir", "bug_registry")));
    private static final Path MIGRATIONS_DIR =
            Paths.get(System.getProperty("migrations.dir", "src/test/resources/migrations"));
    private static final OutcomeStore OUTCOMES =
            new OutcomeStore(Paths.get(System.getProperty("migrations.outcomes", "results/outcomes.json")));
    private static final KnownLimitations KNOWN_LIMITATIONS = KnownLimitations.load();
    private static final String ONLY_BUGS = System.getProperty("bugRegistry.only", "");

    private static final Progress DELTA_PROGRESS = new Progress("delta");
    private static final Progress REDUCE_PROGRESS = new Progress("reduce");
    private static final Progress REFINE_PROGRESS = new Progress("refine");
    private static final Progress ISSUE_PROGRESS = new Progress("issue");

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

    private Slot slot;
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
        return cedarAlive(container);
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

    private static Detection.Crash cedarAlive(GenericContainer<?> container) {
        return checkAlive(container, cedarBaseUrl(container), "postgres", DB_PASSWORD);
    }

    private static Detection.Crash postgresAlive(PostgreSQLContainer<?> container) {
        return checkAlive(container, container.getJdbcUrl(), container.getUsername(), container.getPassword());
    }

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
        if (postgresAlive(reused.postgres) != null || cedarAlive(reused.cedar) != null) {
            return false;
        }
        try {
            CompletableFuture<Void> cedarReset = CompletableFuture.runAsync(reused.cedarResetter::reset);
            reused.postgresResetter.reset();
            cedarReset.join();
            return true;
        } catch (RuntimeException e) {
            log.warn("Reset of reused containers failed, starting new ones: {}", Progress.firstLine(e.toString()));
            return false;
        }
    }

    private void bind(Slot taken) {
        slot = taken;
        slot.uses++;
        slot.postgresResetter.resetCounters();
        slot.cedarResetter.resetCounters();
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

    private Detection.Database postgresDatabase(Duration statementTimeout) {
        return database(slot.postgresConnections, statementTimeout, () -> postgresAlive(slot.postgres), null);
    }

    private Detection.Database cedarDatabase(Duration statementTimeout) {
        return database(slot.cedarConnections, statementTimeout, () -> cedarAlive(slot.cedar),
                () -> restartCedarServer(slot.cedar, slot.cedarConnections));
    }

    // the executors run on the migrations pool, not on the pool of the template, otherwise SET ROLE etc. of a
    // migration leaks into the snapshots
    private static Detection.Database database(DatabaseConnections connections, Duration statementTimeout,
                                               Detection.Liveness liveness, Detection.Restart restart) {
        DataSource migrations = connections.migrations();
        return new Detection.Database(connections.template(),
                new MigrationExecutor(migrations, TRANSACTION_MODE, statementTimeout), liveness,
                new MigrationExecutor(migrations, MigrationExecutor.TransactionMode.ROLLBACK, statementTimeout),
                restart);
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
        assertSameDelta("test.sql", slot.postgresConnections, slot.cedarConnections);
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
        try (PostgreSQLContainer<?> freshPostgres = newPostgresContainer();
             GenericContainer<?> freshCedar = newCedarContainer()) {
            Startables.deepStart(freshPostgres, freshCedar).join();
            try (DatabaseConnections postgresConnections = postgresConnections(freshPostgres);
                 DatabaseConnections cedarConnections = cedarConnections(freshCedar)) {
                assertSameDelta(testfile, postgresConnections, cedarConnections);
            }
        }
    }

    private static void assertSameDelta(String testfile, DatabaseConnections postgres, DatabaseConnections cedar)
            throws IOException {
        log.info("Starting test for: {}", testfile);
        String sqlQuery = Files.readString(MIGRATIONS_DIR.resolve(testfile));
        DatabaseState pgBefore = new DatabaseState(postgres.template());
        DatabaseState cedarBefore = new DatabaseState(cedar.template());
        database(postgres, STATEMENT_TIMEOUT, null, null).executor().execute(sqlQuery).throwIfFailed();
        database(cedar, STATEMENT_TIMEOUT, null, null).executor().execute(sqlQuery).throwIfFailed();
        DatabaseState pgDelta = new DatabaseState(postgres.template()).calculateDelta(pgBefore);
        DatabaseState cedarDelta = new DatabaseState(cedar.template()).calculateDelta(cedarBefore);
        assertNoDiff(cedarDelta.diff(pgDelta));
    }

    @ParameterizedTest(name = "Compare state DELTA for {0}", allowZeroInvocations = true)
    @MethodSource("provideDeltaFiles")
    void testSqlStatementDeltaAgainstBothDatabases(Path sqlFilePath) throws Exception {
        String testCase = sqlFilePath.getFileName().toString();
        DELTA_PROGRESS.start(testCase);
        String outcome = OutcomeStore.Outcome.ERROR.name();
        String detail = "";
        Classification classification = null;
        try {
            log.info("Current test file: {}", sqlFilePath);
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
            log.info("Cedar crashed on reused containers, confirming on fresh ones: {}", sqlFilePath.getFileName());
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
        List<BugRegistry.Registration> registrations = registerBugs(sqlFilePath, sqlQuery, detection);
        try {
            return classify(sqlQuery, detection,
                    registrations.stream().map(BugRegistry.Registration::signatureId).toList());
        } finally {
            // after the stability checks in classify, because the reduction resets the databases they look at
            if (AUTO_REDUCE) {
                autoReduceNewBugs(registrations);
            }
        }
    }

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
            assertDatabaseStability(slot.cedarConnections.template(), "cedar");
            assertDatabaseStability(slot.postgresConnections.template(), "postgres");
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

    // a failed reduction is only logged, it must not change the result of the test itself
    private void autoReduceNewBugs(List<BugRegistry.Registration> registrations) {
        for (BugRegistry.Registration registration : registrations) {
            if (!registration.isNew()) {
                continue;
            }
            try {
                log.info("Auto reduction of new bug {} started", registration.signatureId());
                ReductionOutcome outcome = reduceAndStore(BUG_REGISTRY.read(registration.directory()));
                log.info("Auto reduction of {}: {}", registration.signatureId(), outcome.status());
                progressNotes.add("auto reduction " + registration.signatureId() + ": " + outcome.status()
                        + " (" + describe(outcome.result()) + ")");
                if (AUTO_ISSUE && BugRegistry.STATUS_DONE.equals(outcome.status())) {
                    IssueOutcome issue = triageAndFileIssue(BUG_REGISTRY.read(registration.directory()));
                    progressNotes.add("issue " + registration.signatureId() + ": " + issue.outcome()
                            + (issue.detail().isEmpty() ? "" : " (" + issue.detail() + ")"));
                }
            } catch (RuntimeException e) {
                log.warn("Auto reduction of {} failed", registration.signatureId(), e);
                progressNotes.add("auto reduction " + registration.signatureId() + " failed: "
                        + Progress.firstLine(e.toString()));
            }
        }
    }

    private Detection runAndDetect(String sqlQuery) {
        return Detection.run(SqlScriptSplitter.splitIntoStatements(sqlQuery),
                postgresDatabase(STATEMENT_TIMEOUT), postgresClean, cedarDatabase(STATEMENT_TIMEOUT), cedarClean);
    }

    @ParameterizedTest(name = "Reduce {0}", allowZeroInvocations = true)
    @MethodSource("provideBugsToReduce")
    @EnabledIfSystemProperty(named = "bugRegistry.reduce", matches = "true")
    void reduceRegisteredBug(String signatureId) {
        REDUCE_PROGRESS.start(signatureId);
        String status = "ERROR";
        String detail = "";
        try {
            BugRegistry.RegisteredBug bug = BUG_REGISTRY.read(BUG_REGISTRY.directoryOf(signatureId));
            ReductionOutcome outcome = reduceAndStore(bug);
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
            long startNanos = System.nanoTime();
            Reducer.Result result = newReducer(bug, newLlmProposer(bug)).reduce(start);
            Map<String, Object> meta = reductionMeta(result);

            String reproducer = null;
            if (unfinished(result) != null) {
                outcome = unfinished(result);
            } else if (Reducer.sqlLength(result.reproducer()) >= Reducer.sqlLength(start)) {
                outcome = "NOT_SMALLER";
            } else if (reproducesInFreshContainers(bug, result.reproducer(), meta)) {
                outcome = "IMPROVED";
                reproducer = renderReproducer(bug, result.reproducer(), refinedOrigin(bug, result));
            } else {
                outcome = "FRESH_CHECK_FAILED";
            }
            meta.put("outcome", outcome);
            meta.put("seconds", Duration.ofNanos(System.nanoTime() - startNanos).toSeconds());
            BUG_REGISTRY.storeRefinement(bug.directory(), reproducer, meta);
            detail = describe(result);
            log.info("{}: refinement {}", signatureId, outcome);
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
            IssueOutcome result = triageAndFileIssue(bug);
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

    private record IssueOutcome(String outcome, String detail, boolean filed) {
    }

    private IssueOutcome triageAndFileIssue(BugRegistry.RegisteredBug bug) {
        Path directory = bug.directory();
        Optional<IssueOutcome> grouped = groupedInDryRun(directory);
        if (grouped.isPresent()) {
            return grouped.get();
        }
        List<String> statements = reproducerStatements(bug);
        Detection detection = runOnResetDatabases(statements);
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
                    && reproducesToo(otherBug, bug.canonical())) {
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

    private boolean reproducesToo(BugRegistry.RegisteredBug other, String canonical) {
        if (!Files.exists(other.directory().resolve(BugRegistry.REPRODUCER_FILE))) {
            return false;
        }
        return runOnResetDatabases(reproducerStatements(other)).signatures().stream()
                .anyMatch(signature -> signature.canonical().equals(canonical));
    }

    private Detection runOnResetDatabases(List<String> statements) {
        DatabaseState postgresBefore = slot.postgresResetter.reset();
        DatabaseState cedarBefore = slot.cedarResetter.reset();
        return Detection.run(statements, postgresDatabase(STATEMENT_TIMEOUT), postgresBefore,
                cedarDatabase(STATEMENT_TIMEOUT), cedarBefore);
    }

    private static Optional<IssueOutcome> groupedInDryRun(Path directory) {
        JsonNode issue = BUG_REGISTRY.meta(directory).path("issue");
        if (isDryRun() && "DRY_RUN".equals(issue.path("status").asText()) && issue.has("groupedWith")) {
            return Optional.of(new IssueOutcome("GROUPED",
                    "dry run, in issue.md of " + issue.path("groupedWith").asText(), true));
        }
        return Optional.empty();
    }

    private static void writeIssueMarkdown(Path directory, IssueReport report) {
        try {
            Files.writeString(directory.resolve("issue.md"), "# " + report.title() + "\n\n" + report.body());
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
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
            Optional<IssueOutcome> grouped = groupedInDryRun(directory);
            if (grouped.isPresent()) {
                return grouped.get();
            }
            writeIssueMarkdown(directory, report);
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

        writeIssueMarkdown(directory, report);
        List<String> labels = IssueReport.labels(
                Arrays.stream(LlmClients.setting("github.labels", "").split(",")).map(String::strip).toList(),
                bug.kind());
        GithubIssues.Issue issue = github.create(report.title(), report.body(), labels);
        storeIssueFor(github, issue, "CREATED", report.title(), bug.signatureId(), related, null);
        log.info("{}: issue CREATED {}{}", bug.signatureId(), issue.url(),
                related.isEmpty() ? "" : " for " + (related.size() + 1) + " signatures");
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
        return optionalLlmClient("bugRegistry.duplicateCheck", "LLM duplicate check unavailable")
                .map(client -> new DuplicateCheck(client, client.defaultModel()));
    }

    private static Optional<LlmClient> optionalLlmClient(String switchProperty, String unavailable) {
        if (!Flags.onUnlessFalse(switchProperty)) {
            return Optional.empty();
        }
        try {
            return Optional.of(LlmClients.fromConfiguration());
        } catch (RuntimeException e) {
            log.warn("{}: {}", unavailable, e.getMessage());
            return Optional.empty();
        }
    }

    private static BugEvidence evidence(BugRegistry.RegisteredBug bug, List<String> statements, Detection detection,
                                        BugSignature signature, String cedarVersion) {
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
            return slot.cedarConnections.template().getJdbcTemplate().queryForObject("SELECT version()", String.class);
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
        return optionalLlmClient("bugRegistry.triageLlm", "LLM triage unavailable, using rules only")
                .map(client -> new BugTriage(KNOWN_LIMITATIONS, client, client.defaultModel()))
                .orElseGet(() -> new BugTriage(KNOWN_LIMITATIONS, null, null));
    }

    // bugs already triaged as KNOWN_LIMITATION are skipped here, so no containers are started for them
    static Stream<String> provideBugsForIssues() {
        boolean retriage = Boolean.getBoolean("bugRegistry.retriage");
        return ISSUE_PROGRESS.track(BUG_REGISTRY.list().stream()
                .filter(bug -> bug.signatureId().contains(ONLY_BUGS))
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
        return result.original().size() + " -> " + result.reproducer().size() + " statements, "
                + Reducer.sqlLength(result.original()) + " -> " + Reducer.sqlLength(result.reproducer()) + " characters, "
                + oracleRunsAndLlmCalls(result, true);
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
        return SqlScriptSplitter.splitIntoStatements(bug.originalSql()).size() + " -> "
                + result.original().size() + " statements mechanically, then refined with LLM to "
                + result.reproducer().size() + " statements, " + oracleRunsAndLlmCalls(result, false);
    }

    private static String reducedOrigin(Reducer.Result result) {
        return result.original().size() + " -> " + result.reproducer().size() + " statements, "
                + oracleRunsAndLlmCalls(result, false);
    }

    private static String oracleRunsAndLlmCalls(Reducer.Result result, boolean withStopReason) {
        if (result.llm() == null) {
            return result.oracleRuns() + " oracle runs";
        }
        return result.oracleRuns() + " oracle runs, " + result.llm().calls() + " LLM calls ("
                + result.llm().accepted() + " accepted" + (withStopReason ? ", " + result.llm().stopReason() : "") + ")";
    }

    private record ReductionOutcome(Reducer.Result result, String status, Map<String, Object> meta) {
    }

    private ReductionOutcome reduceAndStore(BugRegistry.RegisteredBug bug) {
        Reducer.CandidateProposer proposer = Boolean.getBoolean("bugRegistry.llm") ? newLlmProposer(bug) : null;
        long start = System.nanoTime();
        Reducer.Result result = newReducer(bug, proposer).reduce(SqlScriptSplitter.splitIntoStatements(bug.originalSql()));
        Map<String, Object> meta = reductionMeta(result);

        String status;
        if (unfinished(result) != null) {
            status = unfinished(result);
        } else if (reproducesInFreshContainers(bug, result.reproducer(), meta)) {
            status = BugRegistry.STATUS_DONE;
        } else {
            status = "FRESH_CHECK_FAILED";
        }
        meta.put("seconds", Duration.ofNanos(System.nanoTime() - start).toSeconds());
        log.info("{}: {}", bug.signatureId(), status);

        String reproducer = result.reproducer() == null ? null : renderReproducer(bug, result.reproducer(), reducedOrigin(result));
        BUG_REGISTRY.storeReduction(bug.directory(), status, reproducer, meta);
        return new ReductionOutcome(result, status, meta);
    }

    private Reducer newReducer(BugRegistry.RegisteredBug bug, Reducer.CandidateProposer proposer) {
        ReproducerOracle oracle = new ReproducerOracle(bug.kind(), bug.canonical(),
                postgresDatabase(REDUCTION_STATEMENT_TIMEOUT), slot.postgresResetter,
                cedarDatabase(REDUCTION_STATEMENT_TIMEOUT), slot.cedarResetter);
        return new Reducer(oracle, message -> log.info("{}: {}", bug.signatureId(), message), proposer, llmLimits());
    }

    private Map<String, Object> reductionMeta(Reducer.Result result) {
        Map<String, Object> meta = new LinkedHashMap<>(result.toMeta());
        meta.put("hardResets", Map.of("postgres", slot.postgresResetter.hardResets(),
                "cedar", slot.cedarResetter.hardResets()));
        meta.put("restarts", Map.of("postgres", slot.postgresResetter.restarts(),
                "cedar", slot.cedarResetter.restarts()));
        return meta;
    }

    // null if the reducer finished with a verified reproducer
    private static String unfinished(Reducer.Result result) {
        if (result.status() != Reducer.Status.REDUCED) {
            return result.status().name();
        }
        return result.verified() ? null : "NOT_VERIFIED";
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

    // Final check in new containers, so the reproducer can't depend on leftovers of the reset.
    private static boolean reproducesInFreshContainers(BugRegistry.RegisteredBug bug, List<String> reproducer,
                                                       Map<String, Object> meta) {
        try (PostgreSQLContainer<?> freshPostgres = newPostgresContainer();
             GenericContainer<?> freshCedar = newCedarContainer()) {
            Startables.deepStart(freshPostgres, freshCedar).join();
            try (DatabaseConnections postgresConnections = postgresConnections(freshPostgres);
                 DatabaseConnections cedarConnections = cedarConnections(freshCedar)) {
                // on a fresh database the reset only takes the baseline and verifies it, it drops nothing
                ReproducerOracle freshOracle = new ReproducerOracle(bug.kind(), bug.canonical(),
                        database(postgresConnections, REDUCTION_STATEMENT_TIMEOUT, () -> postgresAlive(freshPostgres),
                                null),
                        new DatabaseResetter(postgresConnections.template()),
                        database(cedarConnections, REDUCTION_STATEMENT_TIMEOUT, () -> cedarAlive(freshCedar),
                                () -> restartCedarServer(freshCedar, cedarConnections)),
                        new DatabaseResetter(cedarConnections.template()));
                Reducer.Verdict verdict = freshOracle.test(reproducer);
                boolean reproduced = Reducer.accepts(reproducer, verdict);
                meta.put("freshCheck", reproduced ? "reproduced"
                        : "not reproduced in fresh containers: " + verdict.outcome());
                return reproduced;
            }
        }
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
        boolean reduceAll = Boolean.getBoolean("bugRegistry.reduceAll");
        return REDUCE_PROGRESS.track(BUG_REGISTRY.list().stream()
                .filter(bug -> bug.signatureId().contains(ONLY_BUGS))
                .filter(bug -> !BugSignature.isNotImplementedMessage(bug.canonical()))
                .filter(bug -> reduceAll || !Files.exists(bug.directory().resolve(BugRegistry.REPRODUCER_FILE)))
                .map(BugRegistry.RegisteredBug::signatureId));
    }

    static Stream<String> provideBugsToRefine() {
        int minLength = Integer.getInteger("bugRegistry.refineMinLength", 300);
        boolean again = Boolean.getBoolean("bugRegistry.refineAgain");
        return REFINE_PROGRESS.track(BUG_REGISTRY.list().stream()
                .filter(bug -> bug.signatureId().contains(ONLY_BUGS))
                .filter(bug -> Files.exists(bug.directory().resolve(BugRegistry.REPRODUCER_FILE)))
                .filter(bug -> again || !BUG_REGISTRY.hasRefinement(bug.directory()))
                .filter(bug -> Reducer.sqlLength(reproducerStatements(bug)) >= minLength)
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
            log.info("{}{} <- {}: {}", registration.isNew() ? "NEW bug "
                            : "Known bug (" + registration.hitCount() + " migrations) ", registration.signatureId(),
                    sqlFilePath.getFileName(), signature.describe());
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
        log.info("Starting sequential migrations test...");
        List<Path> sqlFiles = provideSqlFiles().toList();
        MigrationExecutor postgresExecutor = postgresDatabase(STATEMENT_TIMEOUT).executor();
        MigrationExecutor cedarExecutor = cedarDatabase(STATEMENT_TIMEOUT).executor();
        DatabaseState pgInitial = new DatabaseState(slot.postgresConnections.template());
        DatabaseState cedarInitial = new DatabaseState(slot.cedarConnections.template());

        for (Path sqlFilePath : sqlFiles) {
            log.info("Executing sequential migration: {}", sqlFilePath.getFileName());
            String sqlQuery = Files.readString(sqlFilePath);
            MigrationResult postgresResult = postgresExecutor.execute(sqlQuery);
            MigrationResult cedarResult = cedarExecutor.execute(sqlQuery);
            boolean pgFailed = !postgresResult.isSuccessful();
            boolean cedarFailed = !cedarResult.isSuccessful();
            if (cedarFailed && !pgFailed && BugSignature.isNotImplemented(cedarResult)) {
                log.info("  -> Cedar does not implement a feature of {} yet, not a mismatch: {}",
                        sqlFilePath.getFileName(), cedarResult.errorMessage());
                continue;
            }

            if (pgFailed) {
                log.info("  -> Postgres error for {}: {}", sqlFilePath.getFileName(), postgresResult.errorDescription());
            }
            if (cedarFailed) {
                log.info("  -> Cedar error for {}: {}", sqlFilePath.getFileName(), cedarResult.errorDescription());
            }
            assertThat(cedarFailed)
                    .as("Behavior mismatch (Success/Error) for script: " + sqlFilePath.getFileName())
                    .isEqualTo(pgFailed);
        }
        log.info("All sequential migrations executed. Comparing final accumulated state...");
        DatabaseState pgFinal = new DatabaseState(slot.postgresConnections.template());
        DatabaseState cedarFinal = new DatabaseState(slot.cedarConnections.template());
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
            List<String> invalidIndexes = template.queryForList(INVALID_INDEXES_SQL, Map.of(), String.class);
            assertThat(invalidIndexes)
                    .as(dbName + ": Invalid indexes found (e.g., due to an aborted CREATE INDEX CONCURRENTLY)")
                    .isEmpty();
        } catch (Exception e) {
            log.warn("{}: System table 'pg_index' is not supported or encountered an error. {}", dbName, e.getMessage());
        }

        try {
            List<String> views = template.queryForList(PUBLIC_VIEWS_SQL, Map.of(), String.class);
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
            log.warn("{}: View check via 'information_schema.views' was skipped. {}", dbName, e.getMessage());
        }

        try {
            List<String> hangingTx = template.queryForList(HANGING_TRANSACTIONS_SQL, Map.of(), String.class);
            assertThat(hangingTx)
                    .as(dbName + ": Hanging queries ('idle in transaction') found. A transaction was not closed properly!")
                    .isEmpty();
        } catch (Exception e) {
            log.warn("{}: System view 'pg_stat_activity' is not supported. {}", dbName, e.getMessage());
        }
    }
}
