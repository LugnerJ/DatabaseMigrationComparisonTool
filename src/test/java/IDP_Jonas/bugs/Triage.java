package IDP_Jonas.bugs;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Verdict whether a registered divergence is a real CedarDB bug. Stored under {@code triage} in meta.json.
 *
 * @param source  {@link #SOURCE_RULE}, {@link #SOURCE_LLM} or {@link #SOURCE_MANUAL}; a manual verdict is never
 *                overwritten by a later triage
 * @param reason  why, e.g. the rule that matched or the LLM's explanation
 * @param title   suggested issue title, may be null (the issue report then builds one)
 * @param summary one or two sentences for the issue, may be null
 */
public record Triage(Verdict verdict, String source, String reason, String title, String summary) {

    public enum Verdict {
        /** A real bug: an issue is created. */
        BUG,
        /** CedarDB rejects a feature it does not support (yet) and says so; no issue. */
        KNOWN_LIMITATION,
        /** Could not decide; no issue unless {@code -DbugRegistry.issueUnsure=true}. */
        UNSURE
    }

    public static final String SOURCE_RULE = "rule";
    public static final String SOURCE_LLM = "llm";
    public static final String SOURCE_MANUAL = "manual";

    /** Prefix of the reason when the LLM could not be asked at all. */
    public static final String LLM_CALL_FAILED = "LLM call failed: ";

    public boolean isManual() {
        return SOURCE_MANUAL.equals(source);
    }

    /**
     * The LLM could not be asked (e.g. its CLI is broken or the API is down): no verdict, so the bug is triaged again
     * on the next run instead of keeping this UNSURE.
     */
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
