package IDP_Jonas.bugs;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;

class KnownLimitationsTest {

    private static final KnownLimitations RULES = KnownLimitations.load();

    /** Messages Cedar actually produced (see bug_registry/execution_failures), worded in many different ways. */
    @ParameterizedTest
    @CsvSource(delimiter = '|', value = {
            "0A000|ERROR: connection limits not supported",
            "0A000|ERROR: Not yet supported format pattern: YYYYMMDDHH24MISS*error: US*",
            "0A000|ERROR: User provided literals are not yet supported: YYYYMMDD*error*_HH24MISS",
            "42601|ERROR: subqueries are not supported in the current context",
            "42809|ERROR: ALTER TABLE \"v\" on relation of type \"view\" not supported",
            "42883|ERROR: unknown function or overload jsonb_typeof(jsonb)",
            "42883|ERROR: unsupported argument types (bigint, unknown) in call to to_char",
            "42704|ERROR: language \"plpgsql\" does not exist",
            "42P01|ERROR: relation \"pg_stat_bgwriter\" does not exist",
            "42704|ERROR: type \"timetz\" does not exist",
            "XX000|ERROR: generated columns not implemented yet",
            "XX000|ERROR: internal error: unexpected operator state",
    })
    void knownLimitations(String sqlState, String message) {
        Optional<KnownLimitations.Match> match = RULES.classify(BugSignature.Kind.CEDAR_FAILURE, sqlState,
                message + "\n  Detail: at: ...", "SELECT 1");

        if (message.contains("internal error")) {
            assertThat(match).get().extracting(KnownLimitations.Match::verdict).isEqualTo(Triage.Verdict.BUG);
        } else {
            assertThat(match).get().extracting(KnownLimitations.Match::verdict)
                    .isEqualTo(Triage.Verdict.KNOWN_LIMITATION);
        }
    }

    /** Real bugs, or limitations phrased as rules: no rule may claim these, the LLM decides. */
    @ParameterizedTest
    @CsvSource(delimiter = '|', value = {
            "3F000|ERROR: schema \"app_core\" does not exist",
            "42P07|ERROR: relation \"fk_project\" already exists",
            "42P01|ERROR: relation \"orders\" does not exist",
            "0LP01|ERROR: invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER",
            "2BP01|ERROR: cannot add column to table \"products\" because other objects depend on it",
            "42804|ERROR: argument of OFFSET must be a constant",
    })
    void undecided(String sqlState, String message) {
        assertThat(RULES.classify(BugSignature.Kind.CEDAR_FAILURE, sqlState, message, "SELECT 1")).isEmpty();
    }

    @Test
    void onlyTheFirstLineOfTheMessageCounts() {
        // the "at:" context quotes the SQL, which may contain anything
        assertThat(RULES.classify(BugSignature.Kind.CEDAR_FAILURE, "42P07",
                "ERROR: relation \"x\" already exists\n  Detail: at: -- not supported yet", "")).isEmpty();
    }

    @Test
    void typeCreatedByTheReproducerIsNotABuiltInType() {
        String sql = "CREATE TYPE public.mood AS ENUM ('a');\nCREATE TABLE t (m mood);";

        assertThat(RULES.classify(BugSignature.Kind.CEDAR_FAILURE, "42704", "ERROR: type \"mood\" does not exist", sql))
                .isEmpty();
    }

    @Test
    void stateMismatchesAreNeverDecidedByRules() {
        assertThat(RULES.classify(BugSignature.Kind.STATE_MISMATCH, null, null, "")).isEmpty();
        assertThat(RULES.classify(BugSignature.Kind.POSTGRES_ONLY_FAILURE, "0A000", "ERROR: not supported", ""))
                .isEmpty();
    }

    @Test
    void parseIgnoresCommentsAndBlankLines() {
        KnownLimitations rules = KnownLimitations.parse("# comment\n\n  foo bar  \n");

        assertThat(rules.classify(BugSignature.Kind.CEDAR_FAILURE, "42000", "ERROR: FOO BAR here", "")).isPresent();
        assertThat(rules.classify(BugSignature.Kind.CEDAR_FAILURE, "42000", "ERROR: comment", "")).isEmpty();
    }
}
