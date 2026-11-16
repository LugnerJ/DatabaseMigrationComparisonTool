package IDP_Jonas.llm;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class LlmResponsesTest {

    @Test
    void stripsFences() {
        assertThat(LlmResponses.extractSql("```sql\nSELECT 1;\n```")).isEqualTo("SELECT 1;");
        assertThat(LlmResponses.extractSql("```\nSELECT 1;\n```")).isEqualTo("SELECT 1;");
        assertThat(LlmResponses.extractSql("  SELECT 1;  ")).isEqualTo("SELECT 1;");
    }

    @Test
    void takesTheBlockAfterAnExplanation() {
        assertThat(LlmResponses.extractSql("Here is the smaller one:\n```sql\nCREATE TABLE t ();\n```\nDone."))
                .isEqualTo("CREATE TABLE t ();");
    }
}
