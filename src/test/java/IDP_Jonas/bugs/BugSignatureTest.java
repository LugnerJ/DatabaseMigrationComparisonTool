package IDP_Jonas.bugs;

import IDP_Jonas.execution.MigrationResult;
import IDP_Jonas.state.StateDiff;
import org.junit.jupiter.api.Test;

import java.sql.SQLException;
import java.util.List;
import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;

class BugSignatureTest {

    private static final MigrationResult SUCCESS = new MigrationResult(List.of("SELECT 1"), -1, null);

    private static MigrationResult failure(String statement, String message, String sqlState) {
        return new MigrationResult(List.of("SELECT 1", statement), 1, new SQLException(message, sqlState));
    }

    @Test
    void missingCedarLicenseIsNotABug() {
        MigrationResult cedar = failure("GRANT SELECT ON t TO r",
                "ERROR: \"GRANT\" requires an enterprise license to be executed. See: https://cedardb.com", "0A000");
        assertThat(BugSignature.detect(SUCCESS, cedar, StateDiff.EMPTY)).isEmpty();
    }

    @Test
    void notImplementedFeatureInCedarIsNotABug() {
        for (String message : List.of("ERROR: generated columns not implemented yet",
                "ERROR: gin index method not yet implemented",
                "ERROR: DO has not been implemented",
                "ERROR: partial indexes are not yet been implemented")) {
            MigrationResult cedar = failure("CREATE INDEX i ON t (a)", message, "0A000");
            assertThat(BugSignature.isNotImplemented(cedar)).as(message).isTrue();
            assertThat(BugSignature.detect(SUCCESS, cedar, StateDiff.EMPTY)).as(message).isEmpty();
        }
        MigrationResult unsupported = failure("CREATE INDEX i ON t USING gin (a)",
                "ERROR: index method \"gin\" not supported", "0A000");
        assertThat(BugSignature.isNotImplemented(unsupported)).isFalse();
        assertThat(BugSignature.isNotImplementedMessage("unimplemented feature")).isFalse();
    }

    @Test
    void normalizesNamesAndNumbers() {
        assertThat(BugSignature.normalizeMessage("ERROR: relation \"public.orders\" does not exist\n  Position: 15"))
                .isEqualTo("relation \"?\" does not exist");
        assertThat(BugSignature.normalizeMessage("ERROR: value too long for type character varying(100)"))
                .isEqualTo("value too long for type character varying(?)");
        assertThat(BugSignature.normalizeMessage("invalid input value for enum mood: 'meh'"))
                .isEqualTo("invalid input value for enum mood: '?'");
    }

    @Test
    void sameBugInDifferentMigrationsHasSameSignature() {
        BugSignature first = BugSignature.cedarFailure(failure(
                "CREATE INDEX idx_a ON orders USING gin (tags)", "ERROR: index method \"gin\" not supported (line 1)", "0A000"));
        BugSignature second = BugSignature.cedarFailure(failure(
                "create unique index other ON customers USING gin (x)", "ERROR: index method \"gin\" not supported (line 7)", "0A000"));

        assertThat(first).isEqualTo(second);
        assertThat(first.id()).isEqualTo(second.id())
                .startsWith("cedar_failure__0a000__create_index__index_method_not_supported_line")
                .matches("[a-z0-9_]+__[0-9a-f]{8}");
    }

    @Test
    void differentStatementTypeIsDifferentBug() {
        BugSignature index = BugSignature.cedarFailure(failure("CREATE INDEX i ON t (a)", "boom", "XX000"));
        BugSignature table = BugSignature.cedarFailure(failure("CREATE TABLE t (a int)", "boom", "XX000"));
        assertThat(index.id()).isNotEqualTo(table.id());
    }

    @Test
    void detectDistinguishesFailureDirections() {
        MigrationResult failed = failure("CREATE TABLE t (a int)", "boom", "XX000");

        assertThat(BugSignature.detect(SUCCESS, failed, StateDiff.EMPTY))
                .extracting(BugSignature::kind).containsExactly(BugSignature.Kind.CEDAR_FAILURE);
        assertThat(BugSignature.detect(failed, SUCCESS, StateDiff.EMPTY))
                .extracting(BugSignature::kind).containsExactly(BugSignature.Kind.POSTGRES_ONLY_FAILURE);
        assertThat(BugSignature.detect(failed, failed, StateDiff.EMPTY)).isEmpty();
        assertThat(BugSignature.detect(SUCCESS, SUCCESS, StateDiff.EMPTY)).isEmpty();
        assertThat(BugSignature.detect(SUCCESS, failed, StateDiff.EMPTY).get(0).id())
                .isNotEqualTo(BugSignature.detect(failed, SUCCESS, StateDiff.EMPTY).get(0).id());
    }

    @Test
    void onlyMissingAndExtraRowsWithoutColumnAreGeneric() {
        assertThat(BugSignature.mismatch("pg_constraint", StateDiff.DiffKind.MISSING_ROWS, List.of()).isGeneric()).isTrue();
        assertThat(BugSignature.mismatch("pg_constraint", StateDiff.DiffKind.EXTRA_ROWS, List.of()).isGeneric()).isTrue();
        assertThat(BugSignature.mismatch("pg_attribute", StateDiff.DiffKind.VALUE_DIFF, List.of("attnotnull")).isGeneric())
                .isFalse();
        assertThat(BugSignature.mismatch("infoSchemaColumns", StateDiff.DiffKind.QUERY_FAILED, List.of("cedar: boom"))
                .isGeneric()).isFalse();
        assertThat(BugSignature.cedarFailure(failure("CREATE TABLE t (a int)", "boom", "XX000")).isGeneric()).isFalse();
        assertThat(BugSignature.cedarCrash(SUCCESS, "container stopped").isGeneric()).isFalse();
    }

    @Test
    void mismatchSignaturesFromDiff() {
        StateDiff diff = StateDiff.compute(
                Map.of("pg_attribute", List.of(
                        Map.of("relname", "t", "attnum", 1, "attnotnull", true),
                        Map.of("relname", "t", "attnum", 2, "attnotnull", true))),
                Map.of("pg_attribute", List.of(
                        Map.of("relname", "t", "attnum", 1, "attnotnull", false))),
                table -> List.of("relname", "attnum"));

        assertThat(BugSignature.detect(SUCCESS, SUCCESS, diff)).containsExactly(
                BugSignature.mismatch("pg_attribute", StateDiff.DiffKind.MISSING_ROWS, List.of()),
                BugSignature.mismatch("pg_attribute", StateDiff.DiffKind.VALUE_DIFF, List.of("attnotnull")));
        assertThat(BugSignature.mismatch("pg_attribute", StateDiff.DiffKind.VALUE_DIFF, List.of("attnotnull")).id())
                .startsWith("state_mismatch__pg_attribute__value_diff__attnotnull__");
    }

    @Test
    void oneSignaturePerDifferingColumnEvenWhenColumnsDifferTogether() {
        StateDiff diff = StateDiff.compute(
                Map.of("pg_attribute", List.of(
                        Map.of("relname", "t", "attnum", 1, "attnotnull", true, "atthasdef", false),
                        Map.of("relname", "t", "attnum", 2, "attnotnull", true, "atthasdef", true))),
                Map.of("pg_attribute", List.of(
                        Map.of("relname", "t", "attnum", 1, "attnotnull", false, "atthasdef", false),
                        Map.of("relname", "t", "attnum", 2, "attnotnull", false, "atthasdef", false))),
                table -> List.of("relname", "attnum"));

        List<BugSignature> signatures = BugSignature.detect(SUCCESS, SUCCESS, diff);
        assertThat(signatures).containsExactly(
                BugSignature.mismatch("pg_attribute", StateDiff.DiffKind.VALUE_DIFF, List.of("atthasdef")),
                BugSignature.mismatch("pg_attribute", StateDiff.DiffKind.VALUE_DIFF, List.of("attnotnull")));

        String atthasdefEvidence = signatures.get(0).evidence(diff);
        assertThat(atthasdefEvidence).contains("0 missing in Cedar, 0 extra in Cedar, 1 with different values");
        assertThat(signatures.get(1).evidence(diff)).contains("2 with different values");
    }

    @Test
    void failedCatalogQueryGetsItsOwnSignaturePerError() {
        StateDiff diff = StateDiff.compute(
                Map.of("infoSchemaColumns", List.of()), Map.of(),
                Map.of(), Map.of("infoSchemaColumns",
                        "ERROR: invalid number format for integer: no digits found in \"INTERVAL\""),
                table -> List.of());

        List<BugSignature> signatures = BugSignature.detect(SUCCESS, SUCCESS, diff);

        assertThat(signatures).containsExactly(BugSignature.mismatch("infoSchemaColumns",
                StateDiff.DiffKind.QUERY_FAILED,
                List.of("cedar: invalid number format for integer: no digits found in \"?\"")));
        assertThat(signatures.get(0).canonical()).isEqualTo("STATE_MISMATCH|infoSchemaColumns|QUERY_FAILED|"
                + "cedar: invalid number format for integer: no digits found in \"?\"");
        assertThat(signatures.get(0).evidence(diff)).contains("query failed in cedar");
    }

    @Test
    void phaseIsPartOfTheSignature() {
        BugSignature failure = BugSignature.cedarFailure(failure("CREATE INDEX i ON t (a)", "ERROR: boom", "XX000"));
        BugSignature inTransaction = failure.inPhase(BugSignature.Phase.ROLLBACK);
        assertThat(inTransaction.canonical()).isEqualTo("CEDAR_FAILURE|XX000|IN TRANSACTION: CREATE INDEX|boom");
        assertThat(inTransaction.id()).isNotEqualTo(failure.id());
        assertThat(inTransaction.phase()).isEqualTo(BugSignature.Phase.ROLLBACK);
        assertThat(failure.phase()).isEqualTo(BugSignature.Phase.MIGRATION);

        BugSignature mismatch = BugSignature.mismatch("pg_class", StateDiff.DiffKind.EXTRA_ROWS, List.of())
                .inPhase(BugSignature.Phase.SECOND_RUN);
        assertThat(mismatch.canonical()).isEqualTo("STATE_MISMATCH|secondRun:pg_class|EXTRA_ROWS|");
        assertThat(BugSignature.Phase.of(mismatch.canonical())).isEqualTo(BugSignature.Phase.SECOND_RUN);
        assertThat(BugSignature.Phase.of("CEDAR_CRASH|CRASH|IN TRANSACTION: ALTER TABLE ADD COLUMN|container stopped"))
                .isEqualTo(BugSignature.Phase.ROLLBACK);
    }

    @Test
    void evidenceOfAPhaseSignatureIsFoundInThePrefixedDiff() {
        StateDiff diff = StateDiff.compute(Map.of("pg_class", List.of(Map.of("relname", "t"))), Map.of(),
                table -> List.of()).withTablePrefix("rollback:");
        BugSignature signature = BugSignature.mismatch("pg_class", StateDiff.DiffKind.MISSING_ROWS, List.of())
                .inPhase(BugSignature.Phase.ROLLBACK);
        assertThat(signature.evidence(diff)).startsWith("rollback:pg_class: 1 missing in Cedar");
    }
}
