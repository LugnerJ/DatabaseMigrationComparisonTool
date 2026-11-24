package IDP_Jonas.bugs;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Rule-based first stage of the triage: recognizes Cedar errors that only say a PostgreSQL feature is missing (a gap
 * CedarDB knows about), so they don't become issues. Cedar words these errors in many ways ("not implemented yet",
 * "Not yet supported format pattern", "unknown function or overload", SQLSTATE 0A000, ...), so the patterns live in
 * {@value #RESOURCE} where they can be extended without code changes. Whatever no rule decides goes to the LLM.
 * <p>
 * Rules only ever say "known limitation" or "bug" for clear cases; they never guess.
 */
public final class KnownLimitations {

    public static final String RESOURCE = "known_limitations.txt";
    /** SQLSTATE feature_not_supported */
    private static final String FEATURE_NOT_SUPPORTED = "0A000";
    private static final Pattern MISSING_TYPE = Pattern.compile("(?i)\\btype \"(?:[^\"]*\\.)?([^\".]+)\" does not exist");

    /** @param rule what matched, stored in meta.json as the reason of the verdict */
    public record Match(Triage.Verdict verdict, String rule) {
    }

    private final List<Pattern> patterns;

    public KnownLimitations(List<Pattern> patterns) {
        this.patterns = List.copyOf(patterns);
    }

    /** The patterns of {@value #RESOURCE} on the test classpath. */
    public static KnownLimitations load() {
        try (InputStream in = KnownLimitations.class.getClassLoader().getResourceAsStream(RESOURCE)) {
            if (in == null) {
                throw new IllegalStateException(RESOURCE + " not found on the classpath");
            }
            return parse(new String(in.readAllBytes(), StandardCharsets.UTF_8));
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }

    /** One regex per line; blank lines and lines starting with # are ignored. */
    public static KnownLimitations parse(String text) {
        return new KnownLimitations(text.lines()
                .map(String::strip)
                .filter(line -> !line.isEmpty() && !line.startsWith("#"))
                .map(line -> Pattern.compile(line, Pattern.CASE_INSENSITIVE))
                .toList());
    }

    /**
     * @param kind          kind of the bug; only Cedar failures can be known limitations
     * @param sqlState      SQLSTATE of Cedar's error
     * @param errorMessage  Cedar's error message (only the first line is matched, the rest is context like "at: ...")
     * @param reproducerSql the reproducer, to tell a missing built-in type from a type the reproducer creates
     * @return empty if no rule decides, then the LLM has to
     */
    public Optional<Match> classify(BugSignature.Kind kind, String sqlState, String errorMessage, String reproducerSql) {
        if (kind != BugSignature.Kind.CEDAR_FAILURE) {
            return Optional.empty();
        }
        if (FEATURE_NOT_SUPPORTED.equalsIgnoreCase(sqlState)) {
            return Optional.of(new Match(Triage.Verdict.KNOWN_LIMITATION, "SQLSTATE 0A000 (feature_not_supported)"));
        }
        String firstLine = firstLine(errorMessage);
        for (Pattern pattern : patterns) {
            if (pattern.matcher(firstLine).find()) {
                return Optional.of(new Match(Triage.Verdict.KNOWN_LIMITATION, "error matches /" + pattern.pattern() + "/"));
            }
        }
        Matcher missingType = MISSING_TYPE.matcher(firstLine);
        if (missingType.find() && !createsType(reproducerSql, missingType.group(1))) {
            return Optional.of(new Match(Triage.Verdict.KNOWN_LIMITATION,
                    "PostgreSQL built-in type \"" + missingType.group(1) + "\" does not exist in Cedar"));
        }
        if (sqlState != null && sqlState.toUpperCase().startsWith("XX")) {
            // internal error / data corrupted / index corrupted, without saying a feature is missing
            return Optional.of(new Match(Triage.Verdict.BUG, "SQLSTATE " + sqlState + " (internal error)"));
        }
        return Optional.empty();
    }

    private static boolean createsType(String sql, String typeName) {
        if (sql == null) {
            return false;
        }
        return Pattern.compile("(?i)\\bCREATE\\s+(?:TYPE|DOMAIN)\\s+(?:\"?\\w+\"?\\.)?\"?" + Pattern.quote(typeName) + "\"?\\b")
                .matcher(sql).find();
    }

    private static String firstLine(String message) {
        if (message == null) {
            return "";
        }
        return message.lines().map(String::strip).filter(line -> !line.isEmpty()).findFirst().orElse("");
    }
}
