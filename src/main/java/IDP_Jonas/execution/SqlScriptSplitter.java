package IDP_Jonas.execution;

import java.util.ArrayList;
import java.util.List;

/**
 * Splits a PostgreSQL script into single statements the way psql does: semicolons only end a
 * statement outside of string literals, quoted identifiers, dollar-quoted bodies and comments.
 */
public final class SqlScriptSplitter {

    private SqlScriptSplitter() {
    }

    public static List<String> splitIntoStatements(String script) {
        List<String> statements = new ArrayList<>();
        int length = script.length();
        int statementStart = 0;
        // true once the current statement contains something other than whitespace and comments
        boolean statementHasContent = false;
        int position = 0;

        while (position < length) {
            char current = script.charAt(position);
            char following = position + 1 < length ? script.charAt(position + 1) : '\0';

            if (current == '-' && following == '-') {
                position = skipLineComment(script, position);
            } else if (current == '/' && following == '*') {
                position = skipBlockComment(script, position);
            } else if (current == '\'') {
                position = skipStringLiteral(script, position, isEscapeStringLiteral(script, position));
                statementHasContent = true;
            } else if (current == '"') {
                position = skipQuotedIdentifier(script, position);
                statementHasContent = true;
            } else if (current == '$' && !isIdentifierCharacter(characterBefore(script, position))) {
                position = skipDollarQuotedBody(script, position);
                statementHasContent = true;
            } else if (current == ';') {
                if (statementHasContent) {
                    statements.add(script.substring(statementStart, position).strip());
                }
                statementStart = position + 1;
                statementHasContent = false;
                position++;
            } else {
                if (!Character.isWhitespace(current)) {
                    statementHasContent = true;
                }
                position++;
            }
        }

        if (statementHasContent) {
            statements.add(script.substring(statementStart).strip());
        }
        return statements;
    }

    private static int skipLineComment(String script, int commentStart) {
        int lineEnd = script.indexOf('\n', commentStart);
        return lineEnd < 0 ? script.length() : lineEnd + 1;
    }

    // PostgreSQL block comments nest
    private static int skipBlockComment(String script, int commentStart) {
        int nestingDepth = 0;
        int position = commentStart;
        while (position < script.length()) {
            if (script.startsWith("/*", position)) {
                nestingDepth++;
                position += 2;
            } else if (script.startsWith("*/", position)) {
                nestingDepth--;
                position += 2;
                if (nestingDepth == 0) {
                    return position;
                }
            } else {
                position++;
            }
        }
        return position;
    }

    // a doubled quote ('') ends the literal and immediately starts a new one, so it needs no special case
    private static int skipStringLiteral(String script, int openingQuote, boolean allowsBackslashEscapes) {
        int position = openingQuote + 1;
        while (position < script.length()) {
            char current = script.charAt(position);
            if (allowsBackslashEscapes && current == '\\') {
                position += 2;
            } else if (current == '\'') {
                return position + 1;
            } else {
                position++;
            }
        }
        return position;
    }

    private static int skipQuotedIdentifier(String script, int openingQuote) {
        int closingQuote = script.indexOf('"', openingQuote + 1);
        return closingQuote < 0 ? script.length() : closingQuote + 1;
    }

    // $1 parameters are not dollar quotes, so a lone '$' is skipped like any other character
    private static int skipDollarQuotedBody(String script, int dollarSign) {
        String tag = readDollarQuoteTag(script, dollarSign);
        if (tag == null) {
            return dollarSign + 1;
        }
        int closingTag = script.indexOf(tag, dollarSign + tag.length());
        return closingTag < 0 ? script.length() : closingTag + tag.length();
    }

    // returns "$tag$" or "$$" if a dollar quote starts at the given position, otherwise null
    private static String readDollarQuoteTag(String script, int dollarSign) {
        int position = dollarSign + 1;
        if (position < script.length() && Character.isDigit(script.charAt(position))) {
            return null;
        }
        while (position < script.length() && isIdentifierCharacter(script.charAt(position)) && script.charAt(position) != '$') {
            position++;
        }
        if (position < script.length() && script.charAt(position) == '$') {
            return script.substring(dollarSign, position + 1);
        }
        return null;
    }

    // E'...' strings allow backslash escapes such as E'it\'s'
    private static boolean isEscapeStringLiteral(String script, int openingQuote) {
        char prefix = characterBefore(script, openingQuote);
        return (prefix == 'E' || prefix == 'e') && !isIdentifierCharacter(characterBefore(script, openingQuote - 1));
    }

    private static char characterBefore(String script, int position) {
        return position > 0 ? script.charAt(position - 1) : '\0';
    }

    private static boolean isIdentifierCharacter(char character) {
        return Character.isLetterOrDigit(character) || character == '_' || character == '$';
    }
}
