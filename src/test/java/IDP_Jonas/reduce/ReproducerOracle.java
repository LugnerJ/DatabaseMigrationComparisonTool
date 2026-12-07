package IDP_Jonas.reduce;

import IDP_Jonas.bugs.BugSignature;
import IDP_Jonas.bugs.Detection;
import IDP_Jonas.execution.MigrationResult;
import IDP_Jonas.state.DatabaseState;
import org.springframework.dao.DataAccessException;

import java.util.List;
import java.util.TreeSet;

/**
 * Answers: does this candidate still reproduce the target signature and still run cleanly on Postgres?
 * <p>
 * "Cleanly" means every statement succeeds on Postgres. For {@link BugSignature.Kind#POSTGRES_ONLY_FAILURE} that is
 * impossible by definition; there only the bug statement may fail, which the reducer enforces by requiring the
 * failure in the last statement. Both databases are reset (and the reset verified) before every run.
 */
public final class ReproducerOracle implements Reducer.Oracle {

    private final BugSignature.Kind kind;
    private final String targetCanonical;
    private final Detection.Database postgres;
    private final DatabaseResetter postgresResetter;
    private final Detection.Database cedar;
    private final DatabaseResetter cedarResetter;

    public ReproducerOracle(BugSignature.Kind kind, String targetCanonical,
                            Detection.Database postgres, DatabaseResetter postgresResetter,
                            Detection.Database cedar, DatabaseResetter cedarResetter) {
        this.kind = kind;
        this.targetCanonical = targetCanonical;
        this.postgres = postgres;
        this.postgresResetter = postgresResetter;
        this.cedar = cedar;
        this.cedarResetter = cedarResetter;
    }

    @Override
    public Reducer.Verdict test(List<String> statements) {
        DatabaseState postgresBefore = postgresResetter.reset();
        DatabaseState cedarBefore = cedarResetter.reset();
        Detection detection;
        try {
            detection = Detection.run(statements, postgres, postgresBefore, cedar, cedarBefore);
        } catch (DataAccessException e) {
            // a failing catalog query is part of the snapshot (QUERY_FAILED); this is e.g. a lost connection, after
            // which the candidate can't be judged, so it doesn't count
            String message = e.getMostSpecificCause().getMessage();
            return new Reducer.Verdict(false, -1, "catalog snapshot failed: "
                    + (message == null ? e.toString() : message.lines().findFirst().orElse("")));
        }

        boolean reproduces = detection.signatures().stream()
                .anyMatch(signature -> signature.canonical().equals(targetCanonical));
        // the failure of the phase the bug belongs to, e.g. of the run inside BEGIN ... ROLLBACK
        BugSignature.Phase phase = BugSignature.Phase.of(targetCanonical);
        MigrationResult cedarRun = detection.cedar(phase);
        MigrationResult postgresRun = detection.postgres(phase);
        int bugStatementIndex = switch (kind) {
            // a crash during a statement: Cedar died at the failed statement; a crash after the migration has none
            case CEDAR_FAILURE, CEDAR_CRASH -> cedarRun == null ? -1 : cedarRun.failedStatementIndex();
            case POSTGRES_ONLY_FAILURE -> postgresRun == null ? -1 : postgresRun.failedStatementIndex();
            case STATE_MISMATCH -> -1;
        };
        return new Reducer.Verdict(reproduces, reproduces ? bugStatementIndex : -1, outcome(detection));
    }

    /** Deterministic summary of the run, used to detect flaky migrations. */
    private static String outcome(Detection detection) {
        TreeSet<String> signatures = new TreeSet<>();
        detection.signatures().forEach(signature -> signatures.add(signature.canonical()));
        return "postgres " + describe(detection.postgres()) + ", cedar " + describe(detection.cedar())
                + ", signatures " + signatures;
    }

    private static String describe(MigrationResult result) {
        return result.isSuccessful() ? "ok" : "failed at statement " + (result.failedStatementIndex() + 1)
                + " [" + result.sqlState() + "] " + BugSignature.normalizeMessage(result.errorMessage());
    }
}
