package IDP_Jonas;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

class CrashLogTest {

    @Test
    void crashEvidenceLeavesOutTheLicense() {
        String log = String.join("\n",
                "[INFO] CedarDB init process complete.",
                "2026-12-01 17:22:29 UTC\tINFO:    License registered to someone@example.com, valid until 2027-01-12.",
                "2026-12-01 17:22:29 UTC\tLOG:     Initialized license.key=\"eyJhbGciOi...\" from environment variable",
                "2026-12-01 17:22:29 UTC\tLOG:     Listening on :::5432");

        String evidence = MigrationCompatibilityTest.lastLogLines(log);

        assertThat(evidence).contains("Listening on").contains("init process complete")
                .doesNotContain("someone@example.com").doesNotContain("eyJ");
        assertThat(evidence).startsWith("\nLast 2 lines of the container log:");
    }
}
