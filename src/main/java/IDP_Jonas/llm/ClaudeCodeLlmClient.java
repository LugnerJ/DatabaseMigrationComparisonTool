package IDP_Jonas.llm;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Duration;
import java.util.List;
import java.util.concurrent.TimeUnit;

/**
 * Runs the Claude Code CLI in headless mode ({@code claude -p}), so requests use the Claude
 * subscription the CLI is logged in with instead of an API key.
 */
@Component
@ConditionalOnProperty(name = "llm.provider", havingValue = "claude-code")
public class ClaudeCodeLlmClient implements LlmClient {

    private final String executable;
    private final String model;
    private final Duration timeout;

    private final ObjectMapper objectMapper = new ObjectMapper();
    // an empty working directory keeps the CLI from loading this project's CLAUDE.md and settings
    private final Path workingDirectory;

    public ClaudeCodeLlmClient(@Value("${claude-code.executable}") String executable,
                               @Value("${claude-code.model}") String model,
                               @Value("${claude-code.timeout}") Duration timeout) throws IOException {
        this.executable = executable;
        this.model = model;
        this.timeout = timeout;
        this.workingDirectory = Files.createTempDirectory("claude-code-llm");
        this.workingDirectory.toFile().deleteOnExit();
    }

    @Override
    public String complete(String systemPrompt, String userPrompt, String targetModel) {
        Path outputFile = null;
        try {
            // writing stdout to a file instead of reading the pipe lets waitFor enforce the timeout
            outputFile = Files.createTempFile(workingDirectory, "response", ".json");
            return runClaudeCode(systemPrompt, userPrompt, targetModel, outputFile);
        } catch (IOException e) {
            throw new IllegalStateException("Could not run Claude Code via '" + executable + "'", e);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException("Interrupted while waiting for Claude Code", e);
        } finally {
            deleteQuietly(outputFile);
        }
    }

    private String runClaudeCode(String systemPrompt, String userPrompt, String targetModel, Path outputFile)
            throws IOException, InterruptedException {
        ProcessBuilder processBuilder = new ProcessBuilder(List.of(
                executable, "--print",
                "--model", targetModel,
                "--system-prompt", systemPrompt,
                "--tools", "",
                "--strict-mcp-config",
                "--no-session-persistence",
                "--output-format", "json"))
                .directory(workingDirectory.toFile())
                .redirectOutput(outputFile.toFile())
                .redirectError(ProcessBuilder.Redirect.INHERIT);
        // with an API key in the environment the CLI would bill the API instead of the subscription
        processBuilder.environment().remove("ANTHROPIC_API_KEY");
        processBuilder.environment().remove("CLAUDECODE");

        Process process = processBuilder.start();
        try (OutputStream stdin = process.getOutputStream()) {
            stdin.write(userPrompt.getBytes(StandardCharsets.UTF_8));
        }
        if (!process.waitFor(timeout.toMillis(), TimeUnit.MILLISECONDS)) {
            process.destroyForcibly();
            throw new IllegalStateException("Claude Code did not answer within " + timeout);
        }
        return extractAnswer(Files.readString(outputFile), process.exitValue());
    }

    @Override
    public String defaultModel() {
        return model;
    }

    // usage-limit and login errors arrive as is_error=true, so they stop the run instead of being saved as SQL
    private String extractAnswer(String rawOutput, int exitCode) throws IOException {
        if (rawOutput.isBlank()) {
            throw new IllegalStateException("Claude Code exited with code " + exitCode + " and no output");
        }
        JsonNode response = objectMapper.readTree(rawOutput);
        String answer = response.path("result").asText();
        if (response.path("is_error").asBoolean() || !"success".equals(response.path("subtype").asText())) {
            throw new IllegalStateException("Claude Code returned an error: " + answer);
        }
        return answer;
    }

    private static void deleteQuietly(Path file) {
        if (file == null) {
            return;
        }
        try {
            Files.deleteIfExists(file);
        } catch (IOException ignored) {
            // a leftover temp file is harmless
        }
    }
}
