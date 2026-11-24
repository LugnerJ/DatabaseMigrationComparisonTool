package IDP_Jonas.issues;

import IDP_Jonas.bugs.BugEvidence;
import IDP_Jonas.bugs.BugSignature;
import IDP_Jonas.bugs.Triage;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class IssueReportTest {

    private static final BugEvidence FAILURE = new BugEvidence("cedar_failure__3f000__abc", BugSignature.Kind.CEDAR_FAILURE,
            "CEDAR_FAILURE|3F000|DROP FUNCTION|schema \"?\" does not exist",
            List.of("DROP FUNCTION IF EXISTS app_core.f(bigint)"), "3F000",
            "ERROR: schema \"app_core\" does not exist\n  Detail: at: DROP FUNCTION IF EXISTS app_core.f(bigint) *error*",
            "DROP FUNCTION IF EXISTS app_core.f(bigint)", null, "PostgreSQL 16.3 compatible CedarDB v2026-11-20", 3);

    private static final BugEvidence MISMATCH = new BugEvidence("state_mismatch__pg_attribute__x",
            BugSignature.Kind.STATE_MISMATCH, "STATE_MISMATCH|pg_attribute|VALUE_DIFF|attnotnull",
            List.of("CREATE TABLE a (id int PRIMARY KEY)", "CREATE TABLE b AS SELECT * FROM a"), null, null, null,
            "pg_attribute: 0 missing in Cedar, 0 extra in Cedar, 1 with different values\n  attnotnull: postgres=false, cedar=true",
            null, 1);

    @Test
    void bodyHasReproducerErrorAndMarker() {
        IssueReport report = IssueReport.of(FAILURE, new Triage(Triage.Verdict.BUG, Triage.SOURCE_LLM,
                "IF EXISTS must not fail", "DROP FUNCTION IF EXISTS fails if the schema is missing", "Summary."));

        assertThat(report.title()).isEqualTo("DROP FUNCTION IF EXISTS fails if the schema is missing");
        assertThat(report.body())
                .startsWith("Summary.")
                .contains("```sql\nDROP FUNCTION IF EXISTS app_core.f(bigint);\n```")
                .contains("[3F000] ERROR: schema \"app_core\" does not exist")
                .contains("Failing statement (statement 1 of 1)")
                .contains("PostgreSQL 16: all 1 statement succeeds.")
                .contains("PostgreSQL 16.3 compatible CedarDB v2026-11-20")
                .contains("Hit by 3 generated migration(s)")
                .endsWith(IssueReport.marker("cedar_failure__3f000__abc") + "\n");
    }

    @Test
    void defaultTitlesWithoutLlm() {
        Triage rule = new Triage(Triage.Verdict.BUG, Triage.SOURCE_RULE, "r", null, null);

        assertThat(IssueReport.of(FAILURE, rule).title())
                .isEqualTo("DROP FUNCTION fails on CedarDB: schema \"app_core\" does not exist");
        assertThat(IssueReport.of(MISMATCH, rule).title())
                .isEqualTo("pg_attribute.attnotnull differs from PostgreSQL after CREATE TABLE (different values)");
        assertThat(IssueReport.of(MISMATCH, rule).body()).contains("## Catalog difference").contains("cedar=true");
    }

    @Test
    void groupReportCarriesEverySignatureAndMarker() {
        BugEvidence other = new BugEvidence("state_mismatch__pg_constraint__y", BugSignature.Kind.STATE_MISMATCH,
                "STATE_MISMATCH|pg_constraint|MISSING_ROWS|", MISMATCH.statements(), null, null, null, "diff y", null, 4);
        BugEvidence combined = MISMATCH.withDiff("[a]\ndiff x\n\n[b]\ndiff y");

        IssueReport report = IssueReport.of(combined, List.of(other),
                new Triage(Triage.Verdict.BUG, Triage.SOURCE_RULE, "r", null, null));

        assertThat(report.title()).endsWith("(different values, +1 related)");
        assertThat(report.body())
                .contains("## Catalog differences")
                .contains("diff x").contains("diff y")
                .contains("`STATE_MISMATCH|pg_constraint|MISSING_ROWS|` (`state_mismatch__pg_constraint__y`, 4 migration(s))")
                .contains(IssueReport.marker("state_mismatch__pg_attribute__x"))
                .contains(IssueReport.marker("state_mismatch__pg_constraint__y"));
    }

    @Test
    void commentCarriesMarkersOfTheAddedBugs() {
        String comment = IssueReport.comment(FAILURE, List.of(), "Same cause.");

        assertThat(comment).contains("Same cause.").contains("```sql\nDROP FUNCTION IF EXISTS app_core.f(bigint);")
                .contains("[3F000]").endsWith(IssueReport.marker("cedar_failure__3f000__abc") + "\n");
    }

    @Test
    void fenceIsLongerThanBackticksInside() {
        BugEvidence withBackticks = new BugEvidence("id", BugSignature.Kind.CEDAR_FAILURE, "c",
                List.of("SELECT '```'"), "42000", "ERROR: x", "SELECT '```'", null, null, 1);

        assertThat(IssueReport.of(withBackticks, null).body()).contains("````sql\nSELECT '```';\n````");
    }

    @Test
    void labelsAddKind() {
        assertThat(IssueReport.labels(List.of("cedardb-bug", ""), BugSignature.Kind.STATE_MISMATCH))
                .containsExactly("cedardb-bug", "catalog-mismatch");
    }
}
