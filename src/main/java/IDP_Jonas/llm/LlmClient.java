package IDP_Jonas.llm;

public interface LlmClient {

    String complete(String systemPrompt, String userPrompt, String model);

    String defaultModel();
}
