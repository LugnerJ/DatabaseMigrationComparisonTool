package IDP_Jonas.execution;

import java.sql.SQLException;
import java.util.List;

/**
 * Outcome of running a migration statement by statement.
 *
 * @param failedStatementIndex index of the failing statement, {@code statements.size()} if the final commit failed,
 *                             -1 on success
 */
public record MigrationResult(List<String> statements, int failedStatementIndex, SQLException error) {

    static MigrationResult success(List<String> statements) {
        return new MigrationResult(statements, -1, null);
    }

    static MigrationResult failure(List<String> statements, int failedStatementIndex, SQLException error) {
        return new MigrationResult(statements, failedStatementIndex, error);
    }

    public boolean isSuccessful() {
        return error == null;
    }

    public String failedStatement() {
        if (isSuccessful()) {
            return null;
        }
        return failedStatementIndex < statements.size() ? statements.get(failedStatementIndex) : "COMMIT";
    }

    public String sqlState() {
        return isSuccessful() ? null : error.getSQLState();
    }

    public String errorMessage() {
        return isSuccessful() ? null : error.getMessage();
    }

    public String errorDescription() {
        if (isSuccessful()) {
            return null;
        }
        return String.format("Statement %d of %d failed [%s]: %s%n%s",
                failedStatementIndex + 1, statements.size(), sqlState(), errorMessage(), failedStatement());
    }

    public MigrationResult throwIfFailed() {
        if (!isSuccessful()) {
            throw new MigrationExecutionException(this);
        }
        return this;
    }
}
