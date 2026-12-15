package IDP_Jonas.bugs;

import IDP_Jonas.SqlTokens;
import IDP_Jonas.SqlTokens.Token;

import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Coarse statement type such as {@code CREATE INDEX}, {@code ALTER TABLE ADD COLUMN} or {@code GRANT ON TABLE}.
 * Object names, modifiers (UNIQUE, OR REPLACE, TEMP, ...) and everything else that does not change what kind of
 * statement it is are dropped, so that two failing statements only differ if they exercise different features.
 */
public final class StatementType {

    private static final Set<String> CREATE_MODIFIERS = Set.of(
            "OR", "REPLACE", "UNIQUE", "TEMP", "TEMPORARY", "UNLOGGED", "GLOBAL", "LOCAL", "RECURSIVE",
            "TRUSTED", "PROCEDURAL", "CONSTRAINT");

    private static final Map<String, Set<String>> TWO_WORD_OBJECTS = Map.of(
            "MATERIALIZED", Set.of("VIEW"),
            "FOREIGN", Set.of("TABLE", "DATA", "SERVER"),
            "EVENT", Set.of("TRIGGER"),
            "TEXT", Set.of("SEARCH"),
            "ACCESS", Set.of("METHOD"),
            "OPERATOR", Set.of("CLASS", "FAMILY"),
            "USER", Set.of("MAPPING"),
            "DEFAULT", Set.of("PRIVILEGES"),
            "LARGE", Set.of("OBJECT"));

    private static final Set<String> TABLE_OBJECTS = Set.of("TABLE", "FOREIGN TABLE");

    private static final Set<String> CONSTRAINT_STARTS = Set.of(
            "CONSTRAINT", "PRIMARY", "UNIQUE", "FOREIGN", "CHECK", "EXCLUDE");

    private static final Map<String, Set<String>> ACTION_QUALIFIERS = Map.of(
            "SET", Set.of("SCHEMA", "TABLESPACE", "LOGGED", "UNLOGGED", "ACCESS", "WITHOUT", "DEFAULT", "NOT", "DATA",
                    "STATISTICS"),
            "ENABLE", Set.of("ROW", "TRIGGER", "RULE", "ALWAYS", "REPLICA"),
            "DISABLE", Set.of("ROW", "TRIGGER", "RULE"),
            "NO", Set.of("FORCE", "INHERIT"),
            "FORCE", Set.of("ROW"),
            "OWNER", Set.of("TO"),
            "ATTACH", Set.of("PARTITION"),
            "DETACH", Set.of("PARTITION"));

    private static final Set<String> GRANT_OBJECTS = Set.of(
            "TABLE", "SEQUENCE", "SCHEMA", "DATABASE", "FUNCTION", "PROCEDURE", "ROUTINE", "TYPE", "DOMAIN",
            "LANGUAGE", "TABLESPACE", "FOREIGN DATA WRAPPER", "FOREIGN SERVER", "LARGE OBJECT", "PARAMETER");

    private StatementType() {
    }

    public static String of(String sql) {
        List<Token> tokens = sql == null ? List.of() : SqlTokens.tokenize(sql);
        if (tokens.isEmpty()) {
            return "UNKNOWN";
        }
        String first = word(tokens, 0).isEmpty() ? tokens.get(0).text() : word(tokens, 0);
        switch (first) {
            case "CREATE": {
                int i = 1;
                while (i < tokens.size() && CREATE_MODIFIERS.contains(word(tokens, i))) {
                    i++;
                }
                return "CREATE " + objectType(tokens, i).name;
            }
            case "DROP":
                return "DROP " + objectType(tokens, 1).name;
            case "COMMENT":
                return "COMMENT ON " + objectType(tokens, 2).name;
            case "ALTER":
                return alter(tokens);
            case "GRANT":
            case "REVOKE":
                return grant(first, tokens);
            case "SET": {
                String next = word(tokens, 1);
                if (next.equals("ROLE") || next.equals("SESSION") || next.equals("CONSTRAINTS") || next.equals("TRANSACTION")) {
                    return "SET " + next;
                }
                return "SET";
            }
            case "REFRESH":
            case "SECURITY":
            case "IMPORT":
                return first + " " + objectType(tokens, 1).name;
            default:
                return first;
        }
    }

    private static String alter(List<Token> tokens) {
        ObjectType object = objectType(tokens, 1);
        String prefix = "ALTER " + object.name;
        if (object.name.equals("DEFAULT PRIVILEGES")) {
            return prefix;
        }
        int i = skipName(tokens, object.end);
        String action = word(tokens, i);
        if (action.isEmpty()) {
            return prefix;
        }
        boolean isTable = TABLE_OBJECTS.contains(object.name);
        String next = word(tokens, i + 1);
        switch (action) {
            case "ADD":
                if (next.equals("COLUMN")) return prefix + " ADD COLUMN";
                if (CONSTRAINT_STARTS.contains(next)) return prefix + " ADD CONSTRAINT";
                if (next.equals("VALUE") || next.equals("ATTRIBUTE")) return prefix + " ADD " + next;
                return isTable ? prefix + " ADD COLUMN" : prefix + " ADD";
            case "DROP":
                if (next.equals("COLUMN") || next.equals("CONSTRAINT") || next.equals("VALUE") || next.equals("ATTRIBUTE")) {
                    return prefix + " DROP " + next;
                }
                return isTable ? prefix + " DROP COLUMN" : prefix + " DROP";
            case "RENAME":
                if (next.equals("COLUMN") || next.equals("CONSTRAINT") || next.equals("VALUE") || next.equals("ATTRIBUTE")) {
                    return prefix + " RENAME " + next;
                }
                if (next.equals("TO")) return prefix + " RENAME";
                return isTable ? prefix + " RENAME COLUMN" : prefix + " RENAME";
            case "ALTER":
                return prefix + " " + alterColumn(tokens, i + 1);
            default:
                Set<String> qualifiers = ACTION_QUALIFIERS.get(action);
                if (qualifiers != null && qualifiers.contains(next)) {
                    return prefix + " " + action + " " + next;
                }
                return prefix + " " + action;
        }
    }

    private static String alterColumn(List<Token> tokens, int i) {
        String next = word(tokens, i);
        if (next.equals("CONSTRAINT")) {
            return "ALTER CONSTRAINT";
        }
        if (next.equals("COLUMN")) {
            i++;
        }
        i = skipName(tokens, i);
        String sub = word(tokens, i);
        String subNext = word(tokens, i + 1);
        switch (sub) {
            case "TYPE":
                return "ALTER COLUMN TYPE";
            case "SET":
            case "DROP":
                if (subNext.equals("DATA")) return "ALTER COLUMN TYPE";
                if (subNext.equals("NOT")) return "ALTER COLUMN " + sub + " NOT NULL";
                return "ALTER COLUMN " + sub + (subNext.isEmpty() ? "" : " " + subNext);
            case "ADD":
                return "ALTER COLUMN ADD" + (subNext.isEmpty() ? "" : " " + subNext);
            case "":
                return "ALTER COLUMN";
            default:
                return "ALTER COLUMN " + sub;
        }
    }

    private static String grant(String verb, List<Token> tokens) {
        for (int i = 1; i < tokens.size(); i++) {
            String word = word(tokens, i);
            if (word.equals("TO") || word.equals("FROM")) {
                return verb + " ROLE";
            }
            if (word.equals("ON")) {
                String target = word(tokens, i + 1);
                if (target.equals("ALL")) {
                    return verb + " ON ALL " + word(tokens, i + 2);
                }
                String object = objectType(tokens, i + 1).name;
                // GRANT ... ON my_table TO ... has no object keyword and means TABLE
                return verb + " ON " + (GRANT_OBJECTS.contains(object) ? object : "TABLE");
            }
        }
        return verb;
    }

    private record ObjectType(String name, int end) {
    }

    private static ObjectType objectType(List<Token> tokens, int i) {
        String first = word(tokens, i);
        if (first.isEmpty()) {
            return new ObjectType("UNKNOWN", i);
        }
        Set<String> seconds = TWO_WORD_OBJECTS.get(first);
        String second = word(tokens, i + 1);
        if (seconds == null || !seconds.contains(second)) {
            return new ObjectType(first, i + 1);
        }
        String name = first + " " + second;
        int end = i + 2;
        if (name.equals("FOREIGN DATA") || name.equals("TEXT SEARCH")) {
            name = name + " " + word(tokens, end);
            end++;
        }
        return new ObjectType(name.trim(), end);
    }

    private static int skipName(List<Token> tokens, int i) {
        if (word(tokens, i).equals("IF") && word(tokens, i + 1).equals("EXISTS")) {
            i += 2;
        }
        if (word(tokens, i).equals("ONLY")) {
            i++;
        }
        if (i < tokens.size()) {
            i++;
        }
        while (i + 1 < tokens.size() && tokens.get(i).text().equals(".")) {
            i += 2;
        }
        if (i < tokens.size() && tokens.get(i).text().equals("*")) {
            i++;
        }
        return i;
    }

    private static String word(List<Token> tokens, int i) {
        if (i < 0 || i >= tokens.size()) {
            return "";
        }
        String keyword = tokens.get(i).keyword();
        return keyword == null ? "" : keyword;
    }
}
