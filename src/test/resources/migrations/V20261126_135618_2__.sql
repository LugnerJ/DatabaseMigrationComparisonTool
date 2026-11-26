DROP TABLE IF EXISTS "project_members";
DROP TABLE IF EXISTS "task_assignments";
DROP TABLE IF EXISTS "tasks";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "users";
DROP USER IF EXISTS "app_admin";
DROP USER IF EXISTS "app_reporter";

CREATE USER "app_admin" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_reporter" WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "login_count" INTEGER DEFAULT 0,
    "last_login" TIMESTAMP,
    "bio" TEXT,
    "profile_picture_url" VARCHAR(500),
    "preferences" JSON
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "owner_id" INTEGER REFERENCES "users"("id"),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "budget" NUMERIC(15, 2),
    "status" VARCHAR(50),
    "is_public" BOOLEAN DEFAULT FALSE,
    "metadata" JSON
);

CREATE TABLE "tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "priority" INTEGER,
    "due_date" TIMESTAMP,
    "completed_at" TIMESTAMP,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "task_type" VARCHAR(100),
    "effort_estimate" INTEGER,
    "is_milestone" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "project_members" (
    "project_id" INTEGER REFERENCES "projects"("id"),
    "user_id" INTEGER REFERENCES "users"("id"),
    "role" VARCHAR(100),
    "joined_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY ("project_id", "user_id")
);

CREATE TABLE "task_assignments" (
    "task_id" INTEGER REFERENCES "tasks"("id"),
    "user_id" INTEGER REFERENCES "users"("id"),
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "hours_allocated" INTEGER,
    PRIMARY KEY ("task_id", "user_id")
);

ALTER TABLE "users" ADD COLUMN "middle_name" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "department" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "projects" ADD COLUMN "region" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "category" VARCHAR(100);
ALTER TABLE "tasks" ADD COLUMN "dependency_task_id" INTEGER;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "app_admin";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "app_reporter";

INSERT INTO "users" ("username", "email", "bio") VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO "projects" ("name", "description", "status") VALUES ('Migration Project', 'Initial database setup', 'active');
INSERT INTO "tasks" ("project_id", "title", "priority") VALUES (1, 'Setup Schema', 1);

CREATE TABLE "audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "event_type" VARCHAR(100),
    "table_name" VARCHAR(100),
    "row_id" INTEGER,
    "performed_by" VARCHAR(255),
    "timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "old_data" JSON,
    "new_data" JSON
);

ALTER TABLE "audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "audit_logs" ADD COLUMN "user_agent" VARCHAR(1024);
ALTER TABLE "audit_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "audit_logs" ADD COLUMN "success" BOOLEAN;
ALTER TABLE "audit_logs" ADD COLUMN "error_message" TEXT;
ALTER TABLE "audit_logs" ADD COLUMN "execution_time_ms" INTEGER;

CREATE TABLE "configurations" (
    "key" VARCHAR(255) PRIMARY KEY,
    "value" TEXT,
    "description" TEXT,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_editable" BOOLEAN DEFAULT TRUE
);

INSERT INTO "configurations" ("key", "value") VALUES ('maintenance_mode', 'false');
INSERT INTO "configurations" ("key", "value") VALUES ('max_connections', '100');
INSERT INTO "configurations" ("key", "value") VALUES ('default_timezone', 'UTC');

CREATE TABLE "tags" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(100) UNIQUE
);

CREATE TABLE "project_tags" (
    "project_id" INTEGER REFERENCES "projects"("id"),
    "tag_id" INTEGER REFERENCES "tags"("id")
);

CREATE TABLE "notifications" (
    "id" SERIAL PRIMARY KEY,
    "user_id" INTEGER REFERENCES "users"("id"),
    "message" TEXT,
    "is_read" BOOLEAN DEFAULT FALSE,
    "sent_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE "notifications" ADD COLUMN "category" VARCHAR(50);
ALTER TABLE "notifications" ADD COLUMN "priority" INTEGER;
ALTER TABLE "notifications" ADD COLUMN "delivery_method" VARCHAR(50);
ALTER TABLE "notifications" ADD COLUMN "retry_count" INTEGER;

CREATE TABLE "sessions" (
    "session_id" VARCHAR(255) PRIMARY KEY,
    "user_id" INTEGER REFERENCES "users"("id"),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "last_active" TIMESTAMP,
    "device_info" TEXT
);

CREATE TABLE "api_keys" (
    "id" SERIAL PRIMARY KEY,
    "user_id" INTEGER REFERENCES "users"("id"),
    "key_hash" VARCHAR(255),
    "expires_at" TIMESTAMP,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "comments" (
    "id" SERIAL PRIMARY KEY,
    "task_id" INTEGER REFERENCES "tasks"("id"),
    "user_id" INTEGER REFERENCES "users"("id"),
    "content" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "attachments" (
    "id" SERIAL PRIMARY KEY,
    "task_id" INTEGER REFERENCES "tasks"("id"),
    "file_path" VARCHAR(1024),
    "file_size" INTEGER,
    "uploaded_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE "attachments" ADD COLUMN "mime_type" VARCHAR(100);
ALTER TABLE "attachments" ADD COLUMN "original_filename" VARCHAR(255);
ALTER TABLE "attachments" ADD COLUMN "uploader_id" INTEGER REFERENCES "users"("id");

CREATE TABLE "feedback" (
    "id" SERIAL PRIMARY KEY,
    "user_id" INTEGER REFERENCES "users"("id"),
    "rating" INTEGER,
    "comment" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "system_health" (
    "id" SERIAL PRIMARY KEY,
    "service_name" VARCHAR(100),
    "status" VARCHAR(50),
    "last_check" TIMESTAMP,
    "uptime_seconds" INTEGER
);

CREATE TABLE "app_roles" (
    "role_id" SERIAL PRIMARY KEY,
    "role_name" VARCHAR(50) UNIQUE,
    "description" TEXT
);

CREATE TABLE "user_roles" (
    "user_id" INTEGER REFERENCES "users"("id"),
    "role_id" INTEGER REFERENCES "app_roles"("role_id")
);

INSERT INTO "app_roles" ("role_name", "description") VALUES ('super_admin', 'Full access');
INSERT INTO "app_roles" ("role_name", "description") VALUES ('editor', 'Can edit tasks');
INSERT INTO "app_roles" ("role_name", "description") VALUES ('viewer', 'Read only access');

CREATE TABLE "email_templates" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(100),
    "subject" VARCHAR(255),
    "body" TEXT
);

CREATE TABLE "system_locks" (
    "lock_key" VARCHAR(255) PRIMARY KEY,
    "acquired_by" VARCHAR(255),
    "acquired_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "request_metrics" (
    "id" SERIAL PRIMARY KEY,
    "endpoint" VARCHAR(255),
    "count" INTEGER,
    "average_response_time" NUMERIC(10, 4)
);

ALTER TABLE "request_metrics" ADD COLUMN "max_response_time" NUMERIC(10, 4);
ALTER TABLE "request_metrics" ADD COLUMN "min_response_time" NUMERIC(10, 4);
ALTER TABLE "request_metrics" ADD COLUMN "error_rate" NUMERIC(5, 2)