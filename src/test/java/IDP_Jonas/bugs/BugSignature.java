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

    /** SQLSTATE field of a {@link Kind#CEDAR_CRASH}: the connection's error differs with the timing of the crash. */
    public static final String CRASH_STATE = "CRASH";
    /** Statement type of a crash after every statement succeeded, e.g. during the catalog snapshot. */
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

    /**
     * @param cedarResult the migration on Cedar: the failed statement is the one Cedar died at; if it succeeded, Cedar
     *                    died afterwards
     * @param crashKind   e.g. {@link Detection.Crash#CONTAINER_STOPPED}
     */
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

    /** The part of {@code diff} that belongs to this (state mismatch) signature, as human-readable evidence. */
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

    /**
     * All bug signatures for one migration. Empty if both databases behave the same, and also if both fail
     * (the migration itself is invalid then).
     */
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

    /**
     * Cedar without MY_LICENSE_KEY rejects GRANT, REVOKE, ... with "requires an enterprise license". That is a
     * limitation of the test setup, not a bug.
     */
    public static boolean isLicenseLimitation(MigrationResult cedar) {
        return !cedar.isSuccessful() && cedar.errorMessage() != null
                && cedar.errorMessage().contains(LICENSE_ERROR);
    }

    /**
     * Cedar reports a feature it does not implement yet ("generated columns not implemented yet", "gin index method
     * not yet implemented", ...). That is a known gap, not a bug, so it gets no signature and no reproducer.
     */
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

    /** Full identity of the signature; equal canonical strings mean the same bug. */
    public String canonical() {
        if (kind == Kind.STATE_MISMATCH) {
            return String.join("|", kind.name(), table, diffKind.name(), String.join(",", columns));
        }
        return String.join("|", kind.name(), sqlState, statementType, messagePattern);
    }

    /** Readable, file-system safe id, unique through a hash of {@link #canonical()}. */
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
