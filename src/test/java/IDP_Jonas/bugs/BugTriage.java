package IDP_Jonas.bugs;

import IDP_Jonas.llm.LlmClient;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.util.Locale;
import java.util.Optional;

/**
 * Decides whether a divergence is a real CedarDB bug or a known limitation ("feature xy not implemented yet").
 * <ol>
 *     <li>{@link KnownLimitations}: strict rules for the clear cases (SQLSTATE 0A000, "not supported", missing
 *     built-in function, ...).</li>
 *     <li>The LLM for everything else, because Cedar words "not supported" in many different ways ("argument of
 *     OFFSET must be a constant", "SQL regular functions must contain a single scalar select expression", ...) and
 *     state mismatches have no error message at all. It also suggests a title and a summary for the issue.</li>
 * </ol>
 * Without an LLM, or if its answer can't be parsed, the verdict is {@link Triage.Verdict#UNSURE}, which creates no
 * issue by default: a missing ticket is cheaper than a wrong one.
 */
public final class BugTriage {

    private static final int MAX_PROMPT_PART = 6_000;

    static final String SYSTEM_PROMPT = """
            You triage differences between PostgreSQL 16 and CedarDB, a new database that aims to be wire- and
            SQL-compatible with PostgreSQL but does not implement every PostgreSQL feature yet. The CedarDB team
            knows about its missing features, so reporting them is noise. Your job is to separate real bugs from
            known limitations.

            KNOWN_LIMITATION - CedarDB deliberately rejects something it does not support (yet), e.g.:
              - an error saying a feature, clause, option, format pattern, function, overload, type, language or
                system catalog is not implemented / not (yet) supported / unknown / does not exist, however worded
              - a documented restriction phrased as a rule, e.g. "argument of OFFSET must be a constant",
                "subqueries are not supported in the current context", "SQL regular functions must contain a single
                scalar select expression", "ALTER TABLE on relation of type view not supported"
              - a catalog difference that only exists because CedarDB does not track or expose that information at
                all (e.g. a catalog or information_schema view that is always empty or a column that is always NULL
                in CedarDB)

            BUG - CedarDB does something wrong for a feature it does support, e.g.:
              - wrong results or wrong catalog contents (a NOT NULL flag, default, type, length, precision,
                constraint, privilege or dependency that differs from what was created)
              - an error for a statement that must succeed by its own definition (DROP ... IF EXISTS failing, a
                name clash that PostgreSQL does not have, rejecting a value PostgreSQL accepts, a dependency check
                that should not trigger)
              - an internal error, crash, assertion or an error message that contradicts the SQL
              - CedarDB accepting something PostgreSQL correctly rejects, if accepting it can corrupt data or
                hide mistakes

            UNSURE - only if the evidence really does not allow a decision.

            Answer with ONE JSON object and nothing else:
            {"verdict": "BUG" | "KNOWN_LIMITATION" | "UNSURE",
             "reason": "one or two sentences why",
             "title": "issue title, max 90 characters, names the statement/feature and the wrong behaviour, no prefix",
             "summary": "one or two sentences describing the bug for the CedarDB developers"}
            """;

    private final KnownLimitations rules;
    private final LlmClient llm;
    private final String model;
    private final ObjectMapper objectMapper = new ObjectMapper();

    /** @param llm null to triage by rules only (everything else becomes UNSURE) */
    public BugTriage(KnownLimitations rules, LlmClient llm, String model) {
        this.rules = rules;
        this.llm = llm;
        this.model = model;
    }

    public Triage triage(BugEvidence evidence) {
        if (evidence.kind() == BugSignature.Kind.CEDAR_CRASH) {
            // never a missing feature: a database must not die on any input
            return new Triage(Triage.Verdict.BUG, Triage.SOURCE_RULE, "CedarDB crashed", null, null);
        }
        String sql = evidence.reproducerSql();
        Optional<KnownLimitations.Match> rule =
                rules.classify(evidence.kind(), evidence.sqlState(), evidence.errorMessage(), sql);
        if (rule.isPresent()) {
            return new Triage(rule.get().verdict(), Triage.SOURCE_RULE, rule.get().rule(), null, null);
        }
        if (llm == null) {
            return new Triage(Triage.Verdict.UNSURE, Triage.SOURCE_RULE, "no rule matched and LLM triage is off",
                    null, null);
        }
        String answer;
        try {
            answer = llm.complete(SYSTEM_PROMPT, userPrompt(evidence), model);
        } catch (RuntimeException e) {
            return new Triage(Triage.Verdict.UNSURE, Triage.SOURCE_LLM, Triage.LLM_CALL_FAILED + e.getMessage(), null, null);
        }
        return parse(answer);
    }

    static String userPrompt(BugEvidence evidence) {
        StringBuilder prompt = new StringBuilder();
        prompt.append("Kind: ").append(switch (evidence.kind()) {
            case CEDAR_FAILURE -> "CedarDB fails, PostgreSQL 16 runs every statement successfully.";
            case POSTGRES_ONLY_FAILURE -> "PostgreSQL 16 fails at the last statement, CedarDB accepts every statement.";
            case CEDAR_CRASH -> "CedarDB crashes (its container stops or its server stops responding), PostgreSQL 16 "
                    + "runs every statement successfully.";
            case STATE_MISMATCH -> "Both databases run every statement successfully, but the system catalog "
                    + "(pg_catalog / information_schema) differs afterwards.";
        }).append('\n');
        BugSignature.Phase phase = BugSignature.Phase.of(evidence.canonical());
        if (phase != BugSignature.Phase.MIGRATION) {
            prompt.append("How the reproducer was run: ").append(phase.description()).append('\n');
        }
        prompt.append("Signature: ").append(evidence.canonical()).append("\n\n");
        prompt.append("Minimal reproducer:\n").append(truncate(evidence.reproducerSql())).append('\n');
        if (evidence.errorMessage() != null) {
            String database = evidence.kind() == BugSignature.Kind.POSTGRES_ONLY_FAILURE ? "PostgreSQL" : "CedarDB";
            prompt.append(database).append(" error [").append(evidence.sqlState()).append("]:\n")
                    .append(truncate(evidence.errorMessage())).append('\n');
        }
        if (evidence.diff() != null) {
            prompt.append(phase == BugSignature.Phase.RESTART
                            ? "Difference across the restart, both values from CedarDB (postgres = before the restart, "
                                    + "cedar = after it):\n"
                            : "Catalog difference (postgres = expected, cedar = actual):\n")
                    .append(truncate(evidence.diff())).append('\n');
        }
        return prompt.toString();
    }

    Triage parse(String answer) {
        int start = answer == null ? -1 : answer.indexOf('{');
        int end = answer == null ? -1 : answer.lastIndexOf('}');
        if (start < 0 || end <= start) {
            return new Triage(Triage.Verdict.UNSURE, Triage.SOURCE_LLM, "LLM answer is not JSON: " + abbreviate(answer),
                    null, null);
        }
        try {
            JsonNode json = objectMapper.readTree(answer.substring(start, end + 1));
            Triage.Verdict verdict = Triage.Verdict.valueOf(json.path("verdict").asText().strip().toUpperCase(Locale.ROOT));
            return new Triage(verdict, Triage.SOURCE_LLM, text(json, "reason"), text(json, "title"), text(json, "summary"));
        } catch (Exception e) {
            return new Triage(Triage.Verdict.UNSURE, Triage.SOURCE_LLM,
                    "LLM answer could not be parsed (" + e.getMessage() + "): " + abbreviate(answer), null, null);
        }
    }

    private static String text(JsonNode json, String field) {
        String value = json.path(field).asText("").strip();
        return value.isEmpty() ? null : value;
    }

    private static String truncate(String text) {
        return text.length() <= MAX_PROMPT_PART ? text : text.substring(0, MAX_PROMPT_PART) + "\n... (truncated)";
    }

    private static String abbreviate(String text) {
        if (text == null) {
            return "<null>";
        }
        String oneLine = text.replaceAll("\\s+", " ").strip();
        return oneLine.length() <= 200 ? oneLine : oneLine.substring(0, 200) + "...";
    }
}
