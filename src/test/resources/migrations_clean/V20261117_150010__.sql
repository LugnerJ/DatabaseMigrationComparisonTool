DROP TABLE IF EXISTS "project_tasks";
DROP TABLE IF EXISTS "project_members";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "users";
DROP USER IF EXISTS "app_manager";
DROP USER IF EXISTS "app_reporter";

CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "last_login" TIMESTAMP,
    "login_count" INTEGER DEFAULT 0,
    "preferred_language" VARCHAR(10),
    "timezone" VARCHAR(50)
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "owner_id" INTEGER NOT NULL REFERENCES "users"("id"),
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "status" VARCHAR(50) DEFAULT 'draft',
    "budget" NUMERIC(15, 2),
    "start_date" DATE,
    "end_date" DATE,
    "priority" INTEGER DEFAULT 1,
    "is_public" BOOLEAN DEFAULT FALSE,
    "category" VARCHAR(100)
);

CREATE TABLE "project_members" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER NOT NULL REFERENCES "projects"("id"),
    "user_id" INTEGER NOT NULL REFERENCES "users"("id"),
    "role" VARCHAR(50),
    "joined_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_admin" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "project_tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER NOT NULL REFERENCES "projects"("id"),
    "assigned_to" INTEGER REFERENCES "users"("id"),
    "title" VARCHAR(255) NOT NULL,
    "details" TEXT,
    "due_date" TIMESTAMP,
    "completion_date" TIMESTAMP,
    "status" VARCHAR(50) DEFAULT 'todo',
    "effort_estimate" INTEGER,
    "actual_effort" INTEGER,
    "is_blocked" BOOLEAN DEFAULT FALSE,
    "blocker_reason" TEXT
);

CREATE USER "app_manager" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_reporter" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "users" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "projects" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "project_members" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "project_tasks" TO "app_manager";

GRANT SELECT ON TABLE "users" TO "app_reporter";
GRANT SELECT ON TABLE "projects" TO "app_reporter";
GRANT SELECT ON TABLE "project_members" TO "app_reporter";
GRANT SELECT ON TABLE "project_tasks" TO "app_reporter";

ALTER TABLE "users" ADD COLUMN "department" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "users" ADD COLUMN "bio" TEXT;
ALTER TABLE "users" ADD COLUMN "avatar_url" VARCHAR(500);
ALTER TABLE "users" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "archive_date" TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "company_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "confidentiality_level" INTEGER DEFAULT 1;
ALTER TABLE "projects" ADD COLUMN "tags" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "created_by" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "updated_by" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "dependency_id" INTEGER;

INSERT INTO "users" ("username", "email", "preferred_language", "timezone") VALUES ('admin_user', 'admin@corp.com', 'en', 'UTC');
INSERT INTO "users" ("username", "email", "preferred_language", "timezone") VALUES ('guest_user', 'guest@corp.com', 'en', 'UTC');

INSERT INTO "projects" ("owner_id", "name", "description", "status", "budget") VALUES (1, 'Alpha Project', 'Core architecture migration', 'active', 50000.00);
INSERT INTO "projects" ("owner_id", "name", "description", "status", "budget") VALUES (1, 'Beta Project', 'UI/UX revamp', 'planning', 25000.00);

INSERT INTO "project_tasks" ("project_id", "assigned_to", "title", "status") VALUES (1, 1, 'Initial setup', 'done');
INSERT INTO "project_tasks" ("project_id", "assigned_to", "title", "status") VALUES (1, 2, 'Data mapping', 'in_progress');
INSERT INTO "project_tasks" ("project_id", "assigned_to", "title", "status") VALUES (2, 2, 'Design mockups', 'todo');

UPDATE "users" SET "login_count" = "login_count" + 1 WHERE "username" = 'admin_user';
UPDATE "projects" SET "status" = 'active' WHERE "name" = 'Beta Project';
UPDATE "project_tasks" SET "status" = 'completed' WHERE "title" = 'Initial setup';

DELETE FROM "project_tasks" WHERE "status" = 'todo' AND "project_id" = 1;

ALTER TABLE "users" ADD COLUMN "subscription_type" VARCHAR(50);
ALTER TABLE "users" ADD COLUMN "external_id" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "failure_count" INTEGER DEFAULT 0;
ALTER TABLE "users" ADD COLUMN "recovery_email" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "is_suspended" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "lead_engineer_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "target_market" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "compliance_status" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "internal_code" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "client_ref" VARCHAR(100);
ALTER TABLE "project_tasks" ADD COLUMN "complexity_score" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "verification_required" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_tasks" ADD COLUMN "test_case_id" VARCHAR(50);
ALTER TABLE "project_tasks" ADD COLUMN "is_external" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_tasks" ADD COLUMN "attachment_path" VARCHAR(500);

-- Finalizing infrastructure settings
UPDATE "projects" SET "compliance_status" = 'compliant' WHERE "status" = 'active';
UPDATE "project_tasks" SET "complexity_score" = 5 WHERE "status" = 'in_progress';