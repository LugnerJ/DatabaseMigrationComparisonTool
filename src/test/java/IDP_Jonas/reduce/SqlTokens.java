package IDP_Jonas.reduce;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Minimal top-level tokenizer for single SQL statements. A parenthesized group is one {@link Type#GROUP} token, so
 * commas inside it never split the outer list. Comments are skipped; string literals, quoted identifiers and
 * dollar-quoted bodies are single tokens.
 */
final class SqlTokens {

    enum Type { WORD, QUOTED_IDENTIFIER, STRING, GROUP, COMMA, OTHER }

    record Token(Type type, int start, int end, String text) {

        boolean isWord(String word) {
            return type == Type.WORD && text.equalsIgnoreCase(word);
        }

        /** Upper-cased text of a word, otherwise null. */
        String keyword() {
            return type == Type.WORD ? text.toUpperCase(Locale.ROOT) : null;
        }
    }

    private SqlTokens() {
    }

    static List<Token> tokenize(String sql) {
        return tokenize(sql, 0, sql.length());
    }

    static List<Token> tokenize(String sql, int from, int to) {
        List<Token> tokens = new ArrayList<>();
        int position = skipTrivia(sql, from, to);
        while (position < to) {
            int end = Math.min(tokenEnd(sql, position, to), to);
            tokens.add(new Token(typeAt(sql, position, to), position, end, sql.substring(position, end)));
            position = skipTrivia(sql, end, to);
        }
        return tokens;
    }

    /** Tokens inside a {@link Type#GROUP} token, without the parentheses. */
    static List<Token> inner(String sql, Token group) {
        return tokenize(sql, group.start() + 1, innerEnd(sql, group));
    }

    /** Offset of the closing parenthesis of a group (or its end if unterminated). */
    static int innerEnd(String sql, Token group) {
        return sql.charAt(group.end() - 1) == ')' && group.end() - 1 > group.start() ? group.end() - 1 : group.end();
    }

    /** Splits tokens at top-level commas; empty segments are dropped. */
    static List<List<Token>> splitOnCommas(List<Token> tokens) {
        List<List<Token>> segments = new ArrayList<>();
        List<Token> current = new ArrayList<>();
        for (Token token : tokens) {
            if (token.type() == Type.COMMA) {
                if (!current.isEmpty()) {
                    segments.add(current);
                }
                current = new ArrayList<>();
            } else {
                current.add(token);
            }
        }
        if (!current.isEmpty()) {
            segments.add(current);
        }
        return segments;
    }

    /** Original text from the first to the last token, including the whitespace and comments in between. */
    static String text(String sql, List<Token> tokens) {
        return sql.substring(tokens.get(0).start(), tokens.get(tokens.size() - 1).end());
    }

    private static Type typeAt(String sql, int position, int to) {
        char current = sql.charAt(position);
        if (current == '(') {
            return Type.GROUP;
        }
        if (current == ',') {
            return Type.COMMA;
        }
        if (current == '"') {
            return Type.QUOTED_IDENTIFIER;
        }
        if (current == '\'' || (current == '$' && dollarTag(sql, position, to) != null)) {
            return Type.STRING;
        }
        if (isWordStart(current)) {
            int wordEnd = wordEnd(sql, position, to);
            return wordEnd < to && sql.charAt(wordEnd) == '\'' && isStringPrefix(sql.substring(position, wordEnd))
                    ? Type.STRING : Type.WORD;
        }
        return Type.OTHER;
    }

    private static int tokenEnd(String sql, int position, int to) {
        char current = sql.charAt(position);
        if (current == '(') {
            int inner = skipTrivia(sql, position + 1, to);
            while (inner < to && sql.charAt(inner) != ')') {
                inner = skipTrivia(sql, tokenEnd(sql, inner, to), to);
            }
            return Math.min(inner + 1, to);
        }
        if (current == '"') {
            return skipQuoted(sql, position, to, '"', false);
        }
        if (current == '\'') {
            return skipQuoted(sql, position, to, '\'', false);
        }
        if (current == '$') {
            String tag = dollarTag(sql, position, to);
            if (tag == null) {
                return position + 1;
            }
            int closing = sql.indexOf(tag, position + tag.length());
            return closing < 0 || closing >= to ? to : closing + tag.length();
        }
        if (isWordStart(current)) {
            int wordEnd = wordEnd(sql, position, to);
            String word = sql.substring(position, wordEnd);
            if (wordEnd < to && sql.charAt(wordEnd) == '\'' && isStringPrefix(word)) {
                return skipQuoted(sql, wordEnd, to, '\'', word.equalsIgnoreCase("E"));
            }
            return wordEnd;
        }
        return position + 1;
    }

    private static boolean isStringPrefix(String word) {
        return word.equalsIgnoreCase("E") || word.equalsIgnoreCase("B") || word.equalsIgnoreCase("X")
                || word.equalsIgnoreCase("N");
    }

    private static int skipQuoted(String sql, int opening, int to, char quote, boolean backslashEscapes) {
        int position = opening + 1;
        while (position < to) {
            char current = sql.charAt(position);
            if (backslashEscapes && current == '\\') {
                position += 2;
            } else if (current == quote) {
                if (position + 1 < to && sql.charAt(position + 1) == quote) {
                    position += 2;
                } else {
                    return position + 1;
                }
            } else {
                position++;
            }
        }
        return to;
    }

    private static String dollarTag(String sql, int dollar, int to) {
        if (dollar > 0 && isWordPart(sql.charAt(dollar - 1))) {
            return null;
        }
        int position = dollar + 1;
        if (position < to && Character.isDigit(sql.charAt(position))) {
            return null;
        }
        while (position < to && (Character.isLetterOrDigit(sql.charAt(position)) || sql.charAt(position) == '_')) {
            position++;
        }
        return position < to && sql.charAt(position) == '$' ? sql.substring(dollar, position + 1) : null;
    }

    private static int skipTrivia(String sql, int position, int to) {
        while (position < to) {
            char current = sql.charAt(position);
            char following = position + 1 < to ? sql.charAt(position + 1) : '\0';
            if (Character.isWhitespace(current)) {
                position++;
            } else if (current == '-' && following == '-') {
                int lineEnd = sql.indexOf('\n', position);
                position = lineEnd < 0 || lineEnd >= to ? to : lineEnd + 1;
            } else if (current == '/' && following == '*') {
                int depth = 0;
                while (position < to) {
                    if (sql.startsWith("/*", position)) {
                        depth++;
                        position += 2;
                    } else if (sql.startsWith("*/", position)) {
                        depth--;
                        position += 2;
                        if (depth == 0) {
                            break;
                        }
                    } else {
                        position++;
                    }
                }
            } else {
                return position;
            }
        }
        return position;
    }

    private static int wordEnd(String sql, int position, int to) {
        while (position < to && isWordPart(sql.charAt(position))) {
            position++;
        }
        return position;
    }

    private static boolean isWordStart(char character) {
        return Character.isLetterOrDigit(character) || character == '_';
    }

    private static boolean isWordPart(char character) {
        return Character.isLetterOrDigit(character) || character == '_' || character == '$';
    }
}
