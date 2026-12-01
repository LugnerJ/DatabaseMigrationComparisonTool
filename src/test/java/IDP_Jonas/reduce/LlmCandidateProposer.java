package IDP_Jonas.reduce;

import IDP_Jonas.bugs.BugSignature;
import IDP_Jonas.execution.SqlScriptSplitter;
import IDP_Jonas.llm.LlmClient;
import IDP_Jonas.llm.LlmResponses;

import java.util.List;

/**
 * Asks an LLM for a smaller migration that still triggers the same bug. The reducer checks every answer with the
 * oracle, so the model only has to make good guesses; it never decides whether a candidate is accepted.
 */
public final class LlmCandidateProposer implements Reducer.CandidateProposer {

    /** Only the most recent rejections are sent, older ones rarely help and make the prompt long. */
    private static final int MAX_REJECTIONS_IN_PROMPT = 3;
    private static final int MAX_REJECTED_SQL_LENGTH = 2_000;

    private static final String SYSTEM_PROMPT = """
            You minimize SQL bug reproducers for CedarDB, a database that aims to be compatible with PostgreSQL 16.
            You get a migration that triggers a specific difference between PostgreSQL 16 and CedarDB.
            Return a SMALLER migration that still triggers exactly the same difference.
            RULES:
            1. Respond ONLY with SQL. No explanations, no Markdown, no code fences.
            2. Separate statements with semicolons.
            3. Use fewer statements than the input, or the same number of statements with less text.
            4. Merge statements, remove statements, columns, constraints, clauses, options, privileges and roles that
               are not needed. Inline what can be inlined, use short names.
            5. Except where stated otherwise, every statement must succeed on PostgreSQL 16.
            6. The statement that shows the bug has to stay the LAST statement if the bug is an error.
            7. Assume an empty database: create everything the migration needs.
            """;

    private final LlmClient client;
    private final String model;
    private final String bugDescription;

    /**
     * @param details evidence of the first hit (error description or catalog diff), helps the model to see what matters
     */
    public LlmCandidateProposer(LlmClient client, String model, BugSignature.Kind kind, String canonical,
                                String details) {
        this.client = client;
        this.model = model;
        this.bugDescription = describe(kind, canonical, details);
    }

    @Override
    public List<String> propose(List<String> current, List<Reducer.Rejection> rejected) {
        String answer = client.complete(SYSTEM_PROMPT, userPrompt(current, rejected), model);
        return SqlScriptSplitter.splitIntoStatements(LlmResponses.extractSql(answer));
    }

    private String userPrompt(List<String> current, List<Reducer.Rejection> rejected) {
        StringBuilder prompt = new StringBuilder()
                .append(bugDescription)
                .append("\n\nCurrent reproducer (").append(current.size()).append(" statements):\n")
                .append(render(current));
        List<Reducer.Rejection> recent = rejected.subList(Math.max(0, rejected.size() - MAX_REJECTIONS_IN_PROMPT),
                rejected.size());
        if (!recent.isEmpty()) {
            prompt.append("\n\nThese earlier attempts were rejected, do not repeat them:\n");
            for (Reducer.Rejection rejection : recent) {
                String sql = render(rejection.candidate());
                if (sql.length() > MAX_REJECTED_SQL_LENGTH) {
                    sql = sql.substring(0, MAX_REJECTED_SQL_LENGTH) + "\n-- ... (truncated)";
                }
                prompt.append("\n-- Rejected because: ").append(rejection.reason()).append('\n').append(sql).append('\n');
            }
        }
        return prompt.append("\n\nReturn the smaller reproducer now.").toString();
    }

    private static String describe(BugSignature.Kind kind, String canonical, String details) {
        String what = switch (kind) {
            case CEDAR_FAILURE -> "CedarDB fails with an error while PostgreSQL 16 runs every statement successfully. "
                    + "CedarDB has to fail in the LAST statement with the same kind of error.";
            case POSTGRES_ONLY_FAILURE -> "PostgreSQL 16 fails with an error while CedarDB accepts the statement. "
                    + "PostgreSQL has to fail in the LAST statement with the same kind of error; all statements "
                    + "before it have to succeed on PostgreSQL.";
            case STATE_MISMATCH -> "Both databases run every statement successfully, but the system catalog "
                    + "differs afterwards. The same catalog table has to differ in the same columns.";
            case CEDAR_CRASH -> "CedarDB crashes (its container stops or its server stops responding) while "
                    + "PostgreSQL 16 runs every statement successfully. CedarDB has to crash at the same type of "
                    + "statement, which has to be the LAST statement.";
        };
        StringBuilder description = new StringBuilder("Bug: ").append(what)
                .append("\nSignature: ").append(canonical);
        if (details != null && !details.isBlank()) {
            String trimmed = details.length() > MAX_REJECTED_SQL_LENGTH
                    ? details.substring(0, MAX_REJECTED_SQL_LENGTH) + "\n... (truncated)"
                    : details;
            description.append("\nObserved on the original migration:\n").append(trimmed);
        }
        return description.toString();
    }

    private static String render(List<String> statements) {
        StringBuilder sql = new StringBuilder();
        for (String statement : statements) {
            sql.append(statement).append(";\n");
        }
        return sql.toString();
    }
}
