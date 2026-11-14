package IDP_Jonas.reduce;

import java.util.ArrayList;
import java.util.List;
import java.util.function.Predicate;

/**
 * Delta debugging (ddmin, complement variant): tries to remove halves, then quarters, eighths, ... of the list and
 * keeps every removal after which {@code stillFails} holds.
 */
public final class DeltaDebugging {

    private DeltaDebugging() {
    }

    /**
     * @param items      the list to shrink; {@code stillFails(items)} is assumed to hold
     * @param minSize    candidates smaller than this are not tested
     * @param stillFails true if the candidate still shows the behaviour of interest
     * @return a 1-minimal list: removing any single remaining item makes {@code stillFails} false (or goes below minSize)
     */
    public static <T> List<T> minimize(List<T> items, int minSize, Predicate<List<T>> stillFails) {
        List<T> current = List.copyOf(items);
        int granularity = 2;
        while (!current.isEmpty() && current.size() > minSize) {
            granularity = Math.min(granularity, current.size());
            int chunkSize = (int) Math.ceil(current.size() / (double) granularity);
            boolean reduced = false;
            for (int start = 0; start < current.size(); start += chunkSize) {
                List<T> candidate = without(current, start, Math.min(start + chunkSize, current.size()));
                if (candidate.size() >= minSize && stillFails.test(candidate)) {
                    current = candidate;
                    granularity = Math.max(granularity - 1, 2);
                    reduced = true;
                    break;
                }
            }
            if (!reduced) {
                if (granularity >= current.size()) {
                    break;
                }
                granularity = Math.min(granularity * 2, current.size());
            }
        }
        return current;
    }

    private static <T> List<T> without(List<T> items, int from, int to) {
        List<T> result = new ArrayList<>(items.subList(0, from));
        result.addAll(items.subList(to, items.size()));
        return List.copyOf(result);
    }
}
