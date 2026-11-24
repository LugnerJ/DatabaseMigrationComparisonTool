package IDP_Jonas.issues;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;

import java.io.IOException;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.locks.ReentrantLock;

/**
 * Minimal GitHub REST client: finds the issue of a bug by its hidden marker and creates new issues. Calls are
 * serialized, because GitHub's secondary rate limits punish parallel issue creation; a rate-limit answer is retried
 * after the time GitHub asks for.
 */
public final class GithubIssues {

    public record Issue(int number, String url) {
    }

    private static final String API = "https://api.github.com";
    private static final int MAX_ATTEMPTS = 4;
    private static final ReentrantLock LOCK = new ReentrantLock();

    private final String repository;
    private final String token;
    private final HttpClient http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(20)).build();
    private final ObjectMapper objectMapper = new ObjectMapper();

    /** @param repository {@code owner/name} */
    public GithubIssues(String repository, String token) {
        if (!repository.matches("[\\w.-]+/[\\w.-]+")) {
            throw new IllegalArgumentException("github.repo must be owner/name, not '" + repository + "'");
        }
        this.repository = repository;
        this.token = token;
    }

    public String repository() {
        return repository;
    }

    /** An open or closed issue whose body contains the marker of this bug. */
    public Optional<Issue> findBySignature(String signatureId) {
        String query = "repo:" + repository + " is:issue in:body \"" + IssueReport.marker(signatureId)
                .replace("<!-- ", "").replace(" -->", "") + "\"";
        JsonNode result = send(HttpRequest.newBuilder(URI.create(API + "/search/issues?per_page=5&q="
                + URLEncoder.encode(query, StandardCharsets.UTF_8))).GET(), 200);
        for (JsonNode item : result.path("items")) {
            // the search is fuzzy, the marker has to be there verbatim
            if (item.path("body").asText("").contains(IssueReport.marker(signatureId))) {
                return Optional.of(new Issue(item.path("number").asInt(), item.path("html_url").asText()));
            }
        }
        return Optional.empty();
    }

    /** Creates the issue; if GitHub rejects the labels (no push access), it is created without them. */
    public Issue create(String title, String body, List<String> labels) {
        try {
            return post(title, body, labels);
        } catch (GithubException e) {
            if (e.status == 422 && !labels.isEmpty()) {
                return post(title, body, List.of());
            }
            throw e;
        }
    }

    private Issue post(String title, String body, List<String> labels) {
        ObjectNode payload = objectMapper.createObjectNode().put("title", title).put("body", body);
        labels.forEach(payload.putArray("labels")::add);
        JsonNode created = send(HttpRequest.newBuilder(URI.create(API + "/repos/" + repository + "/issues"))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(payload.toString())), 201);
        return new Issue(created.path("number").asInt(), created.path("html_url").asText());
    }

    private JsonNode send(HttpRequest.Builder request, int expectedStatus) {
        request.header("Accept", "application/vnd.github+json")
                .header("Authorization", "Bearer " + token)
                .header("X-GitHub-Api-Version", "2022-11-28")
                .timeout(Duration.ofMinutes(1));
        LOCK.lock();
        try {
            for (int attempt = 1; ; attempt++) {
                HttpResponse<String> response = http.send(request.build(), HttpResponse.BodyHandlers.ofString());
                if (response.statusCode() == expectedStatus) {
                    return objectMapper.readTree(response.body());
                }
                boolean rateLimited = response.statusCode() == 429 || (response.statusCode() == 403
                        && (response.headers().firstValue("retry-after").isPresent()
                        || "0".equals(response.headers().firstValue("x-ratelimit-remaining").orElse(""))));
                if (!rateLimited || attempt == MAX_ATTEMPTS) {
                    throw new GithubException(response.statusCode(), response.body());
                }
                Thread.sleep(waitTime(response).toMillis());
            }
        } catch (IOException e) {
            throw new IllegalStateException("GitHub request failed: " + e.getMessage(), e);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException("Interrupted while waiting for GitHub", e);
        } finally {
            LOCK.unlock();
        }
    }

    private static Duration waitTime(HttpResponse<String> response) {
        Optional<String> retryAfter = response.headers().firstValue("retry-after");
        if (retryAfter.isPresent()) {
            return Duration.ofSeconds(Long.parseLong(retryAfter.get().strip()) + 1);
        }
        Optional<String> reset = response.headers().firstValue("x-ratelimit-reset");
        if (reset.isPresent()) {
            long seconds = Long.parseLong(reset.get().strip()) - System.currentTimeMillis() / 1000 + 1;
            return Duration.ofSeconds(Math.max(1, Math.min(seconds, 15 * 60)));
        }
        return Duration.ofSeconds(60);
    }

    public static final class GithubException extends IllegalStateException {
        private final int status;

        GithubException(int status, String body) {
            super("GitHub answered " + status + ": " + (body.length() > 500 ? body.substring(0, 500) + "..." : body));
            this.status = status;
        }

        public int status() {
            return status;
        }
    }
}
