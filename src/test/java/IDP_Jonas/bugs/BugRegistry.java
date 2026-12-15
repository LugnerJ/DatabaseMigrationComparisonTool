package IDP_Jonas.bugs;

import IDP_Jonas.LockedFiles;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import java.util.concurrent.locks.ReentrantLock;

public class BugRegistry {

    public static final String META_FILE = "meta.json";
    public static final String ORIGINAL_FILE = "original.sql";
    public static final String REPRODUCER_FILE = "reproducer.sql";
    public static final String UNVERIFIED_REPRODUCER_FILE = "reproducer.unverified.sql";
    public static final String STATUS_REGISTERED = "REGISTERED";
    public static final String STATUS_DONE = "DONE";
    public static final String EXECUTION_FAILURES_DIR = "execution_failures";
    public static final String STATE_MISMATCHES_DIR = "state_mismatches";
    private static final List<String> CATEGORY_DIRS = List.of(EXECUTION_FAILURES_DIR, STATE_MISMATCHES_DIR);
    private static final String LOCK_FILE = ".lock";

    private static final ReentrantLock JVM_LOCK = new ReentrantLock();

    private final Path root;
    private final ObjectMapper objectMapper = new ObjectMapper().enable(SerializationFeature.INDENT_OUTPUT);

    public BugRegistry(Path root) {
        this.root = root;
    }

    public static String categoryOf(BugSignature.Kind kind) {
        return kind == BugSignature.Kind.STATE_MISMATCH ? STATE_MISMATCHES_DIR : EXECUTION_FAILURES_DIR;
    }

    public Path directoryOf(BugSignature signature) {
        return root.resolve(categoryOf(signature.kind())).resolve(signature.id());
    }

    public Path directoryOf(String signatureId) {
        return CATEGORY_DIRS.stream()
                .map(category -> root.resolve(category).resolve(signatureId))
                .filter(Files::isDirectory)
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("Unknown bug " + signatureId + " in " + root));
    }

    public record Registration(String signatureId, Path directory, boolean isNew, int hitCount) {
    }

    public Registration register(BugSignature signature, String migrationName, String sql, String details) {
        String id = signature.id();
        Path directory = directoryOf(signature);
        return locked("Could not register bug " + id, () -> {
            Files.createDirectories(directory);
            if (!Files.exists(directory.resolve(META_FILE))) {
                Files.writeString(directory.resolve(ORIGINAL_FILE), sql);
                writeMeta(directory, newMeta(signature, migrationName, details));
                return new Registration(id, directory, true, 1);
            }
            ObjectNode meta = readMeta(directory);
            ArrayNode migrations = meta.withArray("migrations");
            boolean alreadyCounted = false;
            for (var migration : migrations) {
                if (migration.asText().equals(migrationName)) {
                    alreadyCounted = true;
                    break;
                }
            }
            if (!alreadyCounted) {
                migrations.add(migrationName);
                meta.put("hitCount", migrations.size());
                meta.put("lastSeen", Instant.now().toString());
                writeMeta(directory, meta);
            }
            return new Registration(id, directory, false, migrations.size());
        });
    }

    public record RegisteredBug(Path directory, String signatureId, BugSignature.Kind kind, String canonical,
                                String firstMigration, String details, String status, String originalSql) {
    }

    public List<RegisteredBug> list() {
        List<RegisteredBug> bugs = new ArrayList<>();
        for (String category : CATEGORY_DIRS) {
            Path categoryDir = root.resolve(category);
            if (!Files.isDirectory(categoryDir)) {
                continue;
            }
            try (Stream<Path> directories = Files.list(categoryDir)) {
                for (Path directory : directories.filter(path -> Files.isRegularFile(path.resolve(META_FILE))).sorted().toList()) {
                    bugs.add(read(directory));
                }
            } catch (IOException e) {
                throw new UncheckedIOException("Could not list " + categoryDir, e);
            }
        }
        return bugs;
    }

    public RegisteredBug read(Path directory) {
        try {
            JsonNode meta = readMeta(directory);
            return new RegisteredBug(directory, meta.path("signatureId").asText(),
                    BugSignature.Kind.valueOf(meta.path("kind").asText()), meta.path("canonical").asText(),
                    meta.path("firstMigration").asText(), meta.path("details").asText(""),
                    meta.path("status").asText(STATUS_REGISTERED), Files.readString(directory.resolve(ORIGINAL_FILE)));
        } catch (IOException e) {
            throw new UncheckedIOException("Could not read bug " + directory, e);
        }
    }

    public void storeReduction(Path directory, String status, String reproducerSql, Map<String, Object> reduction) {
        updateMeta(directory, "reduction", meta -> {
            Path reproducer = directory.resolve(REPRODUCER_FILE);
            Path unverified = directory.resolve(UNVERIFIED_REPRODUCER_FILE);
            Files.deleteIfExists(reproducer);
            Files.deleteIfExists(unverified);
            if (reproducerSql != null) {
                Files.writeString(STATUS_DONE.equals(status) ? reproducer : unverified, reproducerSql);
            }
            meta.put("status", status);
            meta.set("reduction", timestamped(reduction, "reducedAt"));
        });
    }

    public boolean hasRefinement(Path directory) {
        return meta(directory).has("refinement");
    }

    public void storeRefinement(Path directory, String reproducerSql, Map<String, Object> refinement) {
        updateMeta(directory, "refinement", meta -> {
            if (reproducerSql != null) {
                Files.writeString(directory.resolve(REPRODUCER_FILE), reproducerSql);
            }
            meta.set("refinement", timestamped(refinement, "refinedAt"));
        });
    }

    public JsonNode meta(Path directory) {
        try {
            return readMeta(directory);
        } catch (IOException e) {
            throw new UncheckedIOException("Could not read " + directory.resolve(META_FILE), e);
        }
    }

    public Triage triage(Path directory) {
        JsonNode node = meta(directory).path("triage");
        if (!node.isObject()) {
            return null;
        }
        return new Triage(Triage.Verdict.valueOf(node.path("verdict").asText()), node.path("source").asText(),
                node.path("reason").asText(""), textOrNull(node.path("title")), textOrNull(node.path("summary")));
    }

    private static String textOrNull(JsonNode node) {
        return node.isTextual() && !node.asText().isBlank() ? node.asText() : null;
    }

    public void storeTriage(Path directory, Triage triage) {
        updateMeta(directory, "triage", meta -> meta.set("triage", timestamped(triage.toMeta(), "triagedAt")));
    }

    public void storeIssue(Path directory, Map<String, Object> issue) {
        updateMeta(directory, "issue", meta -> meta.set("issue", timestamped(issue, "updatedAt")));
    }

    @FunctionalInterface
    private interface MetaChange {
        void apply(ObjectNode meta) throws IOException;
    }

    private void updateMeta(Path directory, String field, MetaChange change) {
        locked("Could not store " + field + " of " + directory, () -> {
            ObjectNode meta = readMeta(directory);
            change.apply(meta);
            writeMeta(directory, meta);
            return null;
        });
    }

    private <T> T locked(String failure, LockedFiles.IoAction<T> action) {
        try {
            return LockedFiles.withLock(JVM_LOCK, root.resolve(LOCK_FILE), action);
        } catch (IOException e) {
            throw new UncheckedIOException(failure, e);
        }
    }

    private ObjectNode timestamped(Map<String, Object> values, String timestampField) {
        ObjectNode node = objectMapper.valueToTree(values);
        node.put(timestampField, Instant.now().toString());
        return node;
    }

    private ObjectNode readMeta(Path directory) throws IOException {
        return (ObjectNode) objectMapper.readTree(directory.resolve(META_FILE).toFile());
    }

    private ObjectNode newMeta(BugSignature signature, String migrationName, String details) {
        ObjectNode meta = objectMapper.createObjectNode();
        meta.put("signatureId", signature.id());
        meta.put("kind", signature.kind().name());
        meta.put("canonical", signature.canonical());
        meta.put("status", STATUS_REGISTERED);
        ObjectNode fields = meta.putObject("signature");
        if (signature.kind() == BugSignature.Kind.STATE_MISMATCH) {
            fields.put("table", signature.table());
            fields.put("diffKind", signature.diffKind().name());
            ArrayNode columns = fields.putArray("columns");
            signature.columns().forEach(columns::add);
        } else {
            fields.put("sqlState", signature.sqlState());
            fields.put("statementType", signature.statementType());
            fields.put("messagePattern", signature.messagePattern());
        }
        String now = Instant.now().toString();
        meta.put("firstMigration", migrationName);
        meta.put("firstSeen", now);
        meta.put("lastSeen", now);
        meta.put("hitCount", 1);
        meta.putArray("migrations").add(migrationName);
        meta.put("details", details);
        return meta;
    }

    private void writeMeta(Path directory, ObjectNode meta) throws IOException {
        LockedFiles.writeJsonAtomically(objectMapper, directory.resolve(META_FILE), meta);
    }
}
