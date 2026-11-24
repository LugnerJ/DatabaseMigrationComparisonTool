package IDP_Jonas.bugs;

import java.util.List;

/**
 * What re-running a reproducer showed, the input of the triage and the issue report.
 *
 * @param statements      statements of reproducer.sql
 * @param sqlState        SQLSTATE of the failing database (Cedar for Cedar failures, Postgres for Postgres-only
 *                        failures), null for state mismatches
 * @param errorMessage    full error message of the failing database, null for state mismatches
 * @param failedStatement the statement that failed, null for state mismatches
 * @param diff            the catalog difference of exactly this signature, null for failures
 * @param cedarVersion    {@code SELECT version()} on Cedar, null if unknown
 * @param migrations      number of generated migrations that hit this bug
 */
public record BugEvidence(String signatureId,
                          BugSignature.Kind kind,
                          String canonical,
                          List<String> statements,
                          String sqlState,
                          String errorMessage,
                          String failedStatement,
                          String diff,
                          String cedarVersion,
                          int migrations) {

    public BugEvidence {
        statements = List.copyOf(statements);
    }

    /** The same evidence with another diff, e.g. the differences of all signatures one reproducer produces. */
    public BugEvidence withDiff(String newDiff) {
        return new BugEvidence(signatureId, kind, canonical, statements, sqlState, errorMessage, failedStatement,
                newDiff, cedarVersion, migrations);
    }

    /** The reproducer as one script, every statement terminated by a semicolon. */
    public String reproducerSql() {
        StringBuilder sql = new StringBuilder();
        for (String statement : statements) {
            sql.append(statement.strip()).append(";\n");
        }
        return sql.toString();
    }

    /** First line of the error message without the {@code ERROR:} prefix, or empty. */
    public String errorFirstLine() {
        if (errorMessage == null) {
            return "";
        }
        return errorMessage.lines().map(String::strip).filter(line -> !line.isEmpty()).findFirst().orElse("")
                .replaceFirst("^(?i)(ERROR|FATAL):\\s*", "");
    }
}
