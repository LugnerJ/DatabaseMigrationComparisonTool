DROP TABLE IF EXISTS "project_members";
DROP TABLE IF EXISTS "tasks";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "users";
DROP ROLE IF EXISTS "admin_user";
DROP ROLE IF EXISTS "read_only_user";

CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "last_login" TIMESTAMP,
    "preferences" JSON,
    "bio" TEXT
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "budget" NUMERIC(15, 2),
    "start_date" DATE,
    "end_date" DATE,
    "created_by" INTEGER REFERENCES "users"("id")
);

CREATE TABLE "tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "title" VARCHAR(255) NOT NULL,
    "status" VARCHAR(50),
    "priority" INTEGER,
    "due_date" TIMESTAMP,
    "assigned_to" INTEGER REFERENCES "users"("id"),
    "is_flagged" BOOLEAN DEFAULT FALSE,
    "estimated_hours" INTEGER
);

CREATE TABLE "project_members" (
    "project_id" INTEGER REFERENCES "projects"("id"),
    "user_id" INTEGER REFERENCES "users"("id"),
    "role" VARCHAR(100),
    "joined_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE "admin_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "read_only_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "admin_user";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "read_only_user";

INSERT INTO "users" ("username", "email", "bio") VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO "projects" ("name", "description", "budget") VALUES ('Alpha Project', 'High priority core infrastructure', 50000.00);
INSERT INTO "tasks" ("project_id", "title", "status", "priority") VALUES (1, 'Initialize Database', 'COMPLETED', 1);
INSERT INTO "tasks" ("project_id", "title", "status", "priority") VALUES (1, 'Configure Networking', 'IN_PROGRESS', 2);
INSERT INTO "tasks" ("project_id", "title", "status", "priority") VALUES (1, 'Security Audit', 'PENDING', 1);

ALTER TABLE "users" ADD COLUMN "department" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "priority_level" INTEGER;
ALTER TABLE "tasks" ADD COLUMN "notes" TEXT;

UPDATE "users" SET "department" = 'IT' WHERE "username" = 'admin';
UPDATE "projects" SET "priority_level" = 10 WHERE "name" = 'Alpha Project';
UPDATE "tasks" SET "notes" = 'Standard protocol required' WHERE "priority" = 1;

CREATE INDEX "idx_tasks_project" ON "tasks" ("project_id");
CREATE INDEX "idx_users_email" ON "users" ("email");
CREATE INDEX "idx_projects_name" ON "projects" ("name");

INSERT INTO "users" ("username", "email", "bio") VALUES ('dev1', 'dev1@sys.local', 'Junior Developer');
INSERT INTO "users" ("username", "email", "bio") VALUES ('dev2', 'dev2@sys.local', 'Senior Developer');

INSERT INTO "project_members" ("project_id", "user_id", "role") VALUES (1, 2, 'Developer');
INSERT INTO "project_members" ("project_id", "user_id", "role") VALUES (1, 3, 'Lead');

ALTER TABLE "tasks" ADD COLUMN "created_by_user_id" INTEGER REFERENCES "users"("id");
ALTER TABLE "tasks" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE "tasks" SET "created_by_user_id" = 1;

CREATE INDEX "idx_tasks_status" ON "tasks" ("status");
CREATE INDEX "idx_project_members_user" ON "project_members" ("user_id");

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Migration Part 2', 'PENDING', 3, 1);

UPDATE "users" SET "last_login" = CURRENT_TIMESTAMP WHERE "username" = 'admin';

ALTER TABLE "projects" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;

CREATE INDEX "idx_users_username" ON "users" ("username");

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Cleanup Old Data', 'PENDING', 5, 1);

UPDATE "tasks" SET "status" = 'DONE' WHERE "title" = 'Initialize Database';

ALTER TABLE "project_members" ADD COLUMN "is_lead" BOOLEAN DEFAULT FALSE;

UPDATE "project_members" SET "is_lead" = TRUE WHERE "user_id" = 3;

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Final Review', 'PENDING', 1, 1);

CREATE INDEX "idx_tasks_priority" ON "tasks" ("priority");

ALTER TABLE "users" ADD COLUMN "phone_number" VARCHAR(20);

UPDATE "users" SET "phone_number" = '555-0101' WHERE "username" = 'admin';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Documentation', 'PENDING', 4, 1);

ALTER TABLE "projects" ADD COLUMN "manager_id" INTEGER REFERENCES "users"("id");

UPDATE "projects" SET "manager_id" = 1 WHERE "name" = 'Alpha Project';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'QA Testing', 'PENDING', 2, 1);

CREATE INDEX "idx_projects_manager" ON "projects" ("manager_id");

ALTER TABLE "tasks" ADD COLUMN "review_score" INTEGER;

UPDATE "tasks" SET "review_score" = 10 WHERE "status" = 'DONE';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Deployment Prep', 'PENDING', 1, 1);

ALTER TABLE "users" ADD COLUMN "address" TEXT;

UPDATE "users" SET "address" = '123 Main St' WHERE "username" = 'admin';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Post-Launch Monitor', 'PENDING', 3, 1);

ALTER TABLE "projects" ADD COLUMN "tags" VARCHAR(255);

UPDATE "projects" SET "tags" = 'core,infra' WHERE "name" = 'Alpha Project';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Archive', 'PENDING', 5, 1);

CREATE INDEX "idx_tasks_assigned_to" ON "tasks" ("assigned_to");

ALTER TABLE "users" ADD COLUMN "salary_grade" INTEGER;

UPDATE "users" SET "salary_grade" = 5 WHERE "username" = 'admin';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Backups', 'PENDING', 1, 1);

ALTER TABLE "projects" ADD COLUMN "category" VARCHAR(50);

UPDATE "projects" SET "category" = 'Production' WHERE "name" = 'Alpha Project';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Logs Cleanup', 'PENDING', 4, 1);

CREATE INDEX "idx_projects_category" ON "projects" ("category");

ALTER TABLE "users" ADD COLUMN "employment_type" VARCHAR(20);

UPDATE "users" SET "employment_type" = 'Full-Time' WHERE "username" = 'admin';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Email Alerts', 'PENDING', 3, 1);

ALTER TABLE "projects" ADD COLUMN "is_public" BOOLEAN DEFAULT FALSE;

UPDATE "projects" SET "is_public" = TRUE WHERE "name" = 'Alpha Project';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'API Documentation', 'PENDING', 2, 1);

CREATE INDEX "idx_tasks_due_date" ON "tasks" ("due_date");

ALTER TABLE "users" ADD COLUMN "hire_date" DATE;

UPDATE "users" SET "hire_date" = '2023-01-01' WHERE "username" = 'admin';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'System Tuning', 'PENDING', 1, 1);

ALTER TABLE "projects" ADD COLUMN "version" VARCHAR(10);

UPDATE "projects" SET "version" = '1.0.0' WHERE "name" = 'Alpha Project';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Final Build', 'PENDING', 1, 1);

CREATE INDEX "idx_projects_version" ON "projects" ("version");

ALTER TABLE "users" ADD COLUMN "office_location" VARCHAR(100);

UPDATE "users" SET "office_location" = 'Headquarters' WHERE "username" = 'admin';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Release Note', 'PENDING', 2, 1);

ALTER TABLE "projects" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;

UPDATE "projects" SET "is_archived" = FALSE WHERE "name" = 'Alpha Project';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Feedback Cycle', 'PENDING', 3, 1);

CREATE INDEX "idx_tasks_title" ON "tasks" ("title");

ALTER TABLE "users" ADD COLUMN "security_clearance" INTEGER;

UPDATE "users" SET "security_clearance" = 5 WHERE "username" = 'admin';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Security Patch', 'PENDING', 1, 1);

ALTER TABLE "projects" ADD COLUMN "owner_department" VARCHAR(100);

UPDATE "projects" SET "owner_department" = 'IT' WHERE "name" = 'Alpha Project';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Testing phase 2', 'PENDING', 2, 1);

CREATE INDEX "idx_users_department" ON "users" ("department");

ALTER TABLE "users" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;

UPDATE "users" SET "is_remote" = TRUE WHERE "username" = 'admin';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Deployment', 'PENDING', 1, 1);

ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);

UPDATE "projects" SET "client_name" = 'Internal' WHERE "name" = 'Alpha Project';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Post-Launch cleanup', 'PENDING', 4, 1);

CREATE INDEX "idx_projects_client" ON "projects" ("client_name");

ALTER TABLE "users" ADD COLUMN "emergency_contact" VARCHAR(255);

UPDATE "users" SET "emergency_contact" = '112' WHERE "username" = 'admin';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'User Training', 'PENDING', 3, 1);

ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;

UPDATE "projects" SET "is_confidential" = TRUE WHERE "name" = 'Alpha Project';

INSERT INTO "tasks" ("project_id", "title", "status", "priority", "created_by_user_id") 
VALUES (1, 'Final Cleanup', 'PENDING', 5, 1);

CREATE INDEX "idx_tasks_is_flagged" ON "tasks" ("is_flagged")