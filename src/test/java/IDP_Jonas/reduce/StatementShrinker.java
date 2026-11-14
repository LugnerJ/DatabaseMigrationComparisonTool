package IDP_Jonas.reduce;

import IDP_Jonas.reduce.SqlTokens.Token;
import IDP_Jonas.reduce.SqlTokens.Type;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.function.Function;

/**
 * Finds the lists inside one statement that the reducer may shrink: the columns and table constraints of a
 * CREATE TABLE, the clauses of each column definition (NOT NULL, DEFAULT, REFERENCES, ...), and the actions of an
 * ALTER TABLE (including the clauses of an ADD COLUMN).
 */
public final class StatementShrinker {

    /**
     * @param description for the log, e.g. "clauses of column price"
     * @param parts       the list to shrink
     * @param minParts    minimum number of parts that keeps the statement syntactically meaningful
     * @param rebuild     builds the statement from a sub-list of {@code parts}
     */
    public record Shrinkable(String description, List<String> parts, int minParts, Function<List<String>, String> rebuild) {
    }

    private static final Set<String> TABLE_CONSTRAINT_STARTS =
            Set.of("CONSTRAINT", "PRIMARY", "UNIQUE", "CHECK", "FOREIGN", "EXCLUDE", "LIKE");
    private static final Set<String> COLUMN_CLAUSE_STARTS =
            Set.of("CONSTRAINT", "PRIMARY", "UNIQUE", "REFERENCES", "CHECK", "GENERATED", "COLLATE", "DEFAULT", "NULL", "NOT");

    private StatementShrinker() {
    }

    public static List<Shrinkable> shrinkables(String statement) {
        List<Token> tokens = SqlTokens.tokenize(statement);
        if (tokens.size() < 3) {
            return List.of();
        }
        if (tokens.get(0).isWord("CREATE")) {
            return createTable(statement, tokens);
        }
        if (tokens.get(0).isWord("ALTER") && tokens.get(1).isWord("TABLE")) {
            return alterTable(statement, tokens);
        }
        return List.of();
    }

    private static List<Shrinkable> createTable(String statement, List<Token> tokens) {
        int position = 1;
        while (position < tokens.size() && isOneOf(tokens.get(position), "GLOBAL", "LOCAL", "TEMP", "TEMPORARY", "UNLOGGED")) {
            position++;
        }
        if (position >= tokens.size() || !tokens.get(position).isWord("TABLE")) {
            return List.of();
        }
        Token group = null;
        for (int i = position + 1; i < tokens.size(); i++) {
            Token token = tokens.get(i);
            if (token.isWord("AS")) {
                return List.of(); // CREATE TABLE ... AS SELECT
            }
            if (token.type() == Type.GROUP) {
                group = token;
                break;
            }
        }
        if (group == null) {
            return List.of();
        }

        List<List<Token>> elements = SqlTokens.splitOnCommas(SqlTokens.inner(statement, group));
        List<String> parts = texts(statement, elements);
        String prefix = statement.substring(0, group.start() + 1);
        String suffix = statement.substring(SqlTokens.innerEnd(statement, group));
        Function<List<String>, String> rebuild = remaining -> remaining.isEmpty()
                ? prefix + suffix
                : prefix + "\n    " + String.join(",\n    ", remaining) + "\n" + suffix;

        List<Shrinkable> result = new ArrayList<>();
        result.add(new Shrinkable("columns and constraints of CREATE TABLE", parts, 0, rebuild));
        for (int index = 0; index < elements.size(); index++) {
            List<Token> element = elements.get(index);
            if (TABLE_CONSTRAINT_STARTS.contains(element.get(0).keyword())) {
                continue;
            }
            int elementIndex = index;
            Shrinkable clauses = columnClauses(statement, element, 0,
                    column -> rebuild.apply(replaced(parts, elementIndex, column)));
            if (clauses != null) {
                result.add(clauses);
            }
        }
        return result;
    }

    private static List<Shrinkable> alterTable(String statement, List<Token> tokens) {
        int position = 2;
        if (position + 1 < tokens.size() && tokens.get(position).isWord("IF") && tokens.get(position + 1).isWord("EXISTS")) {
            position += 2;
        }
        if (position < tokens.size() && tokens.get(position).isWord("ONLY")) {
            position++;
        }
        position = skipQualifiedName(tokens, position);
        if (position >= tokens.size()) {
            return List.of();
        }
        if (tokens.get(position).type() == Type.OTHER && tokens.get(position).text().equals("*")) {
            position++;
        }
        if (position >= tokens.size()) {
            return List.of();
        }

        List<List<Token>> actions = SqlTokens.splitOnCommas(tokens.subList(position, tokens.size()));
        List<String> parts = texts(statement, actions);
        String prefix = statement.substring(0, tokens.get(position).start());
        Function<List<String>, String> rebuild = remaining -> prefix + String.join(",\n    ", remaining);

        List<Shrinkable> result = new ArrayList<>();
        if (parts.size() > 1) {
            result.add(new Shrinkable("actions of ALTER TABLE", parts, 1, rebuild));
        }
        for (int index = 0; index < actions.size(); index++) {
            List<Token> action = actions.get(index);
            int definitionStart = addColumnDefinitionStart(action);
            if (definitionStart < 0) {
                continue;
            }
            int actionIndex = index;
            Shrinkable clauses = columnClauses(statement, action, definitionStart,
                    column -> rebuild.apply(replaced(parts, actionIndex, column)));
            if (clauses != null) {
                result.add(clauses);
            }
        }
        return result;
    }

    /** Index of the column name in "ADD [COLUMN] [IF NOT EXISTS] name type ...", or -1 for other actions. */
    private static int addColumnDefinitionStart(List<Token> action) {
        if (action.isEmpty() || !action.get(0).isWord("ADD")) {
            return -1;
        }
        int position = 1;
        if (position < action.size() && action.get(position).isWord("COLUMN")) {
            position++;
        } else if (position < action.size() && TABLE_CONSTRAINT_STARTS.contains(action.get(position).keyword())) {
            return -1;
        }
        if (position + 2 < action.size() && action.get(position).isWord("IF") && action.get(position + 1).isWord("NOT")
                && action.get(position + 2).isWord("EXISTS")) {
            position += 3;
        }
        return position < action.size() ? position : -1;
    }

    /**
     * Splits a column definition into "name type" and its clauses. The text before {@code tokens.get(definitionStart)}
     * (e.g. "ADD COLUMN") stays part of the head.
     */
    private static Shrinkable columnClauses(String statement, List<Token> tokens, int definitionStart,
                                            Function<String, String> rebuildStatement) {
        List<List<Token>> clauses = new ArrayList<>();
        int headEnd = tokens.size();
        for (int i = definitionStart + 1; i < tokens.size(); i++) {
            if (!startsColumnClause(tokens, i)) {
                if (!clauses.isEmpty()) {
                    clauses.get(clauses.size() - 1).add(tokens.get(i));
                }
                continue;
            }
            List<Token> currentClause = clauses.isEmpty() ? null : clauses.get(clauses.size() - 1);
            boolean afterBareConstraintName = currentClause != null && currentClause.size() == 2
                    && currentClause.get(0).isWord("CONSTRAINT");
            if (afterBareConstraintName) {
                currentClause.add(tokens.get(i));
            } else {
                if (clauses.isEmpty()) {
                    headEnd = i;
                }
                clauses.add(new ArrayList<>(List.of(tokens.get(i))));
            }
        }
        if (clauses.isEmpty()) {
            return null;
        }
        String head = SqlTokens.text(statement, tokens.subList(0, headEnd));
        String columnName = tokens.get(definitionStart).text();
        return new Shrinkable("clauses of column " + columnName, texts(statement, clauses), 0,
                remaining -> rebuildStatement.apply(remaining.isEmpty() ? head : head + " " + String.join(" ", remaining)));
    }

    private static boolean startsColumnClause(List<Token> tokens, int index) {
        String keyword = tokens.get(index).keyword();
        if (keyword == null || !COLUMN_CLAUSE_STARTS.contains(keyword)) {
            return false;
        }
        String previous = tokens.get(index - 1).keyword();
        String next = index + 1 < tokens.size() ? tokens.get(index + 1).keyword() : null;
        return switch (keyword) {
            case "NOT" -> "NULL".equals(next);
            case "NULL" -> !"NOT".equals(previous) && !"SET".equals(previous) && !"DEFAULT".equals(previous);
            case "DEFAULT" -> !"SET".equals(previous) && !"BY".equals(previous);
            default -> true;
        };
    }

    private static int skipQualifiedName(List<Token> tokens, int position) {
        if (position >= tokens.size() || !isNamePart(tokens.get(position))) {
            return tokens.size();
        }
        position++;
        while (position + 1 < tokens.size() && tokens.get(position).text().equals(".") && isNamePart(tokens.get(position + 1))) {
            position += 2;
        }
        return position;
    }

    private static boolean isNamePart(Token token) {
        return token.type() == Type.WORD || token.type() == Type.QUOTED_IDENTIFIER;
    }

    private static boolean isOneOf(Token token, String... words) {
        for (String word : words) {
            if (token.isWord(word)) {
                return true;
            }
        }
        return false;
    }

    private static List<String> texts(String statement, List<List<Token>> segments) {
        List<String> texts = new ArrayList<>();
        for (List<Token> segment : segments) {
            texts.add(SqlTokens.text(statement, segment));
        }
        return List.copyOf(texts);
    }

    private static List<String> replaced(List<String> parts, int index, String replacement) {
        List<String> copy = new ArrayList<>(parts);
        copy.set(index, replacement);
        return copy;
    }
}
