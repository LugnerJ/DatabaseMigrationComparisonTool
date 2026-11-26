DROP TABLE IF EXISTS "project_tasks";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "users";
CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "login_count" INTEGER DEFAULT 0,
    "last_login" TIMESTAMP WITH TIME ZONE,
    "profile_data" TEXT
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "name" TEXT NOT NULL,
    "owner_id" INTEGER REFERENCES "users"("id"),
    "description" TEXT,
    "start_date" DATE,
    "end_date" DATE,
    "budget" NUMERIC(15, 2),
    "status" TEXT,
    "priority" INTEGER,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "project_tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "assigned_to" INTEGER REFERENCES "users"("id"),
    "title" TEXT NOT NULL,
    "description" TEXT,
    "due_date" TIMESTAMP WITH TIME ZONE,
    "completed" BOOLEAN DEFAULT FALSE,
    "estimated_hours" INTEGER,
    "actual_hours" INTEGER,
    "difficulty_level" TEXT
);
CREATE INDEX "idx_users_username" ON "users" ("username");
CREATE INDEX "idx_projects_owner" ON "projects" ("owner_id");
CREATE INDEX "idx_tasks_project" ON "project_tasks" ("project_id");
CREATE INDEX "idx_tasks_assignee" ON "project_tasks" ("assigned_to");
DROP ROLE IF EXISTS "app_manager";
DROP ROLE IF EXISTS "app_reporter";
CREATE ROLE "app_manager" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "app_reporter" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "users" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "projects" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "project_tasks" TO "app_manager";
GRANT SELECT ON TABLE "users" TO "app_reporter";
GRANT SELECT ON TABLE "projects" TO "app_reporter";
GRANT SELECT ON TABLE "project_tasks" TO "app_reporter";
INSERT INTO "users" ("username", "email", "profile_data") VALUES ('admin', 'admin@sys.local', 'Superuser account');
INSERT INTO "projects" ("name", "owner_id", "budget", "status") VALUES ('Alpha Project', 1, 100000.00, 'in_progress');
INSERT INTO "project_tasks" ("project_id", "title", "difficulty_level") VALUES (1, 'Setup DB', 'low');
INSERT INTO "project_tasks" ("project_id", "title", "difficulty_level") VALUES (1, 'Refactor Queries', 'high');
INSERT INTO "project_tasks" ("project_id", "title", "difficulty_level") VALUES (1, 'Documentation', 'medium');
ALTER TABLE "users" ADD COLUMN "theme_preference" TEXT DEFAULT 'light';
ALTER TABLE "users" ADD COLUMN "failed_login_attempts" INTEGER DEFAULT 0;
ALTER TABLE "users" ADD COLUMN "two_factor_enabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "last_modified" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "project_tasks" ADD COLUMN "created_by" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "tags" TEXT;
ALTER TABLE "users" ADD COLUMN "bio" TEXT;
ALTER TABLE "users" ADD COLUMN "avatar_url" TEXT;
ALTER TABLE "users" ADD COLUMN "phone_number" TEXT;
ALTER TABLE "projects" ADD COLUMN "tags" TEXT;
ALTER TABLE "projects" ADD COLUMN "metadata" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "notes" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "priority_score" INTEGER DEFAULT 0;
ALTER TABLE "users" ADD COLUMN "session_token" TEXT;
ALTER TABLE "projects" ADD COLUMN "visibility" TEXT DEFAULT 'private';
ALTER TABLE "project_tasks" ADD COLUMN "dependency_id" INTEGER;
ALTER TABLE "users" ADD COLUMN "account_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_tasks" ADD COLUMN "archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "otp_secret" TEXT;
ALTER TABLE "projects" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "is_milestone" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "projects" ADD COLUMN "template_id" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "external_ref" TEXT;
ALTER TABLE "users" ADD COLUMN "timezone" TEXT DEFAULT 'UTC';
ALTER TABLE "projects" ADD COLUMN "color_code" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "color_code" TEXT;
ALTER TABLE "users" ADD COLUMN "subscription_type" TEXT;
ALTER TABLE "projects" ADD COLUMN "auto_archive" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_tasks" ADD COLUMN "resolution_notes" TEXT;
ALTER TABLE "users" ADD COLUMN "email_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "access_level" INTEGER DEFAULT 0;
ALTER TABLE "project_tasks" ADD COLUMN "is_recurring" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "last_password_change" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "projects" ADD COLUMN "approval_status" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "verification_status" TEXT;
ALTER TABLE "users" ADD COLUMN "work_department" TEXT;
ALTER TABLE "projects" ADD COLUMN "client_name" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "iteration_id" INTEGER;
ALTER TABLE "users" ADD COLUMN "office_location" TEXT;
ALTER TABLE "projects" ADD COLUMN "department_id" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "estimation_confidence" INTEGER;
ALTER TABLE "users" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "region_code" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "workflow_state" TEXT;
ALTER TABLE "users" ADD COLUMN "hiring_date" DATE;
ALTER TABLE "projects" ADD COLUMN "launch_date" DATE;
ALTER TABLE "project_tasks" ADD COLUMN "completion_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "users" ADD COLUMN "social_links" TEXT;
ALTER TABLE "projects" ADD COLUMN "vendor_name" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "sub_task_count" INTEGER DEFAULT 0;
ALTER TABLE "users" ADD COLUMN "audit_log" TEXT;
ALTER TABLE "projects" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_tasks" ADD COLUMN "is_blocked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "preferences_json" TEXT;
ALTER TABLE "projects" ADD COLUMN "total_tasks" INTEGER DEFAULT 0;
ALTER TABLE "project_tasks" ADD COLUMN "last_updated_by" INTEGER;