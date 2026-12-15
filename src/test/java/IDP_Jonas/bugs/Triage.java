package IDP_Jonas.bugs;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * @param source  {@link #SOURCE_RULE}, {@link #SOURCE_LLM} or {@link #SOURCE_MANUAL}; a manual verdict is never
 *                overwritten by a later triage
 * @param title   suggested issue title, may be null (the issue report then builds one)
 * @param summary one or two sentences for the issue, may be null
 */
public record Triage(Verdict verdict, String source, String reason, String title, String summary) {

    public enum Verdict {
        BUG,
        KNOWN_LIMITATION,
        /** Could not decide; no issue unless {@code -DbugRegistry.issueUnsure=true}. */
        UNSURE
    }

    public static final String SOURCE_RULE = "rule";
    public static final String SOURCE_LLM = "llm";
    public static final String SOURCE_MANUAL = "manual";

    public static final String LLM_CALL_FAILED = "LLM call failed: ";

    public boolean isManual() {
        return SOURCE_MANUAL.equals(source);
    }

    public boolean isLlmFailure() {
        return SOURCE_LLM.equals(source) && reason != null && reason.startsWith(LLM_CALL_FAILED);
    }

    public Map<String, Object> toMeta() {
        Map<String, Object> meta = new LinkedHashMap<>();
        meta.put("verdict", verdict.name());
        meta.put("source", source);
        meta.put("reason", reason);
        if (title != null) {
            meta.put("title", title);
        }
        if (summary != null) {
            meta.put("summary", summary);
        }
        return meta;
    }
}
