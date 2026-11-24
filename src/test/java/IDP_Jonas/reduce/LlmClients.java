package IDP_Jonas.reduce;

import IDP_Jonas.llm.ClaudeCodeLlmClient;
import IDP_Jonas.llm.LlmClient;
import IDP_Jonas.llm.OpenRouterLlmClient;
import org.springframework.beans.factory.config.YamlPropertiesFactoryBean;
import org.springframework.boot.convert.DurationStyle;
import org.springframework.core.io.ClassPathResource;
import org.springframework.web.client.RestTemplate;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.util.Properties;

/**
 * Creates the {@link LlmClient} of the generator outside of a Spring context, so the reduction test uses the same
 * provider and settings. Values come from application.yaml; a system property with the same key overrides them
 * (e.g. {@code -Dllm.provider=openrouter -Dopenrouter.api-key=...}). {@code openrouter.api-key} also falls back to
 * the environment variable {@code OPENROUTER_API_KEY}.
 */
public final class LlmClients {

    private LlmClients() {
    }

    public static LlmClient fromConfiguration() {
        Properties yaml = loadApplicationYaml();
        String provider = property(yaml, "llm.provider");
        try {
            return switch (provider) {
                case "claude-code" -> new ClaudeCodeLlmClient(property(yaml, "claude-code.executable"),
                        property(yaml, "claude-code.model"),
                        DurationStyle.detectAndParse(property(yaml, "claude-code.timeout")));
                case "openrouter" -> new OpenRouterLlmClient(new RestTemplate(), openRouterKey(yaml),
                        property(yaml, "openrouter.url"), property(yaml, "openrouter.model"));
                default -> throw new IllegalArgumentException("Unknown llm.provider '" + provider + "'");
            };
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    /**
     * Any other setting of application.yaml (e.g. {@code github.repo}), overridable with a system property of the
     * same key.
     *
     * @return {@code fallback} if neither the system property nor application.yaml has it
     */
    public static String setting(String key, String fallback) {
        return System.getProperty(key, loadApplicationYaml().getProperty(key, fallback));
    }

    private static String openRouterKey(Properties yaml) {
        String key = property(yaml, "openrouter.api-key");
        if (key.isBlank()) {
            key = System.getenv().getOrDefault("OPENROUTER_API_KEY", "");
        }
        if (key.isBlank()) {
            throw new IllegalStateException("llm.provider=openrouter needs openrouter.api-key or OPENROUTER_API_KEY");
        }
        return key;
    }

    private static String property(Properties yaml, String key) {
        String value = System.getProperty(key, yaml.getProperty(key));
        if (value == null) {
            throw new IllegalStateException("Missing configuration '" + key + "' in application.yaml");
        }
        return value;
    }

    private static Properties loadApplicationYaml() {
        YamlPropertiesFactoryBean factory = new YamlPropertiesFactoryBean();
        factory.setResources(new ClassPathResource("application.yaml"));
        Properties properties = factory.getObject();
        return properties == null ? new Properties() : properties;
    }
}
