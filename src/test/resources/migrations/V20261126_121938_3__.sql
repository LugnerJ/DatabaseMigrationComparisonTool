DROP TABLE IF EXISTS "project_members";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "departments";
DROP TABLE IF EXISTS "employees";
DROP USER IF EXISTS "app_service_user";
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "code" VARCHAR(50) UNIQUE NOT NULL,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "hire_date" DATE NOT NULL,
    "salary" NUMERIC(15, 2),
    "is_manager" BOOLEAN DEFAULT FALSE
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "budget" NUMERIC(20, 2),
    "start_date" DATE,
    "end_date" DATE,
    "priority" INTEGER DEFAULT 1
);
CREATE TABLE "project_members" (
    "project_id" INTEGER REFERENCES "projects"("id"),
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "role" VARCHAR(100),
    "assigned_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY ("project_id", "employee_id")
);
INSERT INTO "departments" ("name", "code") VALUES ('Engineering', 'ENG');
INSERT INTO "departments" ("name", "code") VALUES ('Human Resources', 'HR');
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "salary") VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2023-01-10', 85000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "salary") VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2023-02-15', 92000.00);
INSERT INTO "projects" ("title", "budget", "start_date", "end_date") VALUES ('Cloud Migration', 500000.00, '2024-01-01', '2024-12-31');
INSERT INTO "project_members" ("project_id", "employee_id", "role") VALUES (1, 1, 'Lead Developer');
INSERT INTO "project_members" ("project_id", "employee_id", "role") VALUES (1, 2, 'Systems Architect');
GRANT SELECT, INSERT, UPDATE, DELETE ON "departments" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "employees" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "projects" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "project_members" TO "app_service_user";
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "description" TEXT;
ALTER TABLE "projects" ADD COLUMN "is_public" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "location" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "last_updated" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "created_by" VARCHAR(100);
ALTER TABLE "project_members" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employees" ADD COLUMN "login_enabled" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "budget_cap" NUMERIC(20, 2);
ALTER TABLE "projects" ADD COLUMN "phase" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "address" TEXT;
ALTER TABLE "employees" ADD COLUMN "city" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "state" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "postal_code" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "country" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "employees" ADD COLUMN "gender" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "blood_type" VARCHAR(5);
ALTER TABLE "employees" ADD COLUMN "marital_status" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "linkedin_profile" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "github_profile" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "twitter_profile" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "portfolio_url" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "skills" TEXT;
ALTER TABLE "employees" ADD COLUMN "certifications" TEXT;
ALTER TABLE "employees" ADD COLUMN "languages" TEXT;
ALTER TABLE "employees" ADD COLUMN "biography" TEXT;
ALTER TABLE "employees" ADD COLUMN "employee_type" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "contract_end_date" DATE;
ALTER TABLE "employees" ADD COLUMN "office_location" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "remote_worker" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "bank_account_number" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "bank_routing_number" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "emergency_phone" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "owner_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "project_manager_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "status" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "complexity_score" INTEGER;
ALTER TABLE "projects" ADD COLUMN "risk_level" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "tags" TEXT;
ALTER TABLE "projects" ADD COLUMN "notes" TEXT;
ALTER TABLE "projects" ADD COLUMN "archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "parent_department_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "cost_center" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "region" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "office_phone" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "fax_number" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "website" VARCHAR(255);
ALTER TABLE "project_members" ADD COLUMN "hours_allocated" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "billing_rate" NUMERIC(10, 2);
ALTER TABLE "project_members" ADD COLUMN "notes" TEXT;
ALTER TABLE "project_members" ADD COLUMN "is_lead" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "start_date" DATE;
ALTER TABLE "project_members" ADD COLUMN "end_date" DATE;
ALTER TABLE "project_members" ADD COLUMN "vacation_days" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "performance_rating" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "training_completed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "clearance_level" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "access_card_id" VARCHAR(50);
ALTER TABLE "project_members" ADD COLUMN "laptop_serial" VARCHAR(100);
ALTER TABLE "project_members" ADD COLUMN "monitor_count" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "desk_id" VARCHAR(20);
ALTER TABLE "project_members" ADD COLUMN "seat_number" VARCHAR(10);
ALTER TABLE "project_members" ADD COLUMN "parking_spot" VARCHAR(20);
ALTER TABLE "project_members" ADD COLUMN "locker_id" VARCHAR(20);
ALTER TABLE "project_members" ADD COLUMN "alarm_code" VARCHAR(20);
ALTER TABLE "project_members" ADD COLUMN "security_clearance_date" DATE;
ALTER TABLE "project_members" ADD COLUMN "certification_expiry" DATE;
ALTER TABLE "project_members" ADD COLUMN "compliance_status" VARCHAR(50);
ALTER TABLE "project_members" ADD COLUMN "audited_by" VARCHAR(100);
ALTER TABLE "project_members" ADD COLUMN "audit_date" DATE;
ALTER TABLE "project_members" ADD COLUMN "review_frequency" VARCHAR(50);
ALTER TABLE "project_members" ADD COLUMN "next_review_date" DATE;
ALTER TABLE "project_members" ADD COLUMN "previous_role" VARCHAR(100);
ALTER TABLE "project_members" ADD COLUMN "promotion_track" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "mentee_id" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "mentor_id" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "internal_rating" NUMERIC(3, 2);
ALTER TABLE "project_members" ADD COLUMN "peer_feedback" TEXT;
ALTER TABLE "project_members" ADD COLUMN "management_feedback" TEXT;
ALTER TABLE "project_members" ADD COLUMN "goals" TEXT;
ALTER TABLE "project_members" ADD COLUMN "achievements" TEXT;
ALTER TABLE "project_members" ADD COLUMN "development_plan" TEXT;
ALTER TABLE "project_members" ADD COLUMN "training_needs" TEXT;
ALTER TABLE "project_members" ADD COLUMN "career_interests" TEXT;
ALTER TABLE "project_members" ADD COLUMN "availability_status" VARCHAR(50);
ALTER TABLE "project_members" ADD COLUMN "project_phase_focus" VARCHAR(50);
ALTER TABLE "project_members" ADD COLUMN "time_zone_offset" INTEGER;
ALTER TABLE "project_members" ADD COLUMN "preferred_communication" VARCHAR(50)