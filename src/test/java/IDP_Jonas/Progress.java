package IDP_Jonas;

import java.time.Duration;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentSkipListMap;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/**
 * Progress of a parameterized test run that runs its cases in parallel. Prints one line when a case starts, one when
 * it finishes (with its outcome and the totals so far) and, while cases are running, a heartbeat every minute with
 * the totals and the cases that are still running. All lines start with {@code [name ...]}, so they can be grepped.
 */
final class Progress {

    private static final Duration HEARTBEAT = Duration.ofMinutes(1);
    private static final int MAX_RUNNING_SHOWN = 10;

    private final String name;
    private final AtomicInteger total = new AtomicInteger(-1);
    private final AtomicInteger started = new AtomicInteger();
    private final AtomicInteger finished = new AtomicInteger();
    /** outcome -> count, sorted by outcome */
    private final Map<String, AtomicInteger> outcomes = new ConcurrentSkipListMap<>();
    /** case -> System.nanoTime() of its start */
    private final Map<String, Long> running = new ConcurrentHashMap<>();
    private volatile long startNanos;
    private ScheduledExecutorService heartbeat;

    Progress(String name) {
        this.name = name;
    }

    /** Collects the cases of the run, so the total is known before the first case starts. */
    <T> Stream<T> track(Stream<T> cases) {
        List<T> list = cases.toList();
        total.set(list.size());
        System.out.println("[" + name + "] " + list.size() + " cases to run");
        return list.stream();
    }

    void start(String testCase) {
        if (started.getAndIncrement() == 0) {
            startNanos = System.nanoTime();
            startHeartbeat();
        }
        running.put(testCase, System.nanoTime());
        System.out.println("[" + name + " " + started.get() + "/" + totalText() + " started] " + testCase);
    }

    /**
     * @param outcome short category that is counted, e.g. SUCCESS or DONE
     * @param detail  free text for this case only, may be empty
     */
    void finish(String testCase, String outcome, String detail) {
        Long caseStart = running.remove(testCase);
        int done = finished.incrementAndGet();
        outcomes.computeIfAbsent(outcome, key -> new AtomicInteger()).incrementAndGet();
        String duration = caseStart == null ? "?" : format(Duration.ofNanos(System.nanoTime() - caseStart));
        System.out.println("[" + name + " " + done + "/" + totalText() + " finished] " + outcome + " " + testCase
                + " (" + duration + ")" + (detail == null || detail.isBlank() ? "" : ": " + detail)
                + "\n[" + name + "] " + summary());
        if (done == total.get()) {
            stopHeartbeat();
        }
    }

    /** e.g. "12/45 finished, 8 running | DONE 9, FLAKY 1, NOT_VERIFIED 2 | elapsed 23m10s, ETA ~41m" */
    String summary() {
        int done = finished.get();
        String counts = outcomes.entrySet().stream()
                .map(entry -> entry.getKey() + " " + entry.getValue().get())
                .collect(Collectors.joining(", "));
        Duration elapsed = Duration.ofNanos(System.nanoTime() - startNanos);
        String eta = "";
        if (done > 0 && total.get() > done) {
            eta = ", ETA ~" + format(elapsed.multipliedBy(total.get() - done).dividedBy(done));
        }
        return done + "/" + totalText() + " finished, " + running.size() + " running"
                + (counts.isEmpty() ? "" : " | " + counts)
                + " | elapsed " + format(elapsed) + eta;
    }

    private String totalText() {
        return total.get() < 0 ? "?" : String.valueOf(total.get());
    }

    private synchronized void startHeartbeat() {
        heartbeat = Executors.newSingleThreadScheduledExecutor(runnable -> {
            Thread thread = new Thread(runnable, name + "-progress");
            thread.setDaemon(true);
            return thread;
        });
        heartbeat.scheduleAtFixedRate(this::printHeartbeat, HEARTBEAT.toSeconds(), HEARTBEAT.toSeconds(),
                TimeUnit.SECONDS);
    }

    private synchronized void stopHeartbeat() {
        if (heartbeat != null) {
            heartbeat.shutdownNow();
        }
    }

    private void printHeartbeat() {
        if (running.isEmpty()) {
            return;
        }
        long now = System.nanoTime();
        String longestRunning = running.entrySet().stream()
                .sorted(Map.Entry.comparingByValue())
                .limit(MAX_RUNNING_SHOWN)
                .map(entry -> entry.getKey() + " (" + format(Duration.ofNanos(now - entry.getValue())) + ")")
                .collect(Collectors.joining(", "));
        System.out.println("[" + name + " heartbeat] " + summary() + "\n[" + name + " heartbeat] running: "
                + longestRunning + (running.size() > MAX_RUNNING_SHOWN ? ", ..." : ""));
    }

    static String format(Duration duration) {
        long seconds = duration.toSeconds();
        if (seconds < 60) {
            return seconds + "s";
        }
        if (seconds < 3600) {
            return seconds / 60 + "m" + String.format("%02d", seconds % 60) + "s";
        }
        return seconds / 3600 + "h" + String.format("%02d", seconds % 3600 / 60) + "m";
    }

    /** First line of a message, at most 160 characters, for the finish line. */
    static String firstLine(String message) {
        if (message == null) {
            return "";
        }
        String line = message.strip().lines().findFirst().orElse("");
        return line.length() > 160 ? line.substring(0, 157) + "..." : line;
    }
}
