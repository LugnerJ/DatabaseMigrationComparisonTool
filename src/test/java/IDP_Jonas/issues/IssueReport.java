package IDP_Jonas.issues;

import IDP_Jonas.bugs.BugEvidence;
import IDP_Jonas.bugs.BugSignature;
import IDP_Jonas.bugs.StatementType;
import IDP_Jonas.bugs.Triage;

import java.util.List;
import java.util.stream.Stream;

/**
 * Title and Markdown body of the GitHub issue for one bug: summary, reproducer, the error (or catalog difference) it
 * produces, environment and signature. The body ends with one hidden marker per bug it covers, so an existing issue
 * is found again even if meta.json lost its link.
 * <p>
 * One issue can cover several signatures: a single Cedar bug often shows up in several catalog tables at once (e.g.
 * pg_constraint, key_column_usage and constraint_column_usage), and every table difference is its own signature.
 * Signatures that the reproducer produces together are reported in one issue ({@code related}).
 */
public record IssueReport(String title, String body) {

    private static final int MAX_TITLE = 120;
    /** GitHub allows 65536 characters per body; leave room for the rest of the text. */
    private static final int MAX_BLOCK = 20_000;

    public static final String MARKER_PREFIX = "<!-- bug-signature: ";

    public static String marker(String signatureId) {
        return MARKER_PREFIX + signatureId + " -->";
    }

    public static IssueReport of(BugEvidence evidence, Triage triage) {
        return of(evidence, List.of(), triage);
    }

    /**
     * @param evidence the bug the issue is filed for; for a group its {@code diff} should already hold the
     *                 differences of all signatures (see {@link BugEvidence#withDiff})
     * @param related  further signatures the same reproducer produces, covered by this issue too
     */
    public static IssueReport of(BugEvidence evidence, List<BugEvidence> related, Triage triage) {
        return new IssueReport(title(evidence, related, triage), body(evidence, related, triage));
    }

    static String title(BugEvidence evidence, List<BugEvidence> related, Triage triage) {
        if (triage != null && triage.title() != null && !triage.title().isBlank()) {
            return abbreviate(triage.title().strip());
        }
        String title = defaultTitle(evidence);
        if (!related.isEmpty()) {
            String more = "+" + related.size() + " related";
            title = title.endsWith(")") ? title.substring(0, title.length() - 1) + ", " + more + ")"
                    : title + " (" + more + ")";
        }
        return abbreviate(title);
    }

    /** A title built from the evidence alone, for verdicts by rule or without an LLM title. */
    static String defaultTitle(BugEvidence evidence) {
        String title = switch (evidence.kind()) {
            case CEDAR_FAILURE -> StatementType.of(evidence.failedStatement()) + " fails on CedarDB: "
                    + evidence.errorFirstLine();
            case POSTGRES_ONLY_FAILURE -> "CedarDB accepts " + StatementType.of(evidence.failedStatement())
                    + " that PostgreSQL rejects: " + evidence.errorFirstLine();
            case CEDAR_CRASH -> {
                // canonical: CEDAR_CRASH|CRASH|<statement type>|<container stopped / server does not respond>
                String[] parts = evidence.canonical().split("\\|", -1);
                String statementType = parts.length > 2 ? parts[2] : "a statement";
                String how = parts.length > 3 ? parts[3] : "crashes";
                yield "CedarDB crashes " + (BugSignature.AFTER_MIGRATION.equals(statementType)
                        ? "after the migration" : "on " + statementType) + " (" + how + ")";
            }
            case STATE_MISMATCH -> {
                String[] parts = evidence.canonical().split("\\|", -1);
                String table = parts.length > 1 ? parts[1] : "catalog";
                String diffKind = parts.length > 2 ? parts[2] : "";
                String columns = parts.length > 3 && !parts[3].isEmpty() ? "." + parts[3] : "";
                String last = evidence.statements().isEmpty() ? "migration"
                        : StatementType.of(evidence.statements().get(evidence.statements().size() - 1));
                yield table + columns + " differs from PostgreSQL after " + last + " (" + switch (diffKind) {
                    case "MISSING_ROWS" -> "rows missing in CedarDB";
                    case "EXTRA_ROWS" -> "extra rows in CedarDB";
                    case "VALUE_DIFF" -> "different values";
                    case "QUERY_FAILED" -> "catalog query fails";
                    default -> diffKind.toLowerCase();
                } + ")";
            }
        };
        return switch (BugSignature.Phase.of(evidence.canonical())) {
            case MIGRATION -> title;
            case ROLLBACK -> title + " [inside a rolled back transaction]";
            case SECOND_RUN -> title + " [when the script runs a second time]";
            case RESTART -> title + " [after CedarDB restarts]";
        };
    }

    static String body(BugEvidence evidence, List<BugEvidence> related, Triage triage) {
        StringBuilder body = new StringBuilder();
        if (triage != null && triage.summary() != null) {
            body.append(triage.summary().strip()).append("\n\n");
        }
        boolean restart = BugSignature.Phase.of(evidence.canonical()) == BugSignature.Phase.RESTART;
        body.append(restart && evidence.kind() == BugSignature.Kind.STATE_MISMATCH
                ? "Both PostgreSQL 16 and CedarDB run this script successfully, but after a clean restart of CedarDB "
                        + "its state is no longer the same as before the restart (PostgreSQL keeps everything)."
                : switch (evidence.kind()) {
            case CEDAR_FAILURE -> "CedarDB fails on this script, PostgreSQL 16 runs every statement successfully.";
            case POSTGRES_ONLY_FAILURE -> "PostgreSQL 16 rejects the last statement of this script, CedarDB accepts it.";
            case STATE_MISMATCH -> "Both PostgreSQL 16 and CedarDB run this script successfully, but the system "
                    + "catalog differs afterwards.";
            case CEDAR_CRASH -> "**CedarDB crashes on this script**: afterwards its container has stopped or its "
                    + "server no longer answers `SELECT 1`. PostgreSQL 16 runs every statement successfully.";
        }).append("\n\n");

        BugSignature.Phase phase = BugSignature.Phase.of(evidence.canonical());
        body.append("## Reproducer\n\n");
        switch (phase) {
            case MIGRATION -> body.append(fence("sql", evidence.reproducerSql()));
            case ROLLBACK -> body.append("Run inside one transaction that is rolled back:\n\n")
                    .append(fence("sql", "BEGIN;\n" + evidence.reproducerSql() + "ROLLBACK;\n"));
            case SECOND_RUN -> body.append("Run this script twice in a row (autocommit), the difference shows up in "
                    + "the second run:\n\n").append(fence("sql", evidence.reproducerSql()));
            case RESTART -> body.append("Run this script (autocommit), then restart CedarDB (`docker stop` + "
                    + "`docker start`, a clean shutdown) and compare the state before and after the restart:\n\n")
                    .append(fence("sql", evidence.reproducerSql()));
        }
        body.append('\n');

        switch (evidence.kind()) {
            case CEDAR_FAILURE -> body.append("## Error (CedarDB)\n\n")
                    .append(errorBlock(evidence))
                    .append("\nPostgreSQL 16: all ").append(evidence.statements().size())
                    .append(evidence.statements().size() == 1 ? " statement succeeds.\n\n" : " statements succeed.\n\n");
            case POSTGRES_ONLY_FAILURE -> body.append("## Error (PostgreSQL 16)\n\n")
                    .append(errorBlock(evidence))
                    .append("\nCedarDB: all statements succeed.\n\n");
            case CEDAR_CRASH -> body.append("## Crash (CedarDB)\n\n")
                    .append(fence("", evidence.errorMessage()))
                    .append("\nPostgreSQL 16: all ").append(evidence.statements().size())
                    .append(evidence.statements().size() == 1 ? " statement succeeds.\n\n" : " statements succeed.\n\n");
            case STATE_MISMATCH -> body.append(related.isEmpty() ? "## Catalog difference\n\n" : "## Catalog differences\n\n")
                    .append(restart ? "Both values are CedarDB's: `postgres` is the value before the restart, "
                            + "`cedar` the one after it.\n\n"
                            : "`postgres` is the expected value, `cedar` the actual one.\n\n")
                    .append(fence("", evidence.diff())).append('\n');
        }

        body.append("## Environment\n\n")
                .append("- CedarDB: ").append(evidence.cedarVersion() == null ? "`cedardb/cedardb` (latest image)"
                        : "`" + evidence.cedarVersion().strip() + "`").append('\n')
                .append("- PostgreSQL: `postgres:16-alpine`\n")
                .append("- ").append(phase.description()).append("\n\n");

        body.append("<details><summary>Detection details</summary>\n\n")
                .append("- Signature: `").append(evidence.canonical()).append("`\n")
                .append("- Bug id: `").append(evidence.signatureId()).append("`\n")
                .append("- Hit by ").append(evidence.migrations()).append(" generated migration(s)\n");
        if (!related.isEmpty()) {
            body.append("- The reproducer also produces these signatures, very likely the same bug:\n");
            for (BugEvidence other : related) {
                body.append("  - `").append(other.canonical()).append("` (`").append(other.signatureId())
                        .append("`, ").append(other.migrations()).append(" migration(s))\n");
            }
        }
        if (triage != null) {
            body.append("- Triage (").append(triage.source()).append("): ").append(triage.reason()).append('\n');
        }
        body.append("\n</details>\n\n").append(marker(evidence.signatureId())).append('\n');
        for (BugEvidence other : related) {
            body.append(marker(other.signatureId())).append('\n');
        }
        return body.toString();
    }

    private static String errorBlock(BugEvidence evidence) {
        String text = "[" + evidence.sqlState() + "] " + evidence.errorMessage().strip();
        if (evidence.failedStatement() != null) {
            int index = evidence.statements().indexOf(evidence.failedStatement());
            String which = index < 0 ? "" : " (statement " + (index + 1) + " of " + evidence.statements().size() + ")";
            text += "\n\nFailing statement" + which + ":\n" + evidence.failedStatement().strip();
        }
        return fence("", text);
    }

    /** A code block whose fence is longer than any backtick run inside the text. */
    private static String fence(String language, String text) {
        String content = text == null ? "" : text;
        if (content.length() > MAX_BLOCK) {
            content = content.substring(0, MAX_BLOCK) + "\n... (truncated)";
        }
        int longest = 0;
        int run = 0;
        for (char c : content.toCharArray()) {
            run = c == '`' ? run + 1 : 0;
            longest = Math.max(longest, run);
        }
        String ticks = "`".repeat(Math.max(3, longest + 1));
        return ticks + language + "\n" + content.stripTrailing() + "\n" + ticks + "\n";
    }

    private static String abbreviate(String title) {
        String oneLine = title.replaceAll("\\s+", " ").strip();
        return oneLine.length() <= MAX_TITLE ? oneLine : oneLine.substring(0, MAX_TITLE - 3).stripTrailing() + "...";
    }

    /** Label of every crash of CedarDB, on top of {@code cedar-crash}. */
    public static final String CRITICAL = "critical";

    /** Labels for the issue: the configured ones plus the ones for the kind of bug ({@value #CRITICAL} for crashes). */
    public static List<String> labels(List<String> configured, BugSignature.Kind kind) {
        List<String> kindLabels = switch (kind) {
            case CEDAR_FAILURE -> List.of("cedar-error");
            case POSTGRES_ONLY_FAILURE -> List.of("postgres-only-error");
            case STATE_MISMATCH -> List.of("catalog-mismatch");
            case CEDAR_CRASH -> List.of("cedar-crash", CRITICAL);
        };
        return Stream.concat(configured.stream(), kindLabels.stream())
                .filter(label -> !label.isBlank())
                .distinct()
                .toList();
    }
}
