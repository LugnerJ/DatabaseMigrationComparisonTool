package IDP_Jonas.reduce;

import IDP_Jonas.Texts;
import IDP_Jonas.bugs.BugSignature;
import IDP_Jonas.execution.SqlScriptSplitter;
import IDP_Jonas.llm.LlmClient;
import IDP_Jonas.llm.LlmResponses;

import java.util.List;

public final class LlmCandidateProposer implements Reducer.CandidateProposer {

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
                .append(SqlScriptSplitter.toScript(current));
        List<Reducer.Rejection> recent = rejected.subList(Math.max(0, rejected.size() - MAX_REJECTIONS_IN_PROMPT),
                rejected.size());
        if (!recent.isEmpty()) {
            prompt.append("\n\nThese earlier attempts were rejected, do not repeat them:\n");
            for (Reducer.Rejection rejection : recent) {
                String sql = Texts.truncate(SqlScriptSplitter.toScript(rejection.candidate()), MAX_REJECTED_SQL_LENGTH);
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
            description.append("\nObserved on the original migration:\n")
                    .append(Texts.truncate(details, MAX_REJECTED_SQL_LENGTH));
        }
        return description.toString();
    }
}
