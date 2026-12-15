package IDP_Jonas;

import lombok.extern.slf4j.Slf4j;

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

@Slf4j
final class Progress {

    private static final Duration HEARTBEAT = Duration.ofMinutes(1);
    private static final int MAX_RUNNING_SHOWN = 10;

    private final String name;
    private final AtomicInteger total = new AtomicInteger(-1);
    private final AtomicInteger started = new AtomicInteger();
    private final AtomicInteger finished = new AtomicInteger();
    private final Map<String, AtomicInteger> outcomes = new ConcurrentSkipListMap<>();
    private final Map<String, Long> running = new ConcurrentHashMap<>();
    private volatile long startNanos;
    private ScheduledExecutorService heartbeat;

    Progress(String name) {
        this.name = name;
    }

    <T> Stream<T> track(Stream<T> cases) {
        List<T> list = cases.toList();
        total.set(list.size());
        log.info("[{}] {} cases to run", name, list.size());
        return list.stream();
    }

    void start(String testCase) {
        if (started.getAndIncrement() == 0) {
            startNanos = System.nanoTime();
            startHeartbeat();
        }
        running.put(testCase, System.nanoTime());
        log.info("[{} {}/{} started] {}", name, started.get(), totalText(), testCase);
    }

    void finish(String testCase, String outcome, String detail) {
        Long caseStart = running.remove(testCase);
        int done = finished.incrementAndGet();
        outcomes.computeIfAbsent(outcome, key -> new AtomicInteger()).incrementAndGet();
        String duration = caseStart == null ? "?" : format(Duration.ofNanos(System.nanoTime() - caseStart));
        log.info("[{} {}/{} finished] {} {} ({}){}", name, done, totalText(), outcome, testCase, duration,
                detail == null || detail.isBlank() ? "" : ": " + detail);
        log.info("[{}] {}", name, summary());
        if (done == total.get()) {
            stopHeartbeat();
        }
    }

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
        log.info("[{} heartbeat] {}", name, summary());
        log.info("[{} heartbeat] running: {}{}", name, longestRunning, running.size() > MAX_RUNNING_SHOWN ? ", ..." : "");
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

    static String firstLine(String message) {
        return Texts.abbreviate(Texts.firstLine(message), 160);
    }
}
