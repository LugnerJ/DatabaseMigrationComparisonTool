package IDP_Jonas.bugs;

import IDP_Jonas.Texts;
import IDP_Jonas.execution.SqlScriptSplitter;

import java.util.List;

/**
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

    public BugEvidence withDiff(String newDiff) {
        return new BugEvidence(signatureId, kind, canonical, statements, sqlState, errorMessage, failedStatement,
                newDiff, cedarVersion, migrations);
    }

    public String reproducerSql() {
        return SqlScriptSplitter.toScript(statements);
    }

    public String errorFirstLine() {
        return Texts.firstLine(errorMessage).replaceFirst("^(?i)(ERROR|FATAL):\\s*", "");
    }
}
