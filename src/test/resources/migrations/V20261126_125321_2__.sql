DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "app_reporting_user";
CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "departments" (
    "id" INT PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget_code" INT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employees" (
    "id" INT PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255) UNIQUE,
    "department_id" INT REFERENCES "departments"("id"),
    "hire_date" DATE,
    "is_active" BOOLEAN DEFAULT TRUE,
    "salary_tier" INT
);
CREATE TABLE "projects" (
    "project_id" INT PRIMARY KEY,
    "project_name" VARCHAR(255),
    "start_date" DATE,
    "end_date" DATE,
    "client_name" VARCHAR(255),
    "priority_level" INT
);
CREATE TABLE "project_assignments" (
    "assignment_id" INT PRIMARY KEY,
    "project_id" INT REFERENCES "projects"("project_id"),
    "employee_id" INT REFERENCES "employees"("id"),
    "role_description" TEXT,
    "hours_allocated" INT
);
CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "employee_id" INT,
    "action_type" VARCHAR(50),
    "performed_at" TIMESTAMP,
    "old_value" TEXT,
    "new_value" TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO "app_reporting_user";
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "db_admin_user";
ALTER TABLE "departments" ADD COLUMN "head_of_dept" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "is_remote_friendly" BOOLEAN;
ALTER TABLE "departments" ADD COLUMN "operating_region" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "internal_rating" INT;
ALTER TABLE "employees" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "job_title" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "office_phone" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "mobile_phone" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "street_address" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "city" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "postal_code" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "country" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "bank_account_number" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "is_internal" BOOLEAN;
ALTER TABLE "projects" ADD COLUMN "budget_total" INT;
ALTER TABLE "projects" ADD COLUMN "manager_id" INT;
ALTER TABLE "projects" ADD COLUMN "project_phase" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "risk_assessment" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "completion_percentage" INT;
ALTER TABLE "projects" ADD COLUMN "vendor_name" VARCHAR(255);
ALTER TABLE "project_assignments" ADD COLUMN "assigned_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "is_lead" BOOLEAN;
ALTER TABLE "project_assignments" ADD COLUMN "performance_review" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "remote_days" INT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "user_who_modified" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "employee_audit_logs" ADD COLUMN "session_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "comment_field" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_system_generated" BOOLEAN;
ALTER TABLE "departments" ADD COLUMN "secondary_location" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "is_active" BOOLEAN;
ALTER TABLE "departments" ADD COLUMN "managed_by_id" INT;
ALTER TABLE "departments" ADD COLUMN "founding_date" DATE;
ALTER TABLE "departments" ADD COLUMN "tags" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "suffix" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "preferred_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "languages_spoken" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "termination_date" DATE;
ALTER TABLE "projects" ADD COLUMN "estimated_hours" INT;
ALTER TABLE "projects" ADD COLUMN "actual_hours" INT;
ALTER TABLE "projects" ADD COLUMN "milestone_count" INT;
ALTER TABLE "projects" ADD COLUMN "tag_category" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "documentation_url" VARCHAR(255);
ALTER TABLE "project_assignments" ADD COLUMN "work_location_id" INT;
ALTER TABLE "project_assignments" ADD COLUMN "is_external_contractor" BOOLEAN;
ALTER TABLE "project_assignments" ADD COLUMN "billing_rate" INT;
ALTER TABLE "project_assignments" ADD COLUMN "currency_code" VARCHAR(10);
ALTER TABLE "employee_audit_logs" ADD COLUMN "error_message" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "module_name" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "severity_level" INT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "device_id" VARCHAR(100)