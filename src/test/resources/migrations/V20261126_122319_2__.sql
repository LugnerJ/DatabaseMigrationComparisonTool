DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "departments";
DROP TABLE IF EXISTS "employees";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "app_report_user";
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "is_active" BOOLEAN DEFAULT TRUE,
    "salary_base" DECIMAL(12, 2),
    "department_id" INTEGER
);
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(100) NOT NULL,
    "budget_allocation" DECIMAL(15, 2),
    "location_code" VARCHAR(10)
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(200) NOT NULL,
    "start_date" DATE,
    "deadline" DATE,
    "budget" DECIMAL(15, 2),
    "status" VARCHAR(50)
);
CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER NOT NULL,
    "project_id" INTEGER NOT NULL,
    "role_description" TEXT,
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employee_audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER,
    "action_type" VARCHAR(50),
    "changed_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "details" TEXT
);
CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_report_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "employees" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "departments" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "projects" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "project_assignments" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "employee_audit_logs" TO "db_admin_user";
GRANT SELECT ON TABLE "employees" TO "app_report_user";
GRANT SELECT ON TABLE "departments" TO "app_report_user";
GRANT SELECT ON TABLE "projects" TO "app_report_user";
GRANT SELECT ON TABLE "project_assignments" TO "app_report_user";
INSERT INTO "departments" ("name", "budget_allocation", "location_code") VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO "departments" ("name", "budget_allocation", "location_code") VALUES ('Marketing', 250000.00, 'LA');
INSERT INTO "departments" ("name", "budget_allocation", "location_code") VALUES ('Sales', 300000.00, 'CHI');
INSERT INTO "employees" ("first_name", "last_name", "email", "salary_base", "department_id") VALUES ('Alice', 'Smith', 'alice@example.com', 95000.00, 1);
INSERT INTO "employees" ("first_name", "last_name", "email", "salary_base", "department_id") VALUES ('Bob', 'Johnson', 'bob@example.com', 85000.00, 1);
INSERT INTO "employees" ("first_name", "last_name", "email", "salary_base", "department_id") VALUES ('Charlie', 'Davis', 'charlie@example.com', 70000.00, 2);
INSERT INTO "employees" ("first_name", "last_name", "email", "salary_base", "department_id") VALUES ('Diana', 'Evans', 'diana@example.com', 75000.00, 3);
INSERT INTO "projects" ("title", "start_date", "deadline", "budget", "status") VALUES ('Database Migration', '2024-01-01', '2024-12-31', 100000.00, 'In Progress');
INSERT INTO "projects" ("title", "start_date", "deadline", "budget", "status") VALUES ('Mobile App Redesign', '2024-02-15', '2024-08-30', 50000.00, 'Planned');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role_description") VALUES (1, 1, 'Lead Architect');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role_description") VALUES (2, 1, 'Database Developer');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role_description") VALUES (3, 2, 'UI Designer');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "details") VALUES (1, 'CREATE', 'New employee Alice created');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "details") VALUES (2, 'CREATE', 'New employee Bob created');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "details") VALUES (3, 'CREATE', 'New employee Charlie created');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "details") VALUES (4, 'CREATE', 'New employee Diana created');
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "home_address" TEXT;
ALTER TABLE "employees" ADD COLUMN "emergency_contact_phone" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "security_clearance_level" INTEGER DEFAULT 1;
ALTER TABLE "employees" ADD COLUMN "preferred_language" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "departments" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "is_internal" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "floor_number" INTEGER;
ALTER TABLE "departments" ADD COLUMN "cost_center_code" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "operational_status" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "priority_level" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "estimated_hours" INTEGER;
ALTER TABLE "projects" ADD COLUMN "actual_hours" INTEGER;
ALTER TABLE "projects" ADD COLUMN "project_manager_id" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "is_primary_assignment" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "allocation_percentage" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "end_date" DATE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "employee_audit_logs" ADD COLUMN "browser_user_agent" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "previous_value" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "new_value" TEXT;
ALTER TABLE "employees" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "bank_account_number" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "contract_type" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "termination_date" DATE;
ALTER TABLE "departments" ADD COLUMN "building_name" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "is_support_department" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "regional_office_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "is_active_project" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "vendor_contact_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "milestone_count" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "reporting_to_employee_id" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "task_priority" VARCHAR(20);
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "severity_level" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "social_security_number_encrypted" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "education_level" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "years_of_experience" INTEGER;
ALTER TABLE "employees" ADD COLUMN "certification_code" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "external_audit_contact" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "legacy_id" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "internal_project_code" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "risk_assessment_score" INTEGER;
ALTER TABLE "projects" ADD COLUMN "sustainability_certified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "time_tracking_enabled" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "approval_required" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "user_session_id" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "last_password_reset" TIMESTAMP;
ALTER TABLE "employees" ADD COLUMN "mfa_enabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "last_audit_date" TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "archived_date" TIMESTAMP;
ALTER TABLE "project_assignments" ADD COLUMN "review_date" TIMESTAMP;
ALTER TABLE "employee_audit_logs" ADD COLUMN "error_code" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "linkedin_profile_url" TEXT;
ALTER TABLE "departments" ADD COLUMN "headcount_limit" INTEGER;
ALTER TABLE "projects" ADD COLUMN "website_url" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "performance_rating" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "session_token" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "job_title" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "is_remote_friendly" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "project_scope" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "special_instruction" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_batch_action" BOOLEAN DEFAULT FALSE