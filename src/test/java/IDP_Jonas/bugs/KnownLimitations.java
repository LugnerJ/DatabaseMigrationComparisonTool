package IDP_Jonas.bugs;

import IDP_Jonas.Texts;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class KnownLimitations {

    public static final String RESOURCE = "known_limitations.txt";
    private static final String FEATURE_NOT_SUPPORTED = "0A000";
    private static final Pattern MISSING_TYPE = Pattern.compile("(?i)\\btype \"(?:[^\"]*\\.)?([^\".]+)\" does not exist");

    public record Match(Triage.Verdict verdict, String rule) {
    }

    private final List<Pattern> patterns;

    public KnownLimitations(List<Pattern> patterns) {
        this.patterns = List.copyOf(patterns);
    }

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

    public static KnownLimitations parse(String text) {
        return new KnownLimitations(text.lines()
                .map(String::strip)
                .filter(line -> !line.isEmpty() && !line.startsWith("#"))
                .map(line -> Pattern.compile(line, Pattern.CASE_INSENSITIVE))
                .toList());
    }

    public Optional<Match> classify(BugSignature.Kind kind, String sqlState, String errorMessage, String reproducerSql) {
        if (kind != BugSignature.Kind.CEDAR_FAILURE) {
            return Optional.empty();
        }
        if (FEATURE_NOT_SUPPORTED.equalsIgnoreCase(sqlState)) {
            return Optional.of(new Match(Triage.Verdict.KNOWN_LIMITATION, "SQLSTATE 0A000 (feature_not_supported)"));
        }
        String firstLine = Texts.firstLine(errorMessage);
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
}
