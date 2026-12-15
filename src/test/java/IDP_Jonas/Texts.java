package IDP_Jonas;

public final class Texts {

    private Texts() {
    }

    public static String firstLine(String text) {
        if (text == null) {
            return "";
        }
        return text.lines().map(String::strip).filter(line -> !line.isEmpty()).findFirst().orElse("");
    }

    public static String truncate(String text, int max) {
        return text.length() <= max ? text : text.substring(0, max) + "\n... (truncated)";
    }

    public static String abbreviate(String text, int max) {
        String oneLine = text.replaceAll("\\s+", " ").strip();
        return oneLine.length() <= max ? oneLine : oneLine.substring(0, max - 3).stripTrailing() + "...";
    }

    public static String quoteIdentifier(Object identifier) {
        return '"' + String.valueOf(identifier).replace("\"", "\"\"") + '"';
    }
}
