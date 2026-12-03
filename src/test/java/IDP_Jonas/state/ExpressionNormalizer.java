package IDP_Jonas.state;

import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Brings an SQL expression as {@code pg_get_expr} or {@code pg_get_constraintdef} print it into a form in which
 * PostgreSQL's and Cedar's output of the same expression are equal. PostgreSQL adds casts and parentheses that Cedar
 * leaves out, writes {@code LIKE} as {@code ~~}, {@code IN (...)} as {@code = ANY (ARRAY[...])} and {@code BETWEEN} as
 * two comparisons; Cedar qualifies functions with {@code pg_catalog.} and sequences with their schema.
 * <p>
 * The normalization is lossy on purpose (e.g. {@code (a + b) * c} and {@code a + b * c} become equal): it has to remove
 * every formatting difference, a real difference in the expression (another literal, column, operator or function)
 * remains.
 */
public final class ExpressionNormalizer {

    /** A cast; the multi-word types first, so {@code ::character varying} is removed as a whole. */
    private static final Pattern CAST = Pattern.compile(
            "::\\s*(?:character varying|bit varying|double precision"
                    + "|timestamp(?:\\s*\\(\\d+\\))? with(?:out)? time zone|time(?:\\s*\\(\\d+\\))? with(?:out)? time zone"
                    + "|\"?[a-z_][a-z0-9_]*\"?(?:\\.\"?[a-z_][a-z0-9_]*\"?)?)"
                    + "(?:\\s*\\(\\s*\\d+\\s*(?:,\\s*\\d+\\s*)?\\))?(?:\\[\\])*",
            Pattern.CASE_INSENSITIVE);
    private static final Pattern QUALIFIER = Pattern.compile("\\b(?:pg_catalog|public)\\.", Pattern.CASE_INSENSITIVE);
    /** {@code = ANY (ARRAY[...])} as PostgreSQL prints {@code IN (...)}; after the casts and parentheses are gone. */
    private static final Pattern ANY_ARRAY = Pattern.compile("=\\s*any\\s*array\\s*\\[([^\\]]*)\\]");
    private static final Pattern ALL_ARRAY = Pattern.compile("<>\\s*all\\s*array\\s*\\[([^\\]]*)\\]");
    private static final Pattern BETWEEN = Pattern.compile(
            "(\\S+) between (\\S+) and (\\S+)");
    private static final Pattern NOT_BETWEEN = Pattern.compile(
            "(\\S+) not between (\\S+) and (\\S+)");
    private static final Pattern WHITESPACE = Pattern.compile("\\s+");
    private static final Pattern SPACE_AROUND_COMMA = Pattern.compile("\\s*,\\s*");

    private ExpressionNormalizer() {
    }

    public static String normalize(Object expression) {
        if (expression == null) {
            return null;
        }
        String text = expression.toString();
        text = CAST.matcher(text).replaceAll("");
        text = QUALIFIER.matcher(text).replaceAll("");
        text = text.replace("\"", "").replace("(", " ").replace(")", " ");
        text = text.toLowerCase(Locale.ROOT);
        text = text.replace("!~~*", " not ilike ").replace("~~*", " ilike ")
                .replace("!~~", " not like ").replace("~~", " like ");
        text = WHITESPACE.matcher(text).replaceAll(" ").strip();
        text = SPACE_AROUND_COMMA.matcher(text).replaceAll(",");
        text = replaceAll(ANY_ARRAY, text, "in $1");
        text = replaceAll(ALL_ARRAY, text, "not in $1");
        text = NOT_BETWEEN.matcher(text).replaceAll("$1 < $2 or $1 > $3");
        text = BETWEEN.matcher(text).replaceAll("$1 >= $2 and $1 <= $3");
        // trim(x) is printed by PostgreSQL as TRIM(BOTH FROM x)
        text = text.replace("trim both from ", "trim ");
        // CURRENT_TIMESTAMP is stored as such by PostgreSQL, as now() by others
        text = text.replace("current_timestamp", "now");
        return WHITESPACE.matcher(text).replaceAll(" ").strip();
    }

    private static String replaceAll(Pattern pattern, String text, String replacement) {
        Matcher matcher = pattern.matcher(text);
        return matcher.replaceAll(replacement);
    }
}
