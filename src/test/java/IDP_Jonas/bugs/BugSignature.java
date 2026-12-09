package IDP_Jonas.bugs;

import IDP_Jonas.execution.MigrationResult;
import IDP_Jonas.state.StateDiff;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HexFormat;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.TreeSet;
import java.util.regex.Pattern;

/**
 * Decides what counts as "the same bug": two migrations with equal signatures are assumed to hit the same bug,
 * so only one of them needs a reproducer.
 *
 * <ul>
 *     <li>{@link Kind#CEDAR_FAILURE}: Cedar fails, Postgres succeeds. SQLSTATE + normalized message + statement type.</li>
 *     <li>{@link Kind#POSTGRES_ONLY_FAILURE}: Postgres fails, Cedar succeeds. Same fields, taken from Postgres' error.</li>
 *     <li>{@link Kind#CEDAR_CRASH}: Cedar's container stopped or its server stopped responding. How it died + the type
 *     of the statement it died at; the error the connection reported is only evidence, it differs with the timing.</li>
 *     <li>{@link Kind#STATE_MISMATCH}: both succeed but the catalog delta differs. System table + diff kind + columns;
 *     for {@link StateDiff.DiffKind#QUERY_FAILED} the "column" is the database and the normalized error instead.</li>
 * </ul>
 */
public record BugSignature(Kind kind,
                           String sqlState,
                           String messagePattern,
                           String statementType,
                           String table,
                           StateDiff.DiffKind diffKind,
                           List<String> columns) {

    public enum Kind { CEDAR_FAILURE, POSTGRES_ONLY_FAILURE, STATE_MISMATCH, CEDAR_CRASH }

    /**
     * The run of the migration in which a divergence showed up. Each run is checked on its own, and the run is part
     * of the signature: the statement type of a failure or crash, or the table of a state mismatch, starts with the
     * phase's prefix (e.g. {@code IN TRANSACTION: CREATE INDEX} or {@code rollback:pg_class}).
     */
    public enum Phase {
        MIGRATION("", "", "Each statement runs in autocommit mode on a fresh database."),
        /**
         * Before the real run: the whole migration inside {@code BEGIN ... ROLLBACK}. Afterwards the database must be
         * exactly as before. Only migrations without their own transaction control and without statements that can't
         * run in a transaction block.
         */
        ROLLBACK("IN TRANSACTION: ", "rollback:",
                "The whole script runs in one transaction (`BEGIN` ... `ROLLBACK`) on a fresh database; afterwards the "
                        + "database must be exactly as before."),
        /** After the real run: the same migration once more, every statement in autocommit mode. */
        SECOND_RUN("SECOND RUN: ", "secondRun:",
                "The script runs twice in a row in autocommit mode on a fresh database; the difference shows up in "
                        + "the second run."),
        /**
         * After the real run: CedarDB is shut down cleanly and started again with its data. Afterwards its state must
         * be exactly as before the restart, as in PostgreSQL. Compared on Cedar alone.
         */
        RESTART("AFTER RESTART: ", "restart:",
                "The script runs in autocommit mode on a fresh database, then CedarDB is shut down cleanly and "
                        + "started again (`docker stop` + `docker start`); afterwards the database must be exactly as "
                        + "before the restart.");

        private final String statementPrefix;
        private final String tablePrefix;
        private final String description;

        Phase(String statementPrefix, String tablePrefix, String description) {
            this.statementPrefix = statementPrefix;
            this.tablePrefix = tablePrefix;
            this.description = description;
        }

        public String statementPrefix() {
            return statementPrefix;
        }

        public String tablePrefix() {
            return tablePrefix;
        }

        public String description() {
            return description;
        }

        public static Phase of(String canonical) {
            String[] parts = canonical == null ? new String[0] : canonical.split("\\|", -1);
            boolean mismatch = parts.length > 0 && Kind.STATE_MISMATCH.name().equals(parts[0]);
            String field = mismatch ? (parts.length > 1 ? parts[1] : "") : (parts.length > 2 ? parts[2] : "");
            for (Phase phase : values()) {
                String prefix = mismatch ? phase.tablePrefix : phase.statementPrefix;
                if (!prefix.isEmpty() && field.startsWith(prefix)) {
                    return phase;
                }
            }
            return MIGRATION;
        }
    }

    /** SQLSTATE field of a {@link Kind#CEDAR_CRASH}: the connection's error differs with the timing of the crash. */
    public static final String CRASH_STATE = "CRASH";
    public static final String AFTER_MIGRATION = "after the migration";

    private static final String LICENSE_ERROR = "requires an enterprise license";
    /** "not implemented yet", "not yet implemented", "has not been implemented", "is not yet implemented", ... */
    private static final Pattern NOT_IMPLEMENTED =
            Pattern.compile("(?i)\\bnot\\s+(?:yet\\s+)?(?:been\\s+)?implemented\\b");
    private static final int MAX_SLUG_LENGTH = 100;
    private static final int MAX_SLUG_PART_LENGTH = 40;

    private static final Pattern ERROR_PREFIX = Pattern.compile("^(?i)(ERROR|FATAL|WARNING):\\s*");
    private static final Pattern DOUBLE_QUOTED = Pattern.compile("\"[^\"]*\"");
    private static final Pattern SINGLE_QUOTED = Pattern.compile("'[^']*'");
    private static final Pattern NUMBER = Pattern.compile("\\b\\d+(?:\\.\\d+)?\\b");
    private static final Pattern WHITESPACE = Pattern.compile("\\s+");

    public BugSignature {
        Objects.requireNonNull(kind);
        columns = columns == null ? List.of() : List.copyOf(new TreeSet<>(columns));
    }

    public static BugSignature cedarFailure(MigrationResult cedarResult) {
        return failure(Kind.CEDAR_FAILURE, cedarResult);
    }

    public static BugSignature cedarCrash(MigrationResult cedarResult, String crashKind) {
        String statementType = cedarResult.isSuccessful() ? AFTER_MIGRATION : StatementType.of(cedarResult.failedStatement());
        return new BugSignature(Kind.CEDAR_CRASH, CRASH_STATE, crashKind, statementType, null, null, List.of());
    }

    public static BugSignature postgresOnlyFailure(MigrationResult postgresResult) {
        return failure(Kind.POSTGRES_ONLY_FAILURE, postgresResult);
    }

    private static BugSignature failure(Kind kind, MigrationResult result) {
        if (result.isSuccessful()) {
            throw new IllegalArgumentException("Migration did not fail");
        }
        return new BugSignature(kind,
                Objects.toString(result.sqlState(), "?????"),
                normalizeMessage(result.errorMessage()),
                StatementType.of(result.failedStatement()),
                null, null, List.of());
    }

    public static BugSignature mismatch(String table, StateDiff.DiffKind diffKind, Collection<String> columns) {
        return new BugSignature(Kind.STATE_MISMATCH, null, null, null, table, diffKind, List.copyOf(columns));
    }

    public BugSignature inPhase(Phase phase) {
        if (phase == Phase.MIGRATION) {
            return this;
        }
        if (kind == Kind.STATE_MISMATCH) {
            return new BugSignature(kind, sqlState, messagePattern, statementType, phase.tablePrefix() + table,
                    diffKind, columns);
        }
        return new BugSignature(kind, sqlState, messagePattern, phase.statementPrefix() + statementType, table,
                diffKind, columns);
    }

    public Phase phase() {
        return Phase.of(canonical());
    }

    /**
     * One signature per type of mismatch: per differing table, one for missing rows, one for extra rows and one per
     * differing column. A table can therefore yield several signatures, but a column that differs in many rows (or
     * together with other columns) is still a single signature, so every mismatch type gets exactly one reproducer.
     */
    public static List<BugSignature> fromDiff(StateDiff diff) {
        List<BugSignature> signatures = new ArrayList<>();
        for (StateDiff.TableDiff tableDiff : diff.tables()) {
            if (tableDiff.queryFailure() != null) {
                // "cedar: ERROR: ..." -> "cedar: <normalized error>"
                String[] databaseAndError = tableDiff.queryFailure().split(": ", 2);
                String failure = databaseAndError.length < 2 ? normalizeMessage(tableDiff.queryFailure())
                        : databaseAndError[0] + ": " + normalizeMessage(databaseAndError[1]);
                signatures.add(mismatch(tableDiff.table(), StateDiff.DiffKind.QUERY_FAILED, List.of(failure)));
                continue;
            }
            if (!tableDiff.missingRows().isEmpty()) {
                signatures.add(mismatch(tableDiff.table(), StateDiff.DiffKind.MISSING_ROWS, List.of()));
            }
            if (!tableDiff.extraRows().isEmpty()) {
                signatures.add(mismatch(tableDiff.table(), StateDiff.DiffKind.EXTRA_ROWS, List.of()));
            }
            for (String column : tableDiff.valueDiffColumns()) {
                signatures.add(mismatch(tableDiff.table(), StateDiff.DiffKind.VALUE_DIFF, List.of(column)));
            }
        }
        return signatures;
    }

    public String evidence(StateDiff diff) {
        if (kind != Kind.STATE_MISMATCH) {
            throw new IllegalStateException("Only state mismatches have diff evidence");
        }
        return diff.tables().stream()
                .filter(tableDiff -> tableDiff.table().equals(table))
                .map(tableDiff -> tableDiff.only(diffKind, columns.isEmpty() ? null : columns.get(0)).describe())
                .findFirst()
                .orElse(diff.describe());
    }

    // empty if both behave the same, or if both fail (then the migration itself is broken)
    public static List<BugSignature> detect(MigrationResult postgres, MigrationResult cedar, StateDiff diff) {
        if (isLicenseLimitation(cedar) || isNotImplemented(cedar)) {
            return List.of();
        }
        if (postgres.isSuccessful() && !cedar.isSuccessful()) {
            return List.of(cedarFailure(cedar));
        }
        if (!postgres.isSuccessful() && cedar.isSuccessful()) {
            return List.of(postgresOnlyFailure(postgres));
        }
        if (postgres.isSuccessful()) {
            return fromDiff(diff);
        }
        return List.of();
    }

    /**
     * Missing or extra rows of a system table, without a column. Many different bugs produce such a signature (every
     * bug that loses or renames a constraint gives {@code pg_constraint / MISSING_ROWS}), so two bugs sharing it may
     * well have different causes.
     */
    public boolean isGeneric() {
        return kind == Kind.STATE_MISMATCH
                && (diffKind == StateDiff.DiffKind.MISSING_ROWS || diffKind == StateDiff.DiffKind.EXTRA_ROWS);
    }

    // without MY_LICENSE_KEY Cedar rejects GRANT/REVOKE etc. with "requires an enterprise license"
    public static boolean isLicenseLimitation(MigrationResult cedar) {
        return !cedar.isSuccessful() && cedar.errorMessage() != null
                && cedar.errorMessage().contains(LICENSE_ERROR);
    }

    public static boolean isNotImplemented(MigrationResult cedar) {
        return !cedar.isSuccessful() && isNotImplementedMessage(cedar.errorMessage());
    }

    public static boolean isNotImplementedMessage(String message) {
        return message != null && NOT_IMPLEMENTED.matcher(message).find();
    }

    /**
     * First line of the error without the "ERROR:" prefix; quoted names, literals and numbers replaced by {@code ?}.
     * e.g. {@code relation "public.orders" does not exist} -> {@code relation "?" does not exist}
     */
    public static String normalizeMessage(String message) {
        if (message == null) {
            return "";
        }
        String firstLine = message.lines().map(String::strip).filter(line -> !line.isEmpty()).findFirst().orElse("");
        String normalized = ERROR_PREFIX.matcher(firstLine).replaceFirst("");
        normalized = DOUBLE_QUOTED.matcher(normalized).replaceAll("\"?\"");
        normalized = SINGLE_QUOTED.matcher(normalized).replaceAll("'?'");
        normalized = NUMBER.matcher(normalized).replaceAll("?");
        return WHITESPACE.matcher(normalized).replaceAll(" ").strip();
    }

    public String canonical() {
        if (kind == Kind.STATE_MISMATCH) {
            return String.join("|", kind.name(), table, diffKind.name(), String.join(",", columns));
        }
        return String.join("|", kind.name(), sqlState, statementType, messagePattern);
    }

    // readable and file-system safe, the hash keeps it unique
    public String id() {
        List<String> parts = new ArrayList<>();
        parts.add(kind.name());
        if (kind == Kind.STATE_MISMATCH) {
            parts.add(table);
            parts.add(diffKind.name());
            if (!columns.isEmpty()) {
                parts.add(String.join("_", columns));
            }
        } else {
            parts.add(sqlState);
            parts.add(statementType);
            parts.add(messagePattern);
        }
        StringBuilder slug = new StringBuilder();
        for (String part : parts) {
            String partSlug = slugify(part);
            if (partSlug.length() > MAX_SLUG_PART_LENGTH) {
                partSlug = partSlug.substring(0, MAX_SLUG_PART_LENGTH).replaceAll("_+$", "");
            }
            if (partSlug.isEmpty() || slug.length() + partSlug.length() + 2 > MAX_SLUG_LENGTH) {
                continue;
            }
            if (!slug.isEmpty()) {
                slug.append("__");
            }
            slug.append(partSlug);
        }
        return slug + "__" + sha256(canonical()).substring(0, 8);
    }

    public String describe() {
        if (kind == Kind.STATE_MISMATCH) {
            return table + " / " + diffKind + (columns.isEmpty() ? "" : " / " + columns);
        }
        return kind + " [" + sqlState + "] " + statementType + ": " + messagePattern;
    }

    private static String slugify(String text) {
        return text.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9]+", "_").replaceAll("^_+|_+$", "");
    }

    private static String sha256(String text) {
        try {
            byte[] hash = MessageDigest.getInstance("SHA-256").digest(text.getBytes(StandardCharsets.UTF_8));
            return HexFormat.of().formatHex(hash);
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }
}
