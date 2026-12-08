package IDP_Jonas.bugs;

import IDP_Jonas.execution.MigrationExecutor;
import IDP_Jonas.execution.MigrationResult;
import IDP_Jonas.state.DatabaseState;
import IDP_Jonas.state.StateDiff;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.CompletionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Supplier;
import java.util.regex.Pattern;

/**
 * Outcome of running one migration on Postgres and Cedar, with the bug signatures of every divergence.
 * <p>
 * The migration runs in up to four phases ({@link BugSignature.Phase}), each compared on its own:
 * <ol>
 *     <li>{@link BugSignature.Phase#ROLLBACK}: the whole migration inside {@code BEGIN ... ROLLBACK}; afterwards
 *     both databases must be exactly as before. Skipped for migrations with their own transaction control or with
 *     statements that can't run in a transaction block ({@link #canRunInTransaction}), and for databases without a
 *     rollback executor. If Cedar is not back in its old state, the other phases are skipped: they would run on a
 *     dirty database.</li>
 *     <li>{@link BugSignature.Phase#MIGRATION}: the migration itself in autocommit mode, as before.</li>
 *     <li>{@link BugSignature.Phase#SECOND_RUN}: the same migration once more, if the first run succeeded on both
 *     without any difference. Both must fail at the same statement (e.g. "already exists") or both succeed (e.g.
 *     with {@code IF NOT EXISTS}), and change the state in the same way.</li>
 *     <li>{@link BugSignature.Phase#RESTART}: if the migration succeeded on both without any difference, Cedar is
 *     shut down cleanly and started again with its data. Its whole state (catalog, table data, probes) must then be
 *     exactly as before the restart, as it is in PostgreSQL; so this is compared on Cedar alone. Runs before the
 *     second run; if the state changed, the second run is skipped, it would start on a different database.</li>
 * </ol>
 * Postgres and Cedar run each phase and each snapshot at the same time.
 *
 * @param postgres   the migration run on Postgres; after a crash, or a rollback that did not restore the state, the
 *                   run of that phase
 * @param cedar      the migration run on Cedar, same
 * @param diff       the state differences of all phases; the tables of the rollback and second run carry the phase's
 *                   prefix, e.g. {@code rollback:pg_class}
 * @param cedarCrash null, or how Cedar died during a run or a snapshot; then the only signature is a
 *                   {@link BugSignature.Kind#CEDAR_CRASH}
 * @param postgresInTransaction null if the rollback phase did not run
 * @param cedarInTransaction    null if the rollback phase did not run
 * @param postgresSecondRun     null if the second run did not happen
 * @param cedarSecondRun        null if the second run did not happen
 * @param restarted             true if Cedar was restarted (the restart phase ran)
 */
public record Detection(MigrationResult postgres, MigrationResult cedar, StateDiff diff, List<BugSignature> signatures,
                        Crash cedarCrash,
                        MigrationResult postgresInTransaction, MigrationResult cedarInTransaction,
                        MigrationResult postgresSecondRun, MigrationResult cedarSecondRun, boolean restarted) {

    public Detection(MigrationResult postgres, MigrationResult cedar, StateDiff diff, List<BugSignature> signatures,
                     Crash cedarCrash) {
        this(postgres, cedar, diff, signatures, cedarCrash, null, null, null, null, false);
    }

    /** Check the migration inside a rolled back transaction first; {@code -Dcompare.rollback=false} turns it off. */
    public static final boolean ROLLBACK_PHASE = !"false".equalsIgnoreCase(System.getProperty("compare.rollback"));
    /** Run the migration a second time; {@code -Dcompare.secondRun=false} turns it off. */
    public static final boolean SECOND_RUN_PHASE = !"false".equalsIgnoreCase(System.getProperty("compare.secondRun"));
    /** Restart Cedar after the migration and compare its state; {@code -Dcompare.restart=false} turns it off. */
    public static final boolean RESTART_PHASE = !"false".equalsIgnoreCase(System.getProperty("compare.restart"));

    /**
     * Transaction control in the script itself, and statements PostgreSQL refuses inside a transaction block. A
     * migration with one of them is not run in the rollback phase.
     */
    private static final Pattern NOT_IN_TRANSACTION = Pattern.compile(
            "^\\s*(BEGIN|START\\s+TRANSACTION|COMMIT|END|ROLLBACK|ABORT|SAVEPOINT|RELEASE|PREPARE\\s+TRANSACTION"
                    + "|VACUUM|CLUSTER\\s*$|REINDEX\\s+(SYSTEM|DATABASE)|ALTER\\s+SYSTEM|CHECKPOINT"
                    + "|(CREATE|DROP)\\s+DATABASE|(CREATE|DROP)\\s+TABLESPACE|(CREATE|ALTER|DROP)\\s+SUBSCRIPTION"
                    + "|CALL|DO)\\b"
                    + "|\\bCONCURRENTLY\\b",
            Pattern.CASE_INSENSITIVE | Pattern.MULTILINE);
    /** SQLSTATE active_sql_transaction: "... cannot run inside a transaction block". */
    private static final String CANNOT_RUN_IN_TRANSACTION = "25001";

    private static final ExecutorService PARALLEL = Executors.newVirtualThreadPerTaskExecutor();

    /**
     * A database that is no longer alive.
     *
     * @param kind   {@link #CONTAINER_STOPPED} or {@link #NOT_RESPONDING}; part of the bug signature
     * @param detail what was observed, e.g. the exit code and the last lines of the log; only evidence
     */
    public record Crash(String kind, String detail) {
        public static final String CONTAINER_STOPPED = "container stopped";
        public static final String NOT_RESPONDING = "server does not respond";
        /** A restart: the server did not stop on its own within the timeout, or stopped with an error. */
        public static final String NO_CLEAN_SHUTDOWN = "no clean shutdown";
    }

    /** Shuts a database down cleanly and starts it again with its data. */
    @FunctionalInterface
    public interface Restart {
        /**
         * Returns once the database answers again; connections opened before may be broken and are replaced.
         *
         * @return null if it is back, otherwise how it failed (didn't shut down cleanly, didn't come back)
         */
        Crash restart();
    }

    /** Checks whether a database is still alive. */
    @FunctionalInterface
    public interface Liveness {
        Liveness ALWAYS = () -> null;

        /** @return null if the database is alive, otherwise how it died */
        Crash check();
    }

    /**
     * @param template          for the catalog snapshots
     * @param executor          runs the migration in autocommit mode
     * @param rollbackExecutor  runs the migration inside {@code BEGIN ... ROLLBACK}; null skips the rollback phase
     * @param restart           restarts the database; null skips the restart phase (only Cedar's is used)
     */
    public record Database(NamedParameterJdbcTemplate template, MigrationExecutor executor, Liveness liveness,
                           MigrationExecutor rollbackExecutor, Restart restart) {

        public Database(NamedParameterJdbcTemplate template, MigrationExecutor executor, Liveness liveness,
                        MigrationExecutor rollbackExecutor) {
            this(template, executor, liveness, rollbackExecutor, null);
        }

        public Database(NamedParameterJdbcTemplate template, MigrationExecutor executor, Liveness liveness) {
            this(template, executor, liveness, null, null);
        }

        /** Without a liveness check, e.g. for unit tests. */
        public Database(NamedParameterJdbcTemplate template, MigrationExecutor executor) {
            this(template, executor, Liveness.ALWAYS, null, null);
        }
    }

    public boolean cedarCrashed() {
        return cedarCrash != null;
    }

    /** The run of Postgres in which {@code signature} showed up. */
    public MigrationResult postgres(BugSignature.Phase phase) {
        return switch (phase) {
            case MIGRATION -> postgres;
            case ROLLBACK -> postgresInTransaction;
            case SECOND_RUN -> postgresSecondRun;
            // the restart runs no statement, the migration before it is the run that led to it
            case RESTART -> postgres;
        };
    }

    /** The run of Cedar in which {@code signature} showed up. */
    public MigrationResult cedar(BugSignature.Phase phase) {
        return switch (phase) {
            case MIGRATION -> cedar;
            case ROLLBACK -> cedarInTransaction;
            case SECOND_RUN -> cedarSecondRun;
            case RESTART -> cedar;
        };
    }

    /**
     * True if the script can run inside one transaction block: no transaction control of its own and no statement
     * that refuses to run in a transaction (CREATE DATABASE, VACUUM, CREATE INDEX CONCURRENTLY, ...).
     */
    public static boolean canRunInTransaction(List<String> statements) {
        return statements.stream().noneMatch(statement -> NOT_IN_TRANSACTION.matcher(statement).find());
    }

    /**
     * Runs the migration on both databases in every phase, checks that both are still alive after every run and
     * snapshot, and compares the state deltas. A dead Cedar is a {@link BugSignature.Kind#CEDAR_CRASH}; a dead
     * Postgres is a problem of the test setup and throws.
     *
     * @param postgresBefore catalog state of Postgres before the migration, the delta is computed against it
     * @param cedarBefore    same for Cedar
     */
    public static Detection run(List<String> statements,
                                Database postgres, DatabaseState postgresBefore,
                                Database cedar, DatabaseState cedarBefore) {
        List<BugSignature> signatures = new ArrayList<>();
        StateDiff diff = StateDiff.EMPTY;
        MigrationResult postgresInTransaction = null;
        MigrationResult cedarInTransaction = null;

        // 1. inside BEGIN ... ROLLBACK
        if (ROLLBACK_PHASE && postgres.rollbackExecutor() != null && cedar.rollbackExecutor() != null
                && canRunInTransaction(statements)) {
            Pair<MigrationResult> results = both(
                    () -> execute(postgres, postgres.rollbackExecutor(), statements, "PostgreSQL"),
                    () -> execute(cedar, cedar.rollbackExecutor(), statements, "Cedar"));
            requireAlive(postgres);
            Crash crash = cedar.liveness().check();
            if (crash != null) {
                return crashed(BugSignature.Phase.ROLLBACK, results.postgres(), results.cedar(), crash,
                        results.postgres(), results.cedar());
            }
            // PostgreSQL refusing a statement inside a transaction block is no divergence, but the state is still
            // compared: both must have rolled back everything
            boolean comparable = !CANNOT_RUN_IN_TRANSACTION.equals(results.postgres().sqlState());
            if (comparable) {
                postgresInTransaction = results.postgres();
                cedarInTransaction = results.cedar();
            }
            Pair<DatabaseState> after = both(() -> new DatabaseState(postgres.template()),
                    () -> new DatabaseState(cedar.template()));
            StateDiff rollbackDiff = after.cedar().calculateDelta(cedarBefore)
                    .diff(after.postgres().calculateDelta(postgresBefore));
            requireAlive(postgres);
            crash = cedar.liveness().check();
            if (crash != null) {
                return crashed(BugSignature.Phase.ROLLBACK, results.postgres(), results.cedar(), crash,
                        results.postgres(), results.cedar());
            }
            List<BugSignature> rollbackSignatures = new ArrayList<>();
            if (comparable) {
                rollbackSignatures.addAll(BugSignature.detect(results.postgres(), results.cedar(), rollbackDiff));
            }
            if (!comparable || !results.postgres().isSuccessful() || !results.cedar().isSuccessful()) {
                // detect() only compares the state when both succeeded; after a rollback it must match in any case
                rollbackSignatures.addAll(BugSignature.fromDiff(rollbackDiff));
            }
            signatures.addAll(inPhase(BugSignature.Phase.ROLLBACK, rollbackSignatures));
            diff = rollbackDiff.withTablePrefix(BugSignature.Phase.ROLLBACK.tablePrefix());
            if (!rollbackDiff.isEmpty()) {
                // not back in the old state: the real run would start on a dirty database
                return new Detection(results.postgres(), results.cedar(), diff, List.copyOf(signatures), null,
                        results.postgres(), results.cedar(), null, null, false);
            }
            // the state after the rollback is the state before the real run (e.g. a sequence keeps its new value)
            postgresBefore = after.postgres();
            cedarBefore = after.cedar();
        }

        // 2. the migration itself
        Pair<MigrationResult> results = both(
                () -> execute(postgres, postgres.executor(), statements, "PostgreSQL"),
                () -> execute(cedar, cedar.executor(), statements, "Cedar"));
        MigrationResult postgresResult = results.postgres();
        MigrationResult cedarResult = results.cedar();
        requireAlive(postgres);
        Crash crash = cedar.liveness().check();
        if (crash != null) {
            return crashed(BugSignature.Phase.MIGRATION, postgresResult, cedarResult, crash,
                    postgresInTransaction, cedarInTransaction);
        }

        StateDiff migrationDiff = StateDiff.EMPTY;
        Pair<DatabaseState> afterMigration = null;
        if (postgresResult.isSuccessful() && cedarResult.isSuccessful()) {
            afterMigration = both(() -> new DatabaseState(postgres.template()),
                    () -> new DatabaseState(cedar.template()));
            migrationDiff = afterMigration.cedar().calculateDelta(cedarBefore)
                    .diff(afterMigration.postgres().calculateDelta(postgresBefore));
            requireAlive(postgres);
            crash = cedar.liveness().check();
            if (crash != null) {
                return crashed(BugSignature.Phase.MIGRATION, postgresResult, cedarResult, crash,
                        postgresInTransaction, cedarInTransaction);
            }
        }
        List<BugSignature> migrationSignatures = BugSignature.detect(postgresResult, cedarResult, migrationDiff);
        signatures.addAll(migrationSignatures);
        diff = diff.plus(migrationDiff);

        // 3. restart Cedar: its state must survive a clean shutdown, as it does in PostgreSQL
        boolean restarted = false;
        if (RESTART_PHASE && cedar.restart() != null && afterMigration != null && migrationSignatures.isEmpty()) {
            restarted = true;
            crash = cedar.restart().restart();
            if (crash == null) {
                DatabaseState cedarAfterRestart = new DatabaseState(cedar.template());
                crash = cedar.liveness().check();
                if (crash == null) {
                    // the whole state, not a delta: a delta only has the rows that are new, a lost row would be missing
                    StateDiff restartDiff = cedarAfterRestart.diff(afterMigration.cedar());
                    if (!restartDiff.isEmpty()) {
                        signatures.addAll(inPhase(BugSignature.Phase.RESTART, BugSignature.fromDiff(restartDiff)));
                        diff = diff.plus(restartDiff.withTablePrefix(BugSignature.Phase.RESTART.tablePrefix()));
                        // the second run would start on another state than Postgres'
                        return new Detection(postgresResult, cedarResult, diff, List.copyOf(signatures), null,
                                postgresInTransaction, cedarInTransaction, null, null, true);
                    }
                }
            }
            if (crash != null) {
                return crashed(BugSignature.Phase.RESTART, postgresResult, cedarResult, crash,
                        postgresInTransaction, cedarInTransaction);
            }
        }

        // 4. the same migration once more
        MigrationResult postgresSecondRun = null;
        MigrationResult cedarSecondRun = null;
        if (SECOND_RUN_PHASE && afterMigration != null && migrationSignatures.isEmpty()) {
            Pair<MigrationResult> second = both(
                    () -> execute(postgres, postgres.executor(), statements, "PostgreSQL"),
                    () -> execute(cedar, cedar.executor(), statements, "Cedar"));
            postgresSecondRun = second.postgres();
            cedarSecondRun = second.cedar();
            requireAlive(postgres);
            crash = cedar.liveness().check();
            if (crash != null) {
                return crashed(BugSignature.Phase.SECOND_RUN, postgresSecondRun, cedarSecondRun, crash,
                        postgresInTransaction, cedarInTransaction);
            }
            List<BugSignature> secondSignatures = secondRunFailures(postgresSecondRun, cedarSecondRun);
            if (secondSignatures.isEmpty()) {
                Pair<DatabaseState> afterSecond = both(() -> new DatabaseState(postgres.template()),
                        () -> new DatabaseState(cedar.template()));
                Pair<DatabaseState> first = afterMigration;
                StateDiff secondDiff = afterSecond.cedar().calculateDelta(first.cedar())
                        .diff(afterSecond.postgres().calculateDelta(first.postgres()));
                requireAlive(postgres);
                crash = cedar.liveness().check();
                if (crash != null) {
                    return crashed(BugSignature.Phase.SECOND_RUN, postgresSecondRun, cedarSecondRun, crash,
                            postgresInTransaction, cedarInTransaction);
                }
                secondSignatures = BugSignature.fromDiff(secondDiff);
                diff = diff.plus(secondDiff.withTablePrefix(BugSignature.Phase.SECOND_RUN.tablePrefix()));
            }
            signatures.addAll(inPhase(BugSignature.Phase.SECOND_RUN, secondSignatures));
        }
        return new Detection(postgresResult, cedarResult, diff, List.copyOf(signatures), null,
                postgresInTransaction, cedarInTransaction, postgresSecondRun, cedarSecondRun, restarted);
    }

    /**
     * In the second run both have to fail at the same statement or both succeed. Otherwise the database that failed
     * first is the one that behaves differently: Cedar failing at a statement Postgres ran is a Cedar failure, Postgres
     * failing at a statement Cedar ran a Postgres-only failure.
     */
    static List<BugSignature> secondRunFailures(MigrationResult postgres, MigrationResult cedar) {
        if (BugSignature.isLicenseLimitation(cedar) || BugSignature.isNotImplemented(cedar)) {
            return List.of();
        }
        int postgresIndex = postgres.isSuccessful() ? Integer.MAX_VALUE : postgres.failedStatementIndex();
        int cedarIndex = cedar.isSuccessful() ? Integer.MAX_VALUE : cedar.failedStatementIndex();
        if (cedarIndex < postgresIndex) {
            return List.of(BugSignature.cedarFailure(cedar));
        }
        if (postgresIndex < cedarIndex) {
            return List.of(BugSignature.postgresOnlyFailure(postgres));
        }
        return List.of();
    }

    private static List<BugSignature> inPhase(BugSignature.Phase phase, List<BugSignature> signatures) {
        return signatures.stream().map(signature -> signature.inPhase(phase)).toList();
    }

    /**
     * If the connection can't even be opened, the database died before the migration reached it (e.g. while the other
     * database ran the migration). That is no bug of this migration and stays an error, but the error says how the
     * database died, e.g. "container stopped, exit code 137, killed because it ran out of memory".
     */
    private static MigrationResult execute(Database database, MigrationExecutor executor, List<String> statements,
                                           String name) {
        try {
            return executor.execute(statements);
        } catch (IllegalStateException e) {
            Crash crash = database.liveness().check();
            String state = crash == null ? "it answers again" : crash.kind() + ", " + crash.detail().lines().findFirst().orElse("");
            throw new IllegalStateException(name + " was not reachable when the migration started (" + state + "): "
                    + e.getMessage(), e);
        }
    }

    private record Pair<T>(T postgres, T cedar) {
    }

    /** Runs both at the same time; an exception of either is rethrown as it was. */
    private static <T> Pair<T> both(Supplier<T> postgres, Supplier<T> cedar) {
        CompletableFuture<T> cedarFuture = CompletableFuture.supplyAsync(cedar, PARALLEL);
        T postgresValue;
        try {
            postgresValue = postgres.get();
        } catch (RuntimeException | Error e) {
            cedarFuture.exceptionally(ignored -> null).join();
            throw e;
        }
        try {
            return new Pair<>(postgresValue, cedarFuture.join());
        } catch (CompletionException e) {
            if (e.getCause() instanceof RuntimeException runtime) {
                throw runtime;
            }
            if (e.getCause() instanceof Error error) {
                throw error;
            }
            throw e;
        }
    }

    private static Detection crashed(BugSignature.Phase phase, MigrationResult postgresResult,
                                     MigrationResult cedarResult, Crash crash,
                                     MigrationResult postgresInTransaction, MigrationResult cedarInTransaction) {
        BugSignature signature = BugSignature.cedarCrash(cedarResult, crash.kind()).inPhase(phase);
        return new Detection(postgresResult, cedarResult, StateDiff.EMPTY, List.of(signature), crash,
                postgresInTransaction, cedarInTransaction,
                phase == BugSignature.Phase.SECOND_RUN ? postgresResult : null,
                phase == BugSignature.Phase.SECOND_RUN ? cedarResult : null,
                phase == BugSignature.Phase.RESTART);
    }

    private static void requireAlive(Database postgres) {
        Crash crash = postgres.liveness().check();
        if (crash != null) {
            throw new IllegalStateException("PostgreSQL is not alive (" + crash.kind() + "), the test setup failed: "
                    + crash.detail());
        }
    }

    /** For log lines: which phases ran. */
    public String phases() {
        List<String> phases = new ArrayList<>();
        if (cedarInTransaction != null) {
            phases.add(BugSignature.Phase.ROLLBACK.name().toLowerCase(Locale.ROOT));
        }
        phases.add(BugSignature.Phase.MIGRATION.name().toLowerCase(Locale.ROOT));
        if (restarted) {
            phases.add(BugSignature.Phase.RESTART.name().toLowerCase(Locale.ROOT));
        }
        if (cedarSecondRun != null) {
            phases.add(BugSignature.Phase.SECOND_RUN.name().toLowerCase(Locale.ROOT));
        }
        return String.join(", ", phases);
    }
}
