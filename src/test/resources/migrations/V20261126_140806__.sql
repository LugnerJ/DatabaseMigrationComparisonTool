DROP TABLE IF EXISTS "project_logs";
DROP TABLE IF EXISTS "task_assignments";
DROP TABLE IF EXISTS "tasks";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "users_app";
DROP TABLE IF EXISTS "departments";
DROP ROLE IF EXISTS "manager_user";
DROP ROLE IF EXISTS "viewer_user";
CREATE TABLE "departments" (
    "id" INTEGER PRIMARY KEY,
    "name" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "users_app" (
    "id" INTEGER PRIMARY KEY,
    "username" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "projects" (
    "id" INTEGER PRIMARY KEY,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "owner_id" INTEGER REFERENCES "users_app"("id"),
    "budget" NUMERIC(15, 2),
    "deadline" TIMESTAMP
);
CREATE TABLE "tasks" (
    "id" INTEGER PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "task_name" TEXT NOT NULL,
    "priority" INTEGER,
    "status" TEXT NOT NULL,
    "estimated_hours" INTEGER
);
CREATE TABLE "task_assignments" (
    "id" INTEGER PRIMARY KEY,
    "task_id" INTEGER REFERENCES "tasks"("id"),
    "user_id" INTEGER REFERENCES "users_app"("id"),
    "assigned_date" DATE DEFAULT CURRENT_DATE
);
CREATE TABLE "project_logs" (
    "id" INTEGER PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "log_entry" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE "manager_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "viewer_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON "departments" TO "manager_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "users_app" TO "manager_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "projects" TO "manager_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "tasks" TO "manager_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "task_assignments" TO "manager_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "project_logs" TO "manager_user";
GRANT SELECT ON "departments" TO "viewer_user";
GRANT SELECT ON "users_app" TO "viewer_user";
GRANT SELECT ON "projects" TO "viewer_user";
GRANT SELECT ON "tasks" TO "viewer_user";
GRANT SELECT ON "task_assignments" TO "viewer_user";
GRANT SELECT ON "project_logs" TO "viewer_user";
INSERT INTO "departments" VALUES (1, 'Engineering', 'ENG', CURRENT_TIMESTAMP);
INSERT INTO "departments" VALUES (2, 'Marketing', 'MKT', CURRENT_TIMESTAMP);
INSERT INTO "departments" VALUES (3, 'HR', 'HRD', CURRENT_TIMESTAMP);
INSERT INTO "users_app" VALUES (1, 'alice', 'alice@company.com', 1, TRUE, CURRENT_TIMESTAMP);
INSERT INTO "users_app" VALUES (2, 'bob', 'bob@company.com', 2, TRUE, CURRENT_TIMESTAMP);
INSERT INTO "users_app" VALUES (3, 'charlie', 'charlie@company.com', 1, TRUE, CURRENT_TIMESTAMP);
INSERT INTO "projects" VALUES (101, 'Database Migration', 'Migrate DB to Postgres 16', 1, 50000.00, '2025-12-31 23:59:59');
INSERT INTO "projects" VALUES (102, 'Marketing Campaign', 'Q4 Strategy', 2, 25000.00, '2025-11-30 23:59:59');
INSERT INTO "tasks" VALUES (1, 101, 'Cleanup Schemas', 1, 'IN_PROGRESS', 20);
INSERT INTO "tasks" VALUES (2, 101, 'Index Optimization', 2, 'OPEN', 40);
INSERT INTO "tasks" VALUES (3, 102, 'Ad Creative', 1, 'OPEN', 15);
INSERT INTO "task_assignments" VALUES (1, 1, 1, CURRENT_DATE);
INSERT INTO "task_assignments" VALUES (2, 2, 3, CURRENT_DATE);
INSERT INTO "task_assignments" VALUES (3, 3, 2, CURRENT_DATE);
INSERT INTO "project_logs" VALUES (1, 101, 'Initialized project schema', CURRENT_TIMESTAMP);
INSERT INTO "project_logs" VALUES (2, 101, 'Assigned tasks to team members', CURRENT_TIMESTAMP);
INSERT INTO "project_logs" VALUES (3, 102, 'Project scope finalized', CURRENT_TIMESTAMP);
ALTER TABLE "projects" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "tasks" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "users_app" ADD COLUMN "phone_number" TEXT;
ALTER TABLE "departments" ADD COLUMN "location" TEXT DEFAULT 'Global';
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (4, 101, 'Added is_archived column');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (5, 102, 'Updated table structure for marketing');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (6, 101, 'System audit pass 1');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (7, 101, 'System audit pass 2');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (8, 102, 'Budget review initiated');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (9, 102, 'Budget review completed');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (10, 101, 'Final migration phase started');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (11, 101, 'Final migration phase ended');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (12, 102, 'Resource reallocation');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (13, 101, 'Cleanup temporary tables');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (14, 101, 'Performance benchmarking');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (15, 102, 'Data archival process');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (16, 101, 'Final sanity check');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (17, 102, 'Exporting project report');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (18, 101, 'Deployment to staging');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (19, 101, 'Validation report generated');
INSERT INTO "project_logs" (id, project_id, log_entry) VALUES (20, 101, 'Database ready for production');