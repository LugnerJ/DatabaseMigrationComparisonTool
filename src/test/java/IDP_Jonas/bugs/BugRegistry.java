package IDP_Jonas.bugs;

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
import java.util.concurrent.locks.ReentrantLock;

/**
 * One folder per bug signature: {@code <root>/<signature-id>/} with {@code meta.json}, {@code original.sql} and later
 * {@code reproducer.sql}.
 * <p>
 * {@link Files#createDirectory} is the claim: only the first migration with a new signature creates the folder and
 * stores its SQL. Later hits only add their migration name to meta.json and increase the counter (each migration is
 * counted once, so reruns and repeated fills don't inflate it). All changes happen under a lock that is shared by all
 * threads of this JVM and, via a file lock, by other JVMs, so a later hit never sees a half-written folder.
 */
public class BugRegistry {

    public static final String META_FILE = "meta.json";
    public static final String ORIGINAL_FILE = "original.sql";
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
        Path directory = root.resolve(id);
        JVM_LOCK.lock();
        try {
            Files.createDirectories(root);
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

    private ObjectNode newMeta(BugSignature signature, String migrationName, String details) {
        ObjectNode meta = objectMapper.createObjectNode();
        meta.put("signatureId", signature.id());
        meta.put("kind", signature.kind().name());
        meta.put("canonical", signature.canonical());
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
