package IDP_Jonas.llm;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Helpers for turning a model answer into plain SQL. */
public final class LlmResponses {

    private static final Pattern FENCED_BLOCK = Pattern.compile("```[a-zA-Z]*\\s*\\n(.*?)```", Pattern.DOTALL);

    private LlmResponses() {
    }

    /**
     * Removes Markdown code fences. If the answer contains a fenced block somewhere (for example after an explanation
     * the model was told not to write), only the first block is returned.
     */
    public static String extractSql(String rawOutput) {
        String cleaned = rawOutput.trim();
        Matcher block = FENCED_BLOCK.matcher(cleaned);
        if (!cleaned.startsWith("```") && block.find()) {
            return block.group(1).trim();
        }
        if (cleaned.startsWith("```sql")) {
            cleaned = cleaned.substring(6);
        } else if (cleaned.startsWith("```")) {
            cleaned = cleaned.substring(3);
        }
        if (cleaned.endsWith("```")) {
            cleaned = cleaned.substring(0, cleaned.length() - 3);
        }
        return cleaned.trim();
    }
}
