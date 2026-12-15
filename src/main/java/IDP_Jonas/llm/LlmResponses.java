package IDP_Jonas.llm;

import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class LlmResponses {

    private static final Pattern FENCED_BLOCK = Pattern.compile("```[a-zA-Z]*\\s*\\n(.*?)```", Pattern.DOTALL);

    private LlmResponses() {
    }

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

    public static Optional<String> jsonObject(String answer) {
        int start = answer == null ? -1 : answer.indexOf('{');
        int end = answer == null ? -1 : answer.lastIndexOf('}');
        return start < 0 || end <= start ? Optional.empty() : Optional.of(answer.substring(start, end + 1));
    }
}
