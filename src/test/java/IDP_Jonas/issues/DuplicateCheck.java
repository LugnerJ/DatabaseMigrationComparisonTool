package IDP_Jonas.issues;

import IDP_Jonas.Texts;
import IDP_Jonas.llm.LlmClient;
import IDP_Jonas.llm.LlmResponses;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.util.List;
import java.util.Optional;

public final class DuplicateCheck {

    private static final int MAX_CANDIDATE_BODY = 1_500;
    private static final int MAX_CANDIDATES = 60;
    private static final int MAX_NEW_BUG = 6_000;
    private static final ObjectMapper OBJECT_MAPPER = new ObjectMapper();

    static final String SYSTEM_PROMPT = """
            You deduplicate bug reports about CedarDB, a database that aims to be compatible with PostgreSQL 16.
            You get one NEW bug report and a list of EXISTING open issues. Decide whether the new bug has the SAME
            ROOT CAUSE as one existing issue, i.e. fixing that issue in CedarDB would very likely fix the new bug too.

            Same root cause, e.g.:
              - the same wrong behaviour triggered by a different statement (GRANT vs. REVOKE, CREATE TABLE vs.
                ALTER TABLE ADD CONSTRAINT) or with different names, types or values
              - the same wrong catalog information seen through a different catalog view
            NOT the same root cause:
              - only the same area (both about constraints, both about functions) or the same SQLSTATE
              - similar wording but a different missing piece of functionality

            When in doubt, it is NOT a duplicate.

            Answer with ONE JSON object and nothing else:
            {"duplicateOf": <issue number> | null, "reason": "one sentence"}
            """;

    public record Verdict(Integer duplicateOf, String reason) {
        public boolean isDuplicate() {
            return duplicateOf != null;
        }
    }

    private final LlmClient llm;
    private final String model;

    public DuplicateCheck(LlmClient llm, String model) {
        this.llm = llm;
        this.model = model;
    }

    public Verdict check(IssueReport newBug, List<GithubIssues.TrackedIssue> candidates) {
        List<GithubIssues.TrackedIssue> open = candidates.stream().filter(GithubIssues.TrackedIssue::open)
                .limit(MAX_CANDIDATES).toList();
        if (open.isEmpty()) {
            return new Verdict(null, "no open issues to compare with");
        }
        try {
            return parse(llm.complete(SYSTEM_PROMPT, userPrompt(newBug, open), model), open);
        } catch (RuntimeException e) {
            return new Verdict(null, "duplicate check failed: " + e.getMessage());
        }
    }

    static String userPrompt(IssueReport newBug, List<GithubIssues.TrackedIssue> candidates) {
        StringBuilder prompt = new StringBuilder("NEW bug report:\nTitle: ").append(newBug.title()).append('\n')
                .append(Texts.truncate(withoutMarkers(newBug.body()), MAX_NEW_BUG)).append("\n\nEXISTING open issues:\n");
        for (GithubIssues.TrackedIssue issue : candidates) {
            prompt.append("\n--- #").append(issue.number()).append(": ").append(issue.title()).append('\n')
                    .append(Texts.truncate(withoutMarkers(issue.body()), MAX_CANDIDATE_BODY)).append('\n');
        }
        return prompt.toString();
    }

    static Verdict parse(String answer, List<GithubIssues.TrackedIssue> candidates) {
        Optional<String> jsonObject = LlmResponses.jsonObject(answer);
        if (jsonObject.isEmpty()) {
            return new Verdict(null, "answer is not JSON");
        }
        try {
            JsonNode json = OBJECT_MAPPER.readTree(jsonObject.get());
            String reason = json.path("reason").asText("").strip();
            JsonNode number = json.path("duplicateOf");
            if (!number.canConvertToInt() || number.isNull() || number.isMissingNode()) {
                return new Verdict(null, reason);
            }
            int candidate = number.asInt();
            Optional<GithubIssues.TrackedIssue> match = candidates.stream()
                    .filter(issue -> issue.number() == candidate).findFirst();
            return match.isPresent() ? new Verdict(candidate, reason)
                    : new Verdict(null, "answer names #" + candidate + ", which is not a candidate");
        } catch (Exception e) {
            return new Verdict(null, "answer could not be parsed: " + e.getMessage());
        }
    }

    private static String withoutMarkers(String body) {
        return body.lines().filter(line -> !line.startsWith(IssueReport.MARKER_PREFIX))
                .reduce(new StringBuilder(), (text, line) -> text.append(line).append('\n'), StringBuilder::append)
                .toString().strip();
    }

}
