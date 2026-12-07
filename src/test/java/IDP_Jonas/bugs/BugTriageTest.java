package IDP_Jonas.bugs;

import IDP_Jonas.llm.LlmClient;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

import static org.assertj.core.api.Assertions.assertThat;

class BugTriageTest {

    private static final BugEvidence DROP_IF_EXISTS = new BugEvidence("id", BugSignature.Kind.CEDAR_FAILURE,
            "CEDAR_FAILURE|3F000|DROP FUNCTION|schema \"?\" does not exist",
            List.of("DROP FUNCTION IF EXISTS app_core.f(bigint)"), "3F000",
            "ERROR: schema \"app_core\" does not exist", "DROP FUNCTION IF EXISTS app_core.f(bigint)", null, null, 1);

    private static final BugEvidence NOT_SUPPORTED = new BugEvidence("id", BugSignature.Kind.CEDAR_FAILURE,
            "CEDAR_FAILURE|0A000|CREATE DATABASE|connection limits not supported",
            List.of("CREATE DATABASE d CONNECTION LIMIT = -1"), "0A000",
            "ERROR: connection limits not supported", "CREATE DATABASE d CONNECTION LIMIT = -1", null, null, 1);

    private static LlmClient answering(String answer, AtomicInteger calls) {
        return new LlmClient() {
            @Override
            public String complete(String systemPrompt, String userPrompt, String model) {
                calls.incrementAndGet();
                return answer;
            }

            @Override
            public String defaultModel() {
                return "test";
            }
        };
    }

    @Test
    void crashIsAlwaysABugWithoutAskingTheLlm() {
        BugEvidence crash = new BugEvidence("id", BugSignature.Kind.CEDAR_CRASH,
                "CEDAR_CRASH|CRASH|CREATE TABLE|container stopped", List.of("CREATE TABLE t (a int)"), "08006",
                "CedarDB crashed (container stopped)", "CREATE TABLE t (a int)", null, null, 1);
        AtomicInteger calls = new AtomicInteger();

        Triage triage = new BugTriage(KnownLimitations.load(), answering("{}", calls), "m").triage(crash);

        assertThat(triage.verdict()).isEqualTo(Triage.Verdict.BUG);
        assertThat(triage.source()).isEqualTo(Triage.SOURCE_RULE);
        assertThat(calls).hasValue(0);
    }

    @Test
    void ruleDecidesWithoutLlm() {
        AtomicInteger calls = new AtomicInteger();
        Triage triage = new BugTriage(KnownLimitations.load(), answering("{}", calls), "m").triage(NOT_SUPPORTED);

        assertThat(triage.verdict()).isEqualTo(Triage.Verdict.KNOWN_LIMITATION);
        assertThat(triage.source()).isEqualTo(Triage.SOURCE_RULE);
        assertThat(calls).hasValue(0);
    }

    @Test
    void llmDecidesWhatNoRuleCovers() {
        AtomicInteger calls = new AtomicInteger();
        String answer = """
                Sure, here it is:
                {"verdict": "bug", "reason": "IF EXISTS must not fail.",
                 "title": "DROP FUNCTION IF EXISTS fails for a missing schema", "summary": "..."}
                """;
        Triage triage = new BugTriage(KnownLimitations.load(), answering(answer, calls), "m").triage(DROP_IF_EXISTS);

        assertThat(triage.verdict()).isEqualTo(Triage.Verdict.BUG);
        assertThat(triage.source()).isEqualTo(Triage.SOURCE_LLM);
        assertThat(triage.title()).isEqualTo("DROP FUNCTION IF EXISTS fails for a missing schema");
        assertThat(calls).hasValue(1);
    }

    @Test
    void unparsableAnswerIsUnsure() {
        Triage triage = new BugTriage(KnownLimitations.load(), answering("I think it is a bug", new AtomicInteger()), "m")
                .triage(DROP_IF_EXISTS);

        assertThat(triage.verdict()).isEqualTo(Triage.Verdict.UNSURE);
    }

    @Test
    void withoutLlmUndecidedIsUnsure() {
        Triage triage = new BugTriage(KnownLimitations.load(), null, null).triage(DROP_IF_EXISTS);

        assertThat(triage.verdict()).isEqualTo(Triage.Verdict.UNSURE);
    }

    @Test
    void promptContainsReproducerAndError() {
        String prompt = BugTriage.userPrompt(DROP_IF_EXISTS);

        assertThat(prompt).contains("DROP FUNCTION IF EXISTS app_core.f(bigint);")
                .contains("CedarDB error [3F000]")
                .contains("schema \"app_core\" does not exist");
    }
}
