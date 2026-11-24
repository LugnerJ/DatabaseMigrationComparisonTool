package IDP_Jonas.bugs;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.channels.FileChannel;
import java.nio.channels.FileLock;
import java.nio.file.FileAlreadyExistsException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import java.util.concurrent.locks.ReentrantLock;

/**
 * One folder per bug signature: {@code <root>/<category>/<signature-id>/} with {@code meta.json},
 * {@code original.sql} and later {@code reproducer.sql}. The category separates failed executions
 * ({@value #EXECUTION_FAILURES_DIR}: Cedar or only Postgres fails) from system table mismatches
 * ({@value #STATE_MISMATCHES_DIR}: both succeed, catalog delta differs).
 * <p>
 * {@link Files#createDirectory} is the claim: only the first migration with a new signature creates the folder and
 * stores its SQL. Later hits only add their migration name to meta.json and increase the counter (each migration is
 * counted once, so reruns and repeated fills don't inflate it). All changes happen under a lock that is shared by all
 * threads of this JVM and, via a file lock, by other JVMs, so a later hit never sees a half-written folder.
 */
public class BugRegistry {

    public static final String META_FILE = "meta.json";
    public static final String ORIGINAL_FILE = "original.sql";
    public static final String REPRODUCER_FILE = "reproducer.sql";
    /** Reduced, but did not reproduce in fresh containers; kept for debugging, never counts as a reproducer. */
    public static final String UNVERIFIED_REPRODUCER_FILE = "reproducer.unverified.sql";
    /** Status of a bug that has not been reduced yet; afterwards meta.json holds the outcome, DONE on success. */
    public static final String STATUS_REGISTERED = "REGISTERED";
    public static final String STATUS_DONE = "DONE";
    /** Parent folder of {@link BugSignature.Kind#CEDAR_FAILURE} and {@link BugSignature.Kind#POSTGRES_ONLY_FAILURE}. */
    public static final String EXECUTION_FAILURES_DIR = "execution_failures";
    /** Parent folder of {@link BugSignature.Kind#STATE_MISMATCH}. */
    public static final String STATE_MISMATCHES_DIR = "state_mismatches";
    private static final List<String> CATEGORY_DIRS = List.of(EXECUTION_FAILURES_DIR, STATE_MISMATCHES_DIR);
    private static final String LOCK_FILE = ".lock";

    /** FileLock is per process, so threads of the same JVM have to be serialized separately. */
    private static final ReentrantLock JVM_LOCK = new ReentrantLock();

    private final Path root;
    private final ObjectMapper objectMapper = new ObjectMapper().enable(SerializationFeature.INDENT_OUTPUT);

    public BugRegistry(Path root) {
        this.root = root;
    }

    public Path root() {
        return root;
    }

    public static String categoryOf(BugSignature.Kind kind) {
        return kind == BugSignature.Kind.STATE_MISMATCH ? STATE_MISMATCHES_DIR : EXECUTION_FAILURES_DIR;
    }

    /** Folder of a signature, whether or not it is registered yet. */
    public Path directoryOf(BugSignature signature) {
        return root.resolve(categoryOf(signature.kind())).resolve(signature.id());
    }

    /** Folder of a registered signature id, searched in all categories. */
    public Path directoryOf(String signatureId) {
        return CATEGORY_DIRS.stream()
                .map(category -> root.resolve(category).resolve(signatureId))
                .filter(Files::isDirectory)
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("Unknown bug " + signatureId + " in " + root));
    }

    /**
     * @param isNew    true if this call claimed the signature
     * @param hitCount number of distinct migrations that hit this signature so far
     */
    public record Registration(String signatureId, Path directory, boolean isNew, int hitCount) {
    }

    /**
     * @param migrationName file name of the migration, used to count each migration once
     * @param sql           full migration, stored as original.sql if the signature is new
     * @param details       human-readable evidence (error description or diff), stored for the first hit
     */
    public Registration register(BugSignature signature, String migrationName, String sql, String details) {
        String id = signature.id();
        Path directory = directoryOf(signature);
        JVM_LOCK.lock();
        try {
            Files.createDirectories(directory.getParent());
            try (FileChannel channel = FileChannel.open(root.resolve(LOCK_FILE),
                    StandardOpenOption.CREATE, StandardOpenOption.WRITE);
                 FileLock ignored = channel.lock()) {
                try {
                    Files.createDirectory(directory);
                } catch (FileAlreadyExistsException e) {
                    return recordHit(signature, directory, migrationName, sql, details);
                }
                Files.writeString(directory.resolve(ORIGINAL_FILE), sql);
                writeMeta(directory, newMeta(signature, migrationName, details));
                return new Registration(id, directory, true, 1);
            }
        } catch (IOException e) {
            throw new UncheckedIOException("Could not register bug " + id, e);
        } finally {
            JVM_LOCK.unlock();
        }
    }

    private Registration recordHit(BugSignature signature, Path directory, String migrationName, String sql,
                                   String details) throws IOException {
        Path metaFile = directory.resolve(META_FILE);
        if (!Files.exists(metaFile)) {
            // folder left over from an interrupted run: take it over
            Files.writeString(directory.resolve(ORIGINAL_FILE), sql);
            writeMeta(directory, newMeta(signature, migrationName, details));
            return new Registration(signature.id(), directory, true, 1);
        }
        ObjectNode meta = (ObjectNode) objectMapper.readTree(metaFile.toFile());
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
        return new Registration(signature.id(), directory, false, migrations.size());
    }

    /** A registered bug as stored on disk. */
    public record RegisteredBug(Path directory, String signatureId, BugSignature.Kind kind, String canonical,
                                String firstMigration, String details, String status, String originalSql) {
    }

    /** All registered bugs: execution failures first, then state mismatches, each sorted by signature id. */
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
            JsonNode meta = objectMapper.readTree(directory.resolve(META_FILE).toFile());
            return new RegisteredBug(directory, meta.path("signatureId").asText(),
                    BugSignature.Kind.valueOf(meta.path("kind").asText()), meta.path("canonical").asText(),
                    meta.path("firstMigration").asText(), meta.path("details").asText(""),
                    meta.path("status").asText(STATUS_REGISTERED), Files.readString(directory.resolve(ORIGINAL_FILE)));
        } catch (IOException e) {
            throw new UncheckedIOException("Could not read bug " + directory, e);
        }
    }

    /**
     * Stores the outcome of a reduction as {@code reduction} in meta.json, sets {@code status} and writes the
     * reproducer. Only with status {@link #STATUS_DONE} it becomes reproducer.sql; any other status removes an older
     * reproducer.sql and keeps the SQL, if given, as reproducer.unverified.sql.
     *
     * @param status        {@link #STATUS_DONE} once the reproducer passed the final check in fresh containers
     * @param reproducerSql null if no reproducer was found (e.g. flaky)
     */
    public void storeReduction(Path directory, String status, String reproducerSql, Map<String, Object> reduction) {
        JVM_LOCK.lock();
        try (FileChannel channel = FileChannel.open(root.resolve(LOCK_FILE),
                StandardOpenOption.CREATE, StandardOpenOption.WRITE);
             FileLock ignored = channel.lock()) {
            Path reproducer = directory.resolve(REPRODUCER_FILE);
            Path unverified = directory.resolve(UNVERIFIED_REPRODUCER_FILE);
            Files.deleteIfExists(reproducer);
            Files.deleteIfExists(unverified);
            if (reproducerSql != null) {
                Files.writeString(STATUS_DONE.equals(status) ? reproducer : unverified, reproducerSql);
            }
            ObjectNode meta = (ObjectNode) objectMapper.readTree(directory.resolve(META_FILE).toFile());
            meta.put("status", status);
            ObjectNode node = objectMapper.valueToTree(reduction);
            node.put("reducedAt", Instant.now().toString());
            meta.set("reduction", node);
            writeMeta(directory, meta);
        } catch (IOException e) {
            throw new UncheckedIOException("Could not store reduction of " + directory, e);
        } finally {
            JVM_LOCK.unlock();
        }
    }

    /** True if meta.json has a {@code refinement}, i.e. an LLM refinement ran before (whatever its outcome). */
    public boolean hasRefinement(Path directory) {
        try {
            return objectMapper.readTree(directory.resolve(META_FILE).toFile()).has("refinement");
        } catch (IOException e) {
            throw new UncheckedIOException("Could not read " + directory.resolve(META_FILE), e);
        }
    }

    /**
     * Stores the outcome of an LLM refinement of an existing reproducer under {@code refinement} in meta.json. Unlike
     * {@link #storeReduction}, it never deletes anything: reproducer.sql is only replaced if {@code reproducerSql} is
     * given, i.e. if the refinement found a smaller reproducer that passed every check. The status stays as it is.
     */
    public void storeRefinement(Path directory, String reproducerSql, Map<String, Object> refinement) {
        JVM_LOCK.lock();
        try (FileChannel channel = FileChannel.open(root.resolve(LOCK_FILE),
                StandardOpenOption.CREATE, StandardOpenOption.WRITE);
             FileLock ignored = channel.lock()) {
            if (reproducerSql != null) {
                Files.writeString(directory.resolve(REPRODUCER_FILE), reproducerSql);
            }
            ObjectNode meta = (ObjectNode) objectMapper.readTree(directory.resolve(META_FILE).toFile());
            ObjectNode node = objectMapper.valueToTree(refinement);
            node.put("refinedAt", Instant.now().toString());
            meta.set("refinement", node);
            writeMeta(directory, meta);
        } catch (IOException e) {
            throw new UncheckedIOException("Could not store refinement of " + directory, e);
        } finally {
            JVM_LOCK.unlock();
        }
    }

    /** meta.json of a registered bug, as stored on disk. */
    public JsonNode meta(Path directory) {
        try {
            return objectMapper.readTree(directory.resolve(META_FILE).toFile());
        } catch (IOException e) {
            throw new UncheckedIOException("Could not read " + directory.resolve(META_FILE), e);
        }
    }

    /** The stored triage, or null if the bug was not triaged yet. */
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

    /** Stores the triage under {@code triage} in meta.json. */
    public void storeTriage(Path directory, Triage triage) {
        ObjectNode node = objectMapper.valueToTree(triage.toMeta());
        node.put("triagedAt", Instant.now().toString());
        updateMeta(directory, "triage", node);
    }

    /** Stores the GitHub issue (number, url, ...) or the outcome of the last issue run under {@code issue}. */
    public void storeIssue(Path directory, Map<String, Object> issue) {
        ObjectNode node = objectMapper.valueToTree(issue);
        node.put("updatedAt", Instant.now().toString());
        updateMeta(directory, "issue", node);
    }

    private void updateMeta(Path directory, String field, JsonNode value) {
        JVM_LOCK.lock();
        try (FileChannel channel = FileChannel.open(root.resolve(LOCK_FILE),
                StandardOpenOption.CREATE, StandardOpenOption.WRITE);
             FileLock ignored = channel.lock()) {
            ObjectNode meta = (ObjectNode) objectMapper.readTree(directory.resolve(META_FILE).toFile());
            meta.set(field, value);
            writeMeta(directory, meta);
        } catch (IOException e) {
            throw new UncheckedIOException("Could not store " + field + " of " + directory, e);
        } finally {
            JVM_LOCK.unlock();
        }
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
        Path tmp = directory.resolve(META_FILE + ".tmp");
        objectMapper.writeValue(tmp.toFile(), meta);
        Files.move(tmp, directory.resolve(META_FILE), StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
    }
}
