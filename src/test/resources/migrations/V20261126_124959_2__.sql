DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_migrator";
DROP USER IF EXISTS "app_reporter";
CREATE USER "db_migrator" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_reporter" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "departments" (
    "department_id" SERIAL PRIMARY KEY,
    "name" TEXT NOT NULL,
    "budget" NUMERIC(15, 2),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employees" (
    "employee_id" SERIAL PRIMARY KEY,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "email" TEXT UNIQUE NOT NULL,
    "department_id" INTEGER REFERENCES "departments"("department_id"),
    "hire_date" DATE,
    "salary" NUMERIC(12, 2),
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "projects" (
    "project_id" SERIAL PRIMARY KEY,
    "project_name" TEXT NOT NULL,
    "start_date" DATE,
    "deadline" DATE,
    "status" TEXT
);
CREATE TABLE "project_assignments" (
    "assignment_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("employee_id"),
    "project_id" INTEGER REFERENCES "projects"("project_id"),
    "role" TEXT,
    "assigned_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER,
    "change_description" TEXT,
    "changed_by" TEXT,
    "changed_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO "db_migrator";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "app_reporter";
INSERT INTO "departments" ("name", "budget") VALUES ('Engineering', 500000.00);
INSERT INTO "departments" ("name", "budget") VALUES ('Human Resources', 150000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary") VALUES ('John', 'Doe', 'john.doe@company.com', 1, 85000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary") VALUES ('Jane', 'Smith', 'jane.smith@company.com', 2, 75000.00);
INSERT INTO "projects" ("project_name", "status") VALUES ('Database Migration', 'In Progress');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (1, 1, 'Lead Developer');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (1, 'Initial record creation', 'system');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (2, 'Initial record creation', 'system');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (1, 'Salary update', 'admin');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (2, 'Department transfer', 'admin');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (1, 'Project assignment', 'manager');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (2, 'Added to project team', 'manager');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (1, 'Annual review completed', 'hr');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (2, 'Benefits enrollment', 'hr');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (1, 'Performance bonus awarded', 'ceo');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description", "changed_by") VALUES (2, 'Access badge issued', 'security');
ALTER TABLE "employees" ADD COLUMN "phone_number" TEXT;
ALTER TABLE "employees" ADD COLUMN "emergency_contact" TEXT;
ALTER TABLE "employees" ADD COLUMN "office_location" TEXT;
ALTER TABLE "employees" ADD COLUMN "job_title" TEXT;
ALTER TABLE "employees" ADD COLUMN "work_email" TEXT;
ALTER TABLE "employees" ADD COLUMN "ssn_hash" TEXT;
ALTER TABLE "employees" ADD COLUMN "years_of_experience" INTEGER;
ALTER TABLE "employees" ADD COLUMN "education_level" TEXT;
ALTER TABLE "employees" ADD COLUMN "marital_status" TEXT;
ALTER TABLE "employees" ADD COLUMN "nationality" TEXT;
ALTER TABLE "projects" ADD COLUMN "priority" INTEGER;
ALTER TABLE "projects" ADD COLUMN "budget_allocation" NUMERIC(15, 2);
ALTER TABLE "projects" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "client_name" TEXT;
ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "phase" TEXT;
ALTER TABLE "projects" ADD COLUMN "notes" TEXT;
ALTER TABLE "projects" ADD COLUMN "risk_score" INTEGER;
ALTER TABLE "projects" ADD COLUMN "vendor_name" TEXT;
ALTER TABLE "projects" ADD COLUMN "compliance_required" BOOLEAN;
ALTER TABLE "departments" ADD COLUMN "location" TEXT;
ALTER TABLE "departments" ADD COLUMN "head_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "cost_center_code" TEXT;
ALTER TABLE "departments" ADD COLUMN "region" TEXT;
ALTER TABLE "departments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "parent_department_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "established_date" DATE;
ALTER TABLE "departments" ADD COLUMN "internal_extension" TEXT;
ALTER TABLE "departments" ADD COLUMN "fax_number" TEXT;
ALTER TABLE "departments" ADD COLUMN "building_id" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "severity" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "category" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "user_agent" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_id" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "affected_rows" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "execution_time_ms" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "environment" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "transaction_id" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "module" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "hours_allocated" NUMERIC(5, 2);
ALTER TABLE "project_assignments" ADD COLUMN "start_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "end_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "is_lead" BOOLEAN;
ALTER TABLE "project_assignments" ADD COLUMN "percentage" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "billing_rate" NUMERIC(10, 2);
ALTER TABLE "project_assignments" ADD COLUMN "utilization_status" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "approval_status" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "manager_review_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "comments" TEXT