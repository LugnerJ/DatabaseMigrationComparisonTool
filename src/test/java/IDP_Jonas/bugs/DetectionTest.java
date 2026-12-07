package IDP_Jonas.bugs;

import IDP_Jonas.execution.MigrationExecutor;
import IDP_Jonas.execution.MigrationResult;
import IDP_Jonas.state.DatabaseState;
import org.junit.jupiter.api.Test;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.jdbc.core.namedparam.SqlParameterSource;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

class DetectionTest {

    private static final List<String> STATEMENTS = List.of("CREATE TABLE t (a int)", "ALTER TABLE t ADD COLUMN b int");
    private static final Detection.Crash STOPPED = new Detection.Crash(Detection.Crash.CONTAINER_STOPPED, "exit code 139");

    private static Detection.Database database(MigrationResult result, Detection.Liveness liveness) {
        MigrationExecutor executor = mock(MigrationExecutor.class);
        when(executor.execute(STATEMENTS)).thenReturn(result);
        NamedParameterJdbcTemplate template = mock(NamedParameterJdbcTemplate.class);
        when(template.queryForList(anyString(), any(SqlParameterSource.class))).thenReturn(List.of());
        return new Detection.Database(template, executor, liveness);
    }

    private static final DatabaseState EMPTY = DatabaseState.of(Map.of());
    private static final MigrationResult SUCCESS = new MigrationResult(STATEMENTS, -1, null);
    private static final MigrationResult LOST_CONNECTION = new MigrationResult(STATEMENTS, 1,
            new SQLException("An I/O error occurred while sending to the backend.", "08006"));

    @Test
    void cedarDyingDuringAStatementIsACrashAtThatStatement() {
        Detection detection = Detection.run(STATEMENTS, database(SUCCESS, Detection.Liveness.ALWAYS), EMPTY,
                database(LOST_CONNECTION, () -> STOPPED), EMPTY);

        assertThat(detection.cedarCrashed()).isTrue();
        assertThat(detection.cedarCrash()).isEqualTo(STOPPED);
        assertThat(detection.signatures()).singleElement().satisfies(signature -> {
            assertThat(signature.kind()).isEqualTo(BugSignature.Kind.CEDAR_CRASH);
            assertThat(signature.canonical()).isEqualTo("CEDAR_CRASH|CRASH|ALTER TABLE ADD COLUMN|container stopped");
        });
    }

    @Test
    void lostConnectionOfALiveCedarIsAnOrdinaryFailure() {
        Detection detection = Detection.run(STATEMENTS, database(SUCCESS, Detection.Liveness.ALWAYS), EMPTY,
                database(LOST_CONNECTION, Detection.Liveness.ALWAYS), EMPTY);

        assertThat(detection.cedarCrashed()).isFalse();
        assertThat(detection.signatures()).extracting(BugSignature::kind).containsExactly(BugSignature.Kind.CEDAR_FAILURE);
    }

    @Test
    void cedarDyingDuringTheSnapshotIsACrashAfterTheMigration() {
        AtomicInteger checks = new AtomicInteger();
        // alive right after the migration, dead after the catalog snapshot
        Detection.Liveness diesLater = () -> checks.incrementAndGet() == 1 ? null
                : new Detection.Crash(Detection.Crash.NOT_RESPONDING, "SELECT 1 failed");

        Detection detection = Detection.run(STATEMENTS, database(SUCCESS, Detection.Liveness.ALWAYS), EMPTY,
                database(SUCCESS, diesLater), EMPTY);

        assertThat(detection.diff().isEmpty()).isTrue();
        assertThat(detection.signatures()).singleElement().satisfies(signature -> assertThat(signature.canonical())
                .isEqualTo("CEDAR_CRASH|CRASH|" + BugSignature.AFTER_MIGRATION + "|server does not respond"));
    }

    @Test
    void deadPostgresIsAProblemOfTheTestSetup() {
        assertThatThrownBy(() -> Detection.run(STATEMENTS, database(SUCCESS, () -> STOPPED), EMPTY,
                database(SUCCESS, Detection.Liveness.ALWAYS), EMPTY))
                .isInstanceOf(IllegalStateException.class)
                .hasMessageContaining("PostgreSQL is not alive");
    }

    @Test
    void unreachableCedarIsAnErrorThatSaysHowItDied() {
        MigrationExecutor executor = mock(MigrationExecutor.class);
        when(executor.execute(STATEMENTS)).thenThrow(
                new IllegalStateException("Could not run migration, database connection failed"));
        Detection.Database cedar = new Detection.Database(mock(NamedParameterJdbcTemplate.class), executor,
                () -> new Detection.Crash(Detection.Crash.CONTAINER_STOPPED,
                        "exit code 137, killed because it ran out of memory\nlog ..."));

        assertThatThrownBy(() -> Detection.run(STATEMENTS, database(SUCCESS, Detection.Liveness.ALWAYS), EMPTY, cedar, EMPTY))
                .isInstanceOf(IllegalStateException.class)
                .hasMessageStartingWith("Cedar was not reachable when the migration started (container stopped, "
                        + "exit code 137, killed because it ran out of memory)");
    }

    @Test
    void healthyRunHasNoCrash() {
        Detection detection = Detection.run(STATEMENTS, database(SUCCESS, Detection.Liveness.ALWAYS), EMPTY,
                database(SUCCESS, Detection.Liveness.ALWAYS), EMPTY);

        assertThat(detection.cedarCrashed()).isFalse();
        assertThat(detection.signatures()).isEmpty();
    }

    private static Detection.Database database(MigrationResult result, MigrationResult inTransaction,
                                              MigrationResult... runs) {
        MigrationExecutor executor = mock(MigrationExecutor.class);
        when(executor.execute(STATEMENTS)).thenReturn(result, runs);
        MigrationExecutor rollbackExecutor = mock(MigrationExecutor.class);
        when(rollbackExecutor.execute(STATEMENTS)).thenReturn(inTransaction);
        NamedParameterJdbcTemplate template = mock(NamedParameterJdbcTemplate.class);
        when(template.queryForList(anyString(), any(SqlParameterSource.class))).thenReturn(List.of());
        return new Detection.Database(template, executor, Detection.Liveness.ALWAYS, rollbackExecutor);
    }

    @Test
    void cedarFailingOnlyInsideATransactionIsABugOfTheRollbackPhase() {
        MigrationResult failsInTransaction = new MigrationResult(STATEMENTS, 1,
                new SQLException("ERROR: ALTER TABLE cannot run inside a transaction", "XX000"));
        Detection detection = Detection.run(STATEMENTS, database(SUCCESS, SUCCESS), EMPTY,
                database(SUCCESS, failsInTransaction), EMPTY);

        assertThat(detection.signatures()).extracting(BugSignature::canonical).containsExactly(
                "CEDAR_FAILURE|XX000|IN TRANSACTION: ALTER TABLE ADD COLUMN|ALTER TABLE cannot run inside a transaction");
        assertThat(detection.cedar(BugSignature.Phase.ROLLBACK)).isSameAs(failsInTransaction);
        assertThat(detection.cedar()).isSameAs(SUCCESS);
    }

    @Test
    void postgresRejectingTheSecondRunWhereCedarAcceptsIt() {
        MigrationResult alreadyExists = new MigrationResult(STATEMENTS, 0,
                new SQLException("ERROR: relation \"t\" already exists", "42P07"));
        Detection detection = Detection.run(STATEMENTS, database(SUCCESS, SUCCESS, alreadyExists), EMPTY,
                database(SUCCESS, SUCCESS, SUCCESS), EMPTY);

        assertThat(detection.signatures()).extracting(BugSignature::canonical).containsExactly(
                "POSTGRES_ONLY_FAILURE|42P07|SECOND RUN: CREATE TABLE|relation \"?\" already exists");
        assertThat(detection.postgres(BugSignature.Phase.SECOND_RUN)).isSameAs(alreadyExists);
    }

    @Test
    void bothFailingTheSecondRunAtTheSameStatementIsFine() {
        MigrationResult alreadyExists = new MigrationResult(STATEMENTS, 0,
                new SQLException("ERROR: relation \"t\" already exists", "42P07"));
        Detection detection = Detection.run(STATEMENTS, database(SUCCESS, SUCCESS, alreadyExists), EMPTY,
                database(SUCCESS, SUCCESS, alreadyExists), EMPTY);

        assertThat(detection.signatures()).isEmpty();
        assertThat(detection.phases()).isEqualTo("rollback, migration, second_run");
    }

    @Test
    void scriptsWithTransactionControlOrNonTransactionalStatementsSkipTheRollbackPhase() {
        assertThat(Detection.canRunInTransaction(List.of("CREATE TABLE t (a int)", "INSERT INTO t VALUES (1)"))).isTrue();
        assertThat(Detection.canRunInTransaction(List.of("BEGIN", "CREATE TABLE t (a int)", "COMMIT"))).isFalse();
        assertThat(Detection.canRunInTransaction(List.of("CREATE DATABASE other"))).isFalse();
        assertThat(Detection.canRunInTransaction(List.of("CREATE INDEX CONCURRENTLY i ON t (a)"))).isFalse();
        assertThat(Detection.canRunInTransaction(List.of("VACUUM ANALYZE t"))).isFalse();
        // only at the start of a statement
        assertThat(Detection.canRunInTransaction(List.of("CREATE TABLE commits (id int)"))).isTrue();
    }

    @Test
    void secondRunFailingEarlierInCedarIsACedarFailure() {
        List<String> statements = List.of("CREATE TABLE IF NOT EXISTS t (a int)", "INSERT INTO t VALUES (1)");
        MigrationResult cedar = new MigrationResult(statements, 0, new SQLException("ERROR: relation exists", "42P07"));
        MigrationResult postgres = new MigrationResult(statements, -1, null);
        assertThat(Detection.secondRunFailures(postgres, cedar)).extracting(BugSignature::kind)
                .containsExactly(BugSignature.Kind.CEDAR_FAILURE);
        assertThat(Detection.secondRunFailures(postgres, postgres)).isEmpty();
    }
}
