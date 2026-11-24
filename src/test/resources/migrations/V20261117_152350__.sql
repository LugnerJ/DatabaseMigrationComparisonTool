DROP TABLE IF EXISTS "project_members";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "users";
CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL UNIQUE,
    "email" VARCHAR(255) NOT NULL UNIQUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "full_name" VARCHAR(500),
    "department" VARCHAR(100),
    "phone_number" VARCHAR(50),
    "address" TEXT,
    "birth_date" DATE,
    "last_login" TIMESTAMP WITH TIME ZONE,
    "login_count" INTEGER DEFAULT 0,
    "failed_attempts" INTEGER DEFAULT 0,
    "preferences" TEXT,
    "bio" TEXT
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "budget" NUMERIC(15, 2),
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50),
    "priority" INTEGER,
    "manager_id" INTEGER,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_archived" BOOLEAN DEFAULT FALSE,
    "tags" TEXT,
    "client_name" VARCHAR(255),
    "location" VARCHAR(255),
    "notes" TEXT
);
CREATE TABLE "project_members" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER NOT NULL,
    "user_id" INTEGER NOT NULL,
    "role" VARCHAR(100),
    "joined_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_lead" BOOLEAN DEFAULT FALSE,
    "weekly_hours" INTEGER,
    "notes" TEXT,
    "assigned_by" INTEGER,
    "access_level" INTEGER
);
CREATE ROLE "app_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "read_only_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON "users" TO "read_only_user";
GRANT SELECT ON "projects" TO "read_only_user";
GRANT SELECT ON "project_members" TO "read_only_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "users" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "projects" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "project_members" TO "app_user";
GRANT USAGE, SELECT ON SEQUENCE "users_id_seq" TO "app_user";
GRANT USAGE, SELECT ON SEQUENCE "projects_id_seq" TO "app_user";
GRANT USAGE, SELECT ON SEQUENCE "project_members_id_seq" TO "app_user";
ALTER TABLE "users" ADD COLUMN "middle_name" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "employee_id" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "job_title" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "company_id" INTEGER;
ALTER TABLE "users" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "users" ADD COLUMN "office_location" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "profile_image_url" TEXT;
ALTER TABLE "users" ADD COLUMN "language" VARCHAR(10);
ALTER TABLE "users" ADD COLUMN "timezone" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "two_factor_enabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "verified_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "users" ADD COLUMN "password_reset_token" TEXT;
ALTER TABLE "users" ADD COLUMN "email_notifications" BOOLEAN DEFAULT TRUE;
ALTER TABLE "users" ADD COLUMN "sms_notifications" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "external_id" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "custom_metadata" TEXT;
ALTER TABLE "projects" ADD COLUMN "category" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "is_template" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "parent_project_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "risk_level" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "completion_percentage" INTEGER;
ALTER TABLE "projects" ADD COLUMN "approval_status" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "documentation_url" TEXT;
ALTER TABLE "projects" ADD COLUMN "repository_url" TEXT;
ALTER TABLE "projects" ADD COLUMN "slack_channel" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "jira_board_id" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "meeting_link" TEXT;
ALTER TABLE "projects" ADD COLUMN "training_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "compliance_type" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "owner_department" VARCHAR(100);
ALTER TABLE "project_members" ADD COLUMN "is_active_participant" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_members" ADD COLUMN "reporting_to" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "performance_rating" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "skill_level" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "assignment_status" VARCHAR(50);
ALTER TABLE "project_members" ADD COLUMN "offboarding_date" DATE;
ALTER TABLE "project_members" ADD COLUMN "review_cycle" VARCHAR(50);
ALTER TABLE "project_members" ADD COLUMN "feedback_notes" TEXT;
ALTER TABLE "project_members" ADD COLUMN "training_completed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "certification_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "internal_rating" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "is_remote" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_members" ADD COLUMN "time_zone_offset" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "contract_type" VARCHAR(50);
ALTER TABLE "project_members" ADD COLUMN "vacation_days_remaining" INTEGER;