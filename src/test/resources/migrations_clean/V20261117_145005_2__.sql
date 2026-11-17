DROP TABLE IF EXISTS "project_members";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "users";
DROP USER IF EXISTS "app_service_user";
CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL UNIQUE,
    "email" VARCHAR(255) NOT NULL UNIQUE,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "login_count" INTEGER DEFAULT 0,
    "last_login" TIMESTAMP WITH TIME ZONE
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "budget" NUMERIC(15, 2),
    "start_date" DATE,
    "end_date" DATE,
    "owner_id" INTEGER REFERENCES "users"("id"),
    "status" VARCHAR(50) DEFAULT 'draft',
    "priority" INTEGER DEFAULT 1,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "project_members" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER NOT NULL REFERENCES "projects"("id"),
    "user_id" INTEGER NOT NULL REFERENCES "users"("id"),
    "role" VARCHAR(50),
    "joined_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE ("project_id", "user_id")
);
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "users" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "projects" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "project_members" TO "app_service_user";
GRANT USAGE, SELECT ON SEQUENCE "users_id_seq" TO "app_service_user";
GRANT USAGE, SELECT ON SEQUENCE "projects_id_seq" TO "app_service_user";
GRANT USAGE, SELECT ON SEQUENCE "project_members_id_seq" TO "app_service_user";
INSERT INTO "users" ("username", "email", "first_name", "last_name") VALUES ('admin', 'admin@system.local', 'System', 'Administrator');
INSERT INTO "users" ("username", "email", "first_name", "last_name") VALUES ('dev_user', 'dev@system.local', 'Developer', 'User');
INSERT INTO "projects" ("name", "description", "budget", "owner_id", "status") VALUES ('Alpha', 'Initial migration project', 5000.00, 1, 'active');
INSERT INTO "projects" ("name", "description", "budget", "owner_id", "status") VALUES ('Beta', 'Secondary development cycle', 12000.50, 2, 'planning');
INSERT INTO "project_members" ("project_id", "user_id", "role") VALUES (1, 1, 'manager');
INSERT INTO "project_members" ("project_id", "user_id", "role") VALUES (1, 2, 'developer');
INSERT INTO "project_members" ("project_id", "user_id", "role") VALUES (2, 2, 'lead');
ALTER TABLE "users" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "department" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "employee_id" VARCHAR(50);
ALTER TABLE "users" ADD COLUMN "office_location" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "users" ADD COLUMN "fax_number" VARCHAR(20);
ALTER TABLE "users" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "users" ADD COLUMN "timezone" VARCHAR(50);
ALTER TABLE "users" ADD COLUMN "profile_url" TEXT;
ALTER TABLE "users" ADD COLUMN "bio" TEXT;
ALTER TABLE "projects" ADD COLUMN "is_public" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "tags" TEXT;
ALTER TABLE "projects" ADD COLUMN "repository_url" TEXT;
ALTER TABLE "projects" ADD COLUMN "documentation_url" TEXT;
ALTER TABLE "projects" ADD COLUMN "jira_key" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "slack_channel" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "contract_type" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "is_billable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "project_members" ADD COLUMN "access_level" INTEGER DEFAULT 1;
ALTER TABLE "project_members" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "contractor_status" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "weekly_hours_cap" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "assigned_desk" VARCHAR(50);
ALTER TABLE "project_members" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "project_members" ADD COLUMN "skill_tags" TEXT;
ALTER TABLE "project_members" ADD COLUMN "notes" TEXT;
ALTER TABLE "project_members" ADD COLUMN "performance_rating" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "last_review_date" DATE;
INSERT INTO "users" ("username", "email", "first_name", "last_name", "department") VALUES ('guest', 'guest@system.local', 'Guest', 'User', 'Public');
UPDATE "users" SET "is_active" = FALSE WHERE "username" = 'guest';
UPDATE "projects" SET "status" = 'completed' WHERE "id" = 1;
UPDATE "project_members" SET "access_level" = 5 WHERE "user_id" = 1;
INSERT INTO "users" ("username", "email", "first_name", "last_name") VALUES ('monitor', 'monitor@system.local', 'Service', 'Monitor');
INSERT INTO "projects" ("name", "budget") VALUES ('Monitoring', 0.00);
UPDATE "users" SET "login_count" = "login_count" + 1 WHERE "username" = 'admin';
UPDATE "users" SET "last_login" = CURRENT_TIMESTAMP WHERE "username" = 'admin';
DELETE FROM "project_members" WHERE "user_id" = 3;
INSERT INTO "project_members" ("project_id", "user_id", "role") VALUES (2, 1, 'observer');
ALTER TABLE "users" ADD COLUMN "secondary_email" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "alternate_phone" VARCHAR(20);
ALTER TABLE "users" ADD COLUMN "linkedin_profile" TEXT;
ALTER TABLE "users" ADD COLUMN "github_handle" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "twitter_handle" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "created_by_user_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "updated_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "projects" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "projects" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "archived_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "project_members" ADD COLUMN "team_lead_id" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "is_primary_contact" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "vacation_days_remaining" INTEGER DEFAULT 20;
ALTER TABLE "project_members" ADD COLUMN "has_signed_nda" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "training_completed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "clearance_level" VARCHAR(20);
ALTER TABLE "project_members" ADD COLUMN "emergency_notified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "is_full_time" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_members" ADD COLUMN "start_date" DATE;
ALTER TABLE "project_members" ADD COLUMN "end_date" DATE;
COMMIT;