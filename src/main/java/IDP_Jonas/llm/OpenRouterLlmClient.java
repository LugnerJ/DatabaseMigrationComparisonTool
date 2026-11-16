package IDP_Jonas.llm;

import IDP_Jonas.model.OpenRouterDto;
import org.jspecify.annotations.NonNull;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

import java.util.List;

/**
 * Calls the OpenRouter chat-completions API, billed via the configured API key.
 */
@Component
@ConditionalOnProperty(name = "llm.provider", havingValue = "openrouter")
public class OpenRouterLlmClient implements LlmClient {

    private final String apiKey;
    private final String apiUrl;
    private final String model;
    private final RestTemplate restTemplate;

    public OpenRouterLlmClient(RestTemplate restTemplate,
                               @Value("${openrouter.api-key}") String apiKey,
                               @Value("${openrouter.url}") String apiUrl,
                               @Value("${openrouter.model}") String model) {
        this.restTemplate = restTemplate;
        this.apiKey = apiKey;
        this.apiUrl = apiUrl;
        this.model = model;
    }

    @Override
    public String complete(String systemPrompt, String userPrompt, String targetModel) {
        HttpEntity<OpenRouterDto.Request> request = buildRequestEntity(systemPrompt, userPrompt, targetModel);

        ResponseEntity<OpenRouterDto.Response> response = restTemplate.exchange(
                apiUrl,
                HttpMethod.POST,
                request,
                OpenRouterDto.Response.class
        );

        if (response.getBody() != null && !response.getBody().choices().isEmpty()) {
            return response.getBody().choices().get(0).message().content();
        }

        throw new RuntimeException("No response from OpenRouter");
    }

    @Override
    public String defaultModel() {
        return model;
    }

    private @NonNull HttpEntity<OpenRouterDto.Request> buildRequestEntity(String systemPrompt, String userPrompt, String targetModel) {
        HttpHeaders headers = new HttpHeaders();
        headers.setBearerAuth(apiKey);
        headers.set("HTTP-Referer", "http://localhost:8080");
        headers.set("X-Title", "Spring Boot Migration Generator");

        OpenRouterDto.Request requestBody = new OpenRouterDto.Request(
                targetModel,
                List.of(
                        new OpenRouterDto.Message("system", systemPrompt),
                        new OpenRouterDto.Message("user", userPrompt)
                ),
                1.0
        );

        return new HttpEntity<>(requestBody, headers);
    }
}
