package IDP_Jonas.reduce;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Consumer;

/**
 * Mechanical reduction of a migration to a minimal reproducer of one bug signature (no LLM):
 * <ol type="a">
 *     <li>run the original twice; if the outcome differs it is {@link Status#FLAKY}</li>
 *     <li>drop everything after the statement where the bug appears</li>
 *     <li>remove halves, quarters, ... of the remaining statements (delta debugging); the bug statement is kept</li>
 *     <li>remove columns, constraints, column clauses and ALTER TABLE actions inside statements</li>
 * </ol>
 * c and d repeat until neither removes anything, because a removed column can make a whole statement unnecessary.
 */
public final class Reducer {

    public enum Status { REDUCED, FLAKY, NOT_REPRODUCED }

    /**
     * @param reproduces         the candidate shows the target signature and runs cleanly on Postgres
     * @param bugStatementIndex  index of the statement that fails with the target signature, -1 for state mismatches
     * @param outcome            every signature and failing statement of the run; equal outcomes mean equal behaviour
     */
    public record Verdict(boolean reproduces, int bugStatementIndex, String outcome) {
    }

    @FunctionalInterface
    public interface Oracle {
        Verdict test(List<String> statements);
    }

    public record Result(Status status, List<String> original, List<String> reproducer, int oracleRuns,
                         boolean verified, List<String> log) {

        public Map<String, Object> toMeta() {
            Map<String, Object> meta = new LinkedHashMap<>();
            meta.put("status", status.name());
            meta.put("originalStatements", original.size());
            meta.put("reproducerStatements", reproducer == null ? null : reproducer.size());
            meta.put("originalLength", String.join(";\n", original).length());
            meta.put("reproducerLength", reproducer == null ? null : String.join(";\n", reproducer).length());
            meta.put("oracleRuns", oracleRuns);
            meta.put("verified", verified);
            meta.put("log", log);
            return meta;
        }
    }

    private static final int MAX_ROUNDS = 5;

    private final Oracle oracle;
    private final Consumer<String> logSink;
    private final Map<List<String>, Verdict> cache = new HashMap<>();
    private final List<String> log = new ArrayList<>();
    private int oracleRuns;

    public Reducer(Oracle oracle, Consumer<String> logSink) {
        this.oracle = oracle;
        this.logSink = logSink;
    }

    public Result reduce(List<String> original) {
        original = List.copyOf(original);

        // a. flakiness
        Verdict first = run(original);
        Verdict second = run(original);
        if (!first.equals(second)) {
            log("FLAKY: first run " + first.outcome() + ", second run " + second.outcome());
            return result(Status.FLAKY, original, null, false);
        }
        if (!first.reproduces()) {
            log("Original does not reproduce the signature: " + first.outcome());
            return result(Status.NOT_REPRODUCED, original, null, false);
        }
        cache.put(original, first);

        // b. cut after the bug statement
        List<String> current = cutAfterBug(original, first);
        log("b. cut after bug statement: " + original.size() + " -> " + current.size() + " statements");

        for (int round = 1; round <= MAX_ROUNDS; round++) {
            int sizeBefore = totalLength(current);

            // c. remove statements, the bug statement (last) stays
            int statementsBefore = current.size();
            current = removeStatements(current);
            log("c. round " + round + ": " + statementsBefore + " -> " + current.size() + " statements");

            // d. shrink inside statements
            int lengthBefore = totalLength(current);
            current = shrinkStatements(current);
            log("d. round " + round + ": " + lengthBefore + " -> " + totalLength(current) + " characters");

            if (totalLength(current) == sizeBefore) {
                break;
            }
        }

        // the reproducer has to reproduce on its own, not only thanks to a lucky run
        boolean verified = accepts(current, oracle.test(current)) && accepts(current, oracle.test(current));
        oracleRuns += 2;
        log((verified ? "Verified" : "NOT verified") + " reproducer with " + current.size() + " statements");
        return result(Status.REDUCED, original, current, verified);
    }

    private List<String> cutAfterBug(List<String> original, Verdict verdict) {
        if (verdict.bugStatementIndex() >= 0) {
            List<String> cut = original.subList(0, verdict.bugStatementIndex() + 1);
            return accept(cut) ? List.copyOf(cut) : original;
        }
        // state mismatch: the smallest prefix that still shows it
        int low = 1;
        int high = original.size();
        while (low < high) {
            int middle = (low + high) / 2;
            if (accept(original.subList(0, middle))) {
                high = middle;
            } else {
                low = middle + 1;
            }
        }
        return List.copyOf(original.subList(0, high));
    }

    private List<String> removeStatements(List<String> statements) {
        String bugStatement = statements.get(statements.size() - 1);
        List<String> before = DeltaDebugging.minimize(statements.subList(0, statements.size() - 1), 0,
                candidate -> accept(append(candidate, bugStatement)));
        return append(before, bugStatement);
    }

    private List<String> shrinkStatements(List<String> statements) {
        List<String> current = statements;
        for (int index = 0; index < current.size(); index++) {
            boolean changed = true;
            while (changed) {
                changed = false;
                for (StatementShrinker.Shrinkable shrinkable : StatementShrinker.shrinkables(current.get(index))) {
                    List<String> base = current;
                    int statementIndex = index;
                    List<String> parts = DeltaDebugging.minimize(shrinkable.parts(), shrinkable.minParts(),
                            candidate -> accept(replaced(base, statementIndex, shrinkable.rebuild().apply(candidate))));
                    if (parts.size() < shrinkable.parts().size()) {
                        current = replaced(current, index, shrinkable.rebuild().apply(parts));
                        log("d. statement " + (index + 1) + ": " + shrinkable.description() + " "
                                + shrinkable.parts().size() + " -> " + parts.size());
                        changed = true; // the statement changed, so the shrinkables have to be recomputed
                        break;
                    }
                }
            }
        }
        return current;
    }

    private boolean accept(List<String> candidate) {
        List<String> key = List.copyOf(candidate);
        Verdict verdict = cache.get(key);
        if (verdict == null) {
            verdict = run(key);
            cache.put(key, verdict);
        }
        return accepts(key, verdict);
    }

    /** A failure has to happen in the last statement, otherwise the statements after it are dead weight. */
    private static boolean accepts(List<String> candidate, Verdict verdict) {
        return verdict.reproduces()
                && (verdict.bugStatementIndex() < 0 || verdict.bugStatementIndex() == candidate.size() - 1);
    }

    private Verdict run(List<String> statements) {
        oracleRuns++;
        return oracle.test(statements);
    }

    private Result result(Status status, List<String> original, List<String> reproducer, boolean verified) {
        return new Result(status, original, reproducer, oracleRuns, verified, List.copyOf(log));
    }

    private void log(String message) {
        log.add(message);
        logSink.accept(message);
    }

    private static int totalLength(List<String> statements) {
        int length = 0;
        for (String statement : statements) {
            length += statement.length() + 1;
        }
        return length;
    }

    private static List<String> append(List<String> statements, String statement) {
        List<String> result = new ArrayList<>(statements);
        result.add(statement);
        return List.copyOf(result);
    }

    private static List<String> replaced(List<String> statements, int index, String statement) {
        List<String> result = new ArrayList<>(statements);
        result.set(index, statement);
        return List.copyOf(result);
    }
}
