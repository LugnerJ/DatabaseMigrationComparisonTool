DROP TABLE IF EXISTS "project_members";
DROP TABLE IF EXISTS "task_assignments";
DROP TABLE IF EXISTS "tasks";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "users";
DROP ROLE IF EXISTS "admin_user";
DROP ROLE IF EXISTS "editor_user";
CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL UNIQUE,
    "email" VARCHAR(255) NOT NULL UNIQUE,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "login_count" INTEGER DEFAULT 0
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "budget" NUMERIC(15, 2),
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50) DEFAULT 'planned',
    "owner_id" INTEGER REFERENCES "users" ("id")
);
CREATE TABLE "tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects" ("id"),
    "title" VARCHAR(255) NOT NULL,
    "priority" INTEGER DEFAULT 1,
    "due_date" TIMESTAMP WITH TIME ZONE,
    "is_completed" BOOLEAN DEFAULT FALSE,
    "complexity_score" INTEGER
);
CREATE TABLE "task_assignments" (
    "id" SERIAL PRIMARY KEY,
    "task_id" INTEGER REFERENCES "tasks" ("id"),
    "user_id" INTEGER REFERENCES "users" ("id"),
    "assigned_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "project_members" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects" ("id"),
    "user_id" INTEGER REFERENCES "users" ("id"),
    "role" VARCHAR(50)
);
CREATE USER "admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "editor_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "users" TO "admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "projects" TO "admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "tasks" TO "admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "task_assignments" TO "admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "project_members" TO "admin_user";
GRANT SELECT, INSERT, UPDATE ON TABLE "tasks" TO "editor_user";
GRANT SELECT ON TABLE "projects" TO "editor_user";
GRANT SELECT ON TABLE "users" TO "editor_user";
INSERT INTO "users" ("username", "email", "first_name", "last_name") VALUES ('admin', 'admin@example.com', 'System', 'Admin');
INSERT INTO "users" ("username", "email", "first_name", "last_name") VALUES ('editor', 'editor@example.com', 'Content', 'Editor');
INSERT INTO "projects" ("name", "description", "budget", "status", "owner_id") VALUES ('Alpha Project', 'Initial enterprise migration', 50000.00, 'active', 1);
INSERT INTO "projects" ("name", "description", "budget", "status", "owner_id") VALUES ('Beta Project', 'Research and Development', 25000.00, 'planned', 1);
INSERT INTO "tasks" ("project_id", "title", "priority", "complexity_score") VALUES (1, 'Database Schema Design', 5, 10);
INSERT INTO "tasks" ("project_id", "title", "priority", "complexity_score") VALUES (1, 'User Authentication', 4, 8);
INSERT INTO "tasks" ("project_id", "title", "priority", "complexity_score") VALUES (2, 'Feasibility Study', 3, 5);
INSERT INTO "task_assignments" ("task_id", "user_id") VALUES (1, 2);
INSERT INTO "task_assignments" ("task_id", "user_id") VALUES (2, 2);
INSERT INTO "project_members" ("project_id", "user_id", "role") VALUES (1, 2, 'Lead');
ALTER TABLE "users" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "department" VARCHAR(100);
ALTER TABLE "tasks" ADD COLUMN "estimated_hours" NUMERIC(10, 2);
ALTER TABLE "projects" ADD COLUMN "created_by" INTEGER REFERENCES "users" ("id");
ALTER TABLE "projects" ADD COLUMN "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "task_assignments" ADD COLUMN "status" VARCHAR(20) DEFAULT 'assigned';
ALTER TABLE "projects" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "tasks" ADD COLUMN "category" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "projects" ADD COLUMN "priority_level" INTEGER DEFAULT 1;
ALTER TABLE "tasks" ADD COLUMN "reviewed_by" INTEGER REFERENCES "users" ("id");
ALTER TABLE "users" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "budget_currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "tasks" ADD COLUMN "tag_list" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "address" TEXT;
ALTER TABLE "projects" ADD COLUMN "location" VARCHAR(255);
ALTER TABLE "tasks" ADD COLUMN "is_billable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "users" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "projects" ADD COLUMN "compliance_level" VARCHAR(50);
ALTER TABLE "tasks" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "users" ADD COLUMN "profile_image_url" TEXT;
ALTER TABLE "projects" ADD COLUMN "internal_reference" VARCHAR(100);
ALTER TABLE "tasks" ADD COLUMN "last_modified_by" INTEGER REFERENCES "users" ("id");
ALTER TABLE "users" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "tags" VARCHAR(255);
ALTER TABLE "tasks" ADD COLUMN "dependency_id" INTEGER REFERENCES "tasks" ("id");
ALTER TABLE "users" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "projects" ADD COLUMN "stakeholders" TEXT;
ALTER TABLE "tasks" ADD COLUMN "attachments_count" INTEGER DEFAULT 0;
ALTER TABLE "users" ADD COLUMN "security_question" TEXT;
ALTER TABLE "projects" ADD COLUMN "phase" VARCHAR(50);
ALTER TABLE "tasks" ADD COLUMN "effort_estimate" NUMERIC(10, 2);
ALTER TABLE "users" ADD COLUMN "two_factor_enabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "risk_score" INTEGER;
ALTER TABLE "tasks" ADD COLUMN "feedback" TEXT;
ALTER TABLE "users" ADD COLUMN "last_password_change" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "projects" ADD COLUMN "contract_number" VARCHAR(100);
ALTER TABLE "tasks" ADD COLUMN "impact_score" INTEGER;
ALTER TABLE "users" ADD COLUMN "hire_date" DATE;
ALTER TABLE "projects" ADD COLUMN "owner_email" VARCHAR(255);
ALTER TABLE "tasks" ADD COLUMN "assigned_team" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "target_audience" VARCHAR(255);
ALTER TABLE "tasks" ADD COLUMN "completion_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "users" ADD COLUMN "signature" TEXT;
ALTER TABLE "projects" ADD COLUMN "project_type" VARCHAR(50);
ALTER TABLE "tasks" ADD COLUMN "resolution_notes" TEXT;
ALTER TABLE "users" ADD COLUMN "job_title" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "access_level" VARCHAR(50);
ALTER TABLE "tasks" ADD COLUMN "milestone_id" INTEGER;
ALTER TABLE "users" ADD COLUMN "timezone" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "folder_path" TEXT;
ALTER TABLE "tasks" ADD COLUMN "audit_log" TEXT;
ALTER TABLE "users" ADD COLUMN "is_system_user" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "logo_path" TEXT;
ALTER TABLE "tasks" ADD COLUMN "flagged" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "account_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "is_public" BOOLEAN DEFAULT TRUE;
ALTER TABLE "tasks" ADD COLUMN "auto_reminders" BOOLEAN DEFAULT TRUE;
ALTER TABLE "users" ADD COLUMN "temp_password" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "external_id" VARCHAR(100);
ALTER TABLE "tasks" ADD COLUMN "sprint_number" INTEGER;
ALTER TABLE "users" ADD COLUMN "manager_id" INTEGER REFERENCES "users" ("id");
ALTER TABLE "projects" ADD COLUMN "is_hidden" BOOLEAN DEFAULT FALSE;
ALTER TABLE "tasks" ADD COLUMN "archived_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "users" ADD COLUMN "custom_settings" TEXT;
ALTER TABLE "projects" ADD COLUMN "workflow_id" INTEGER;
ALTER TABLE "tasks" ADD COLUMN "parent_task_id" INTEGER REFERENCES "tasks" ("id");
ALTER TABLE "users" ADD COLUMN "last_activity" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "projects" ADD COLUMN "color_code" VARCHAR(7);
ALTER TABLE "tasks" ADD COLUMN "is_recurring" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "secondary_email" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "timezone_offset" INTEGER;
ALTER TABLE "tasks" ADD COLUMN "recurrence_pattern" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "notes" TEXT;
ALTER TABLE "projects" ADD COLUMN "is_template" BOOLEAN DEFAULT FALSE;
ALTER TABLE "tasks" ADD COLUMN "next_occurrence" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "users" ADD COLUMN "social_links" TEXT;
ALTER TABLE "projects" ADD COLUMN "is_client_facing" BOOLEAN DEFAULT TRUE;
ALTER TABLE "tasks" ADD COLUMN "reminder_sent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "status_message" TEXT;
ALTER TABLE "projects" ADD COLUMN "billing_code" VARCHAR(50);
ALTER TABLE "tasks" ADD COLUMN "task_type" VARCHAR(50);
ALTER TABLE "users" ADD COLUMN "theme_preference" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "archived_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "tasks" ADD COLUMN "owner_team_id" INTEGER;
ALTER TABLE "users" ADD COLUMN "login_ip" VARCHAR(45);
ALTER TABLE "projects" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "tasks" ADD COLUMN "is_urgent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "access_logs" TEXT;
ALTER TABLE "projects" ADD COLUMN "data_version" INTEGER DEFAULT 1;
ALTER TABLE "tasks" ADD COLUMN "work_stream" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "refresh_token" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "last_updated_by" INTEGER REFERENCES "users" ("id");
ALTER TABLE "tasks" ADD COLUMN "progress_percentage" INTEGER DEFAULT 0;
ALTER TABLE "users" ADD COLUMN "deleted_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "projects" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "tasks" ADD COLUMN "is_flagged_for_review" BOOLEAN DEFAULT FALSE;