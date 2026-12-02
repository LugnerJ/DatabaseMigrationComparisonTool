package IDP_Jonas.execution;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.Duration;
import java.util.List;

/**
 * Runs a migration statement by statement on a single connection and stops at the first error,
 * so session state (SET, SET ROLE, BEGIN ... COMMIT) carries over between statements like in psql.
 */
public class MigrationExecutor {

    public enum TransactionMode {
        /** psql-like: every statement commits on its own, BEGIN/COMMIT in the script are honoured. */
        AUTOCOMMIT,
        /** Flyway-like: the whole script runs in one transaction that is rolled back on the first error. */
        SINGLE_TRANSACTION,
        /**
         * The whole script runs in one transaction that is always rolled back at the end, also if every statement
         * succeeded. Afterwards the database must be in exactly the state it had before.
         */
        ROLLBACK
    }

    private final DataSource dataSource;
    private final TransactionMode transactionMode;
    private final Duration statementTimeout;

    public MigrationExecutor(DataSource dataSource, TransactionMode transactionMode, Duration statementTimeout) {
        this.dataSource = dataSource;
        this.transactionMode = transactionMode;
        this.statementTimeout = statementTimeout;
    }

    public MigrationResult execute(String script) {
        return execute(SqlScriptSplitter.splitIntoStatements(script));
    }

    public MigrationResult execute(List<String> statements) {
        try (Connection connection = dataSource.getConnection()) {
            connection.setAutoCommit(transactionMode == TransactionMode.AUTOCOMMIT);
            // in AUTOCOMMIT mode a transaction left open by the script is discarded when the connection closes
            for (int statementIndex = 0; statementIndex < statements.size(); statementIndex++) {
                try (Statement statement = connection.createStatement()) {
                    statement.setQueryTimeout((int) statementTimeout.toSeconds());
                    statement.execute(statements.get(statementIndex));
                } catch (SQLException e) {
                    if (transactionMode != TransactionMode.AUTOCOMMIT) {
                        connection.rollback();
                    }
                    return MigrationResult.failure(statements, statementIndex, e);
                }
            }
            if (transactionMode == TransactionMode.SINGLE_TRANSACTION) {
                try {
                    connection.commit();
                } catch (SQLException e) {
                    return MigrationResult.failure(statements, statements.size(), e);
                }
            } else if (transactionMode == TransactionMode.ROLLBACK) {
                try {
                    connection.rollback();
                } catch (SQLException e) {
                    return MigrationResult.failure(statements, statements.size(), e);
                }
            }
            return MigrationResult.success(statements);
        } catch (SQLException e) {
            throw new IllegalStateException("Could not run migration, database connection failed", e);
        }
    }
}
