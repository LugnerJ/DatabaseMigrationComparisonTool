package IDP_Jonas.bugs;

import IDP_Jonas.execution.MigrationExecutor;
import IDP_Jonas.execution.MigrationResult;
import IDP_Jonas.state.DatabaseState;
import IDP_Jonas.state.StateDiff;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;

import java.util.List;

/** Outcome of running one migration on Postgres and Cedar, with the bug signatures of every divergence. */
public record Detection(MigrationResult postgres, MigrationResult cedar, StateDiff diff, List<BugSignature> signatures) {

    public record Database(NamedParameterJdbcTemplate template, MigrationExecutor executor) {
    }

    /**
     * @param postgresBefore catalog state of Postgres before the migration, the delta is computed against it
     * @param cedarBefore    same for Cedar
     */
    public static Detection run(List<String> statements,
                                Database postgres, DatabaseState postgresBefore,
                                Database cedar, DatabaseState cedarBefore) {
        MigrationResult postgresResult = postgres.executor().execute(statements);
        MigrationResult cedarResult = cedar.executor().execute(statements);

        StateDiff diff = StateDiff.EMPTY;
        if (postgresResult.isSuccessful() && cedarResult.isSuccessful()) {
            DatabaseState postgresDelta = new DatabaseState(postgres.template()).calculateDelta(postgresBefore);
            DatabaseState cedarDelta = new DatabaseState(cedar.template()).calculateDelta(cedarBefore);
            diff = cedarDelta.diff(postgresDelta);
        }
        return new Detection(postgresResult, cedarResult, diff, BugSignature.detect(postgresResult, cedarResult, diff));
    }
}
