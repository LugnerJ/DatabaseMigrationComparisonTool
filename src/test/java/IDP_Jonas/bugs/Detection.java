package IDP_Jonas.bugs;

import IDP_Jonas.execution.MigrationExecutor;
import IDP_Jonas.execution.MigrationResult;
import IDP_Jonas.state.DatabaseState;
import IDP_Jonas.state.StateDiff;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;

import java.util.List;

/**
 * Outcome of running one migration on Postgres and Cedar, with the bug signatures of every divergence.
 *
 * @param cedarCrash null, or how Cedar died during the migration or the catalog snapshot after it; then the only
 *                   signature is a {@link BugSignature.Kind#CEDAR_CRASH} and there is no catalog diff
 */
public record Detection(MigrationResult postgres, MigrationResult cedar, StateDiff diff, List<BugSignature> signatures,
                        Crash cedarCrash) {

    /**
     * A database that is no longer alive.
     *
     * @param kind   {@link #CONTAINER_STOPPED} or {@link #NOT_RESPONDING}; part of the bug signature
     * @param detail what was observed, e.g. the exit code and the last lines of the log; only evidence
     */
    public record Crash(String kind, String detail) {
        public static final String CONTAINER_STOPPED = "container stopped";
        public static final String NOT_RESPONDING = "server does not respond";
    }

    /** Checks whether a database is still alive. */
    @FunctionalInterface
    public interface Liveness {
        Liveness ALWAYS = () -> null;

        /** @return null if the database is alive, otherwise how it died */
        Crash check();
    }

    public record Database(NamedParameterJdbcTemplate template, MigrationExecutor executor, Liveness liveness) {

        /** Without a liveness check, e.g. for unit tests. */
        public Database(NamedParameterJdbcTemplate template, MigrationExecutor executor) {
            this(template, executor, Liveness.ALWAYS);
        }
    }

    public boolean cedarCrashed() {
        return cedarCrash != null;
    }

    /**
     * Runs the migration on both databases, checks that both are still alive, then compares the catalog deltas and
     * checks again (a database can also die during the snapshot). A dead Cedar is a {@link BugSignature.Kind#CEDAR_CRASH};
     * a dead Postgres is a problem of the test setup and throws.
     *
     * @param postgresBefore catalog state of Postgres before the migration, the delta is computed against it
     * @param cedarBefore    same for Cedar
     */
    public static Detection run(List<String> statements,
                                Database postgres, DatabaseState postgresBefore,
                                Database cedar, DatabaseState cedarBefore) {
        MigrationResult postgresResult = execute(postgres, statements, "PostgreSQL");
        MigrationResult cedarResult = execute(cedar, statements, "Cedar");
        requireAlive(postgres);
        Crash crash = cedar.liveness().check();
        if (crash != null) {
            return crashed(postgresResult, cedarResult, crash);
        }

        StateDiff diff = StateDiff.EMPTY;
        if (postgresResult.isSuccessful() && cedarResult.isSuccessful()) {
            DatabaseState postgresDelta = new DatabaseState(postgres.template()).calculateDelta(postgresBefore);
            DatabaseState cedarDelta = new DatabaseState(cedar.template()).calculateDelta(cedarBefore);
            diff = cedarDelta.diff(postgresDelta);
            requireAlive(postgres);
            crash = cedar.liveness().check();
            if (crash != null) {
                return crashed(postgresResult, cedarResult, crash);
            }
        }
        return new Detection(postgresResult, cedarResult, diff, BugSignature.detect(postgresResult, cedarResult, diff),
                null);
    }

    /**
     * If the connection can't even be opened, the database died before the migration reached it (e.g. while the other
     * database ran the migration). That is no bug of this migration and stays an error, but the error says how the
     * database died, e.g. "container stopped, exit code 137, killed because it ran out of memory".
     */
    private static MigrationResult execute(Database database, List<String> statements, String name) {
        try {
            return database.executor().execute(statements);
        } catch (IllegalStateException e) {
            Crash crash = database.liveness().check();
            String state = crash == null ? "it answers again" : crash.kind() + ", " + crash.detail().lines().findFirst().orElse("");
            throw new IllegalStateException(name + " was not reachable when the migration started (" + state + "): "
                    + e.getMessage(), e);
        }
    }

    private static Detection crashed(MigrationResult postgresResult, MigrationResult cedarResult, Crash crash) {
        return new Detection(postgresResult, cedarResult, StateDiff.EMPTY,
                List.of(BugSignature.cedarCrash(cedarResult, crash.kind())), crash);
    }

    private static void requireAlive(Database postgres) {
        Crash crash = postgres.liveness().check();
        if (crash != null) {
            throw new IllegalStateException("PostgreSQL is not alive (" + crash.kind() + "), the test setup failed: "
                    + crash.detail());
        }
    }
}
