package IDP_Jonas.issues;

import IDP_Jonas.llm.LlmClient;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.concurrent.atomic.AtomicReference;

import static org.assertj.core.api.Assertions.assertThat;

class DuplicateCheckTest {

    private static final GithubIssues.TrackedIssue GRANT = new GithubIssues.TrackedIssue(12, "https://x/12",
            "GRANT ALL on a sequence fails", "Summary\n" + IssueReport.marker("grant"), true);
    private static final GithubIssues.TrackedIssue CLOSED = new GithubIssues.TrackedIssue(3, "https://x/3",
            "old", "body\n" + IssueReport.marker("old"), false);
    private static final IssueReport REVOKE = new IssueReport("REVOKE ALL on a sequence fails",
            "REVOKE ALL ON SEQUENCE s FROM r;\n" + IssueReport.marker("revoke"));

    private static LlmClient answering(String answer, AtomicReference<String> prompt) {
        return new LlmClient() {
            @Override
            public String complete(String systemPrompt, String userPrompt, String model) {
                prompt.set(userPrompt);
                return answer;
            }

            @Override
            public String defaultModel() {
                return "m";
            }
        };
    }

    @Test
    void duplicateOfAnOpenCandidate() {
        AtomicReference<String> prompt = new AtomicReference<>();
        DuplicateCheck.Verdict verdict = new DuplicateCheck(
                answering("{\"duplicateOf\": 12, \"reason\": \"same ALL expansion\"}", prompt), "m")
                .check(REVOKE, List.of(GRANT, CLOSED));

        assertThat(verdict.duplicateOf()).isEqualTo(12);
        assertThat(verdict.reason()).isEqualTo("same ALL expansion");
        // closed issues and markers are not shown to the model
        assertThat(prompt.get()).contains("#12: GRANT ALL").doesNotContain("#3:").doesNotContain("bug-signature");
    }

    @Test
    void numbersThatAreNoCandidateAreIgnored() {
        DuplicateCheck.Verdict verdict = new DuplicateCheck(
                answering("{\"duplicateOf\": 3, \"reason\": \"x\"}", new AtomicReference<>()), "m")
                .check(REVOKE, List.of(GRANT, CLOSED));

        assertThat(verdict.isDuplicate()).isFalse();
    }

    @Test
    void nullOrGarbageIsNoDuplicate() {
        assertThat(DuplicateCheck.parse("{\"duplicateOf\": null, \"reason\": \"different\"}", List.of(GRANT))
                .isDuplicate()).isFalse();
        assertThat(DuplicateCheck.parse("maybe #12", List.of(GRANT)).isDuplicate()).isFalse();
        assertThat(DuplicateCheck.parse("{\"duplicateOf\": \"12\"}", List.of(GRANT)).isDuplicate()).isFalse();
    }

    @Test
    void withoutOpenIssuesTheLlmIsNotAsked() {
        AtomicReference<String> prompt = new AtomicReference<>();
        DuplicateCheck.Verdict verdict = new DuplicateCheck(answering("{\"duplicateOf\": 3}", prompt), "m")
                .check(REVOKE, List.of(CLOSED));

        assertThat(verdict.isDuplicate()).isFalse();
        assertThat(prompt.get()).isNull();
    }
}
