package IDP_Jonas.results;

import IDP_Jonas.LockedFiles;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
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
import java.util.stream.Stream;

/**
 * Last outcome per migration (results/outcomes.json). Sorted by name so a run only touches the lines it changed,
 * which keeps the git diffs small.
 */
public final class OutcomeStore {

    public enum Outcome {
        SUCCESS,
        BUG,
        KNOWN_LIMITATION,
        LICENSE_MISSING,
        BOTH_FAIL,
        ERROR
    }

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
        Entry entry = new Entry(outcome, signatures, detail, cedarVersion, Instant.now().toString());
        try {
            LockedFiles.withLock(JVM_LOCK, file.resolveSibling(file.getFileName() + ".lock"), () -> {
                TreeMap<String, Entry> all = readAll();
                all.put(migration, entry);
                LockedFiles.writeJsonAtomically(objectMapper, file, all);
                return null;
            });
        } catch (IOException e) {
            throw new UncheckedIOException("Could not write " + file, e);
        }
    }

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
                    case "FAILED" -> Stream.of(Outcome.BUG, Outcome.ERROR);
                    case "LIMITATIONS", "LIMITATION" -> Stream.of(Outcome.KNOWN_LIMITATION);
                    default -> {
                        try {
                            yield Stream.of(Outcome.valueOf(part));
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
