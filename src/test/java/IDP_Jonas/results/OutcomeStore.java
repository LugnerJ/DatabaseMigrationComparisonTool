package IDP_Jonas.results;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.channels.FileChannel;
import java.nio.channels.FileLock;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.time.Instant;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.concurrent.locks.ReentrantLock;
import java.util.function.Predicate;
import java.util.stream.Collectors;

/**
 * Result of the last compatibility run per migration, in one JSON file ({@code results/outcomes.json} by default).
 * The migrations themselves stay where they are; this file says which ones were tested and how they ended, so runs
 * can select e.g. only untested migrations or only known limitations (after a Cedar update).
 * <p>
 * Entries are sorted by migration name, so a run changes only the lines of the migrations it ran. Writes are
 * serialized across threads and, via a file lock, across JVMs.
 */
public final class OutcomeStore {

    public enum Outcome {
        /** Both databases behave the same. */
        SUCCESS,
        /** A divergence that is not a known limitation; its signatures are in the bug registry. */
        BUG,
        /** Cedar rejects a feature it does not support (yet). */
        KNOWN_LIMITATION,
        /** Cedar needs a license key for a statement. */
        LICENSE_MISSING,
        /** Both databases fail: the migration itself is invalid. */
        BOTH_FAIL,
        /** The test itself failed (container, timeout, ...); says nothing about Cedar. */
        ERROR
    }

    /**
     * @param signatures   bug registry ids this migration hit
     * @param detail       short reason, e.g. the error or the known-limitation rule
     * @param cedarVersion {@code SELECT version()} on Cedar, null if unknown
     */
    public record Entry(Outcome outcome, List<String> signatures, String detail, String cedarVersion, String testedAt) {
        public Entry {
            signatures = signatures == null ? List.of() : List.copyOf(signatures);
        }
    }

    private static final ReentrantLock JVM_LOCK = new ReentrantLock();
    private static final TypeReference<TreeMap<String, Entry>> TYPE = new TypeReference<>() {
    };

    private final Path file;
    private final ObjectMapper objectMapper = new ObjectMapper().enable(SerializationFeature.INDENT_OUTPUT);

    public OutcomeStore(Path file) {
        this.file = file;
    }

    public Path file() {
        return file;
    }

    /** All entries, sorted by migration name; empty if the file does not exist yet. */
    public TreeMap<String, Entry> readAll() {
        if (!Files.exists(file)) {
            return new TreeMap<>();
        }
        try {
            return objectMapper.readValue(file.toFile(), TYPE);
        } catch (IOException e) {
            throw new UncheckedIOException("Could not read " + file, e);
        }
    }

    public void record(String migration, Outcome outcome, List<String> signatures, String detail, String cedarVersion) {
        putAll(Map.of(migration, new Entry(outcome, signatures, detail, cedarVersion, Instant.now().toString())));
    }

    /** Adds or replaces entries in one write. */
    public void putAll(Map<String, Entry> entries) {
        JVM_LOCK.lock();
        try {
            Files.createDirectories(file.toAbsolutePath().getParent());
            Path lockFile = file.resolveSibling(file.getFileName() + ".lock");
            try (FileChannel channel = FileChannel.open(lockFile, StandardOpenOption.CREATE, StandardOpenOption.WRITE);
                 FileLock ignored = channel.lock()) {
                TreeMap<String, Entry> all = readAll();
                all.putAll(entries);
                Path tmp = file.resolveSibling(file.getFileName() + ".tmp");
                objectMapper.writeValue(tmp.toFile(), all);
                Files.move(tmp, file, StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
            }
        } catch (IOException e) {
            throw new UncheckedIOException("Could not write " + file, e);
        } finally {
            JVM_LOCK.unlock();
        }
    }

    /**
     * Which migrations a run selects, from a comma separated list: {@code untested} (no entry yet), {@code all},
     * {@code failed} (BUG and ERROR) or outcome names in any case ({@code bug}, {@code known_limitation},
     * {@code limitations}, {@code success}, {@code both_fail}, {@code license_missing}, {@code error}).
     */
    public Predicate<String> selection(String spec) {
        Set<String> parts = Arrays.stream(spec.split(","))
                .map(part -> part.strip().toUpperCase(Locale.ROOT))
                .filter(part -> !part.isEmpty())
                .collect(Collectors.toSet());
        if (parts.contains("ALL")) {
            return migration -> true;
        }
        Set<Outcome> outcomes = parts.stream()
                .filter(part -> !part.equals("UNTESTED"))
                .flatMap(part -> switch (part) {
                    case "FAILED" -> java.util.stream.Stream.of(Outcome.BUG, Outcome.ERROR);
                    case "LIMITATIONS", "LIMITATION" -> java.util.stream.Stream.of(Outcome.KNOWN_LIMITATION);
                    default -> {
                        try {
                            yield java.util.stream.Stream.of(Outcome.valueOf(part));
                        } catch (IllegalArgumentException e) {
                            throw new IllegalArgumentException("Unknown migrations.select value '" + part
                                    + "', expected untested, all, failed or one of " + Arrays.toString(Outcome.values()));
                        }
                    }
                })
                .collect(Collectors.toSet());
        boolean untested = parts.contains("UNTESTED");
        Map<String, Entry> entries = readAll();
        return migration -> {
            Entry entry = entries.get(migration);
            return entry == null ? untested : outcomes.contains(entry.outcome());
        };
    }
}
