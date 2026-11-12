package IDP_Jonas.llm;

/**
 * Sends a single prompt to a language model and returns the text of its answer.
 */
public interface LlmClient {

    String complete(String systemPrompt, String userPrompt, String model);

    String defaultModel();
}
