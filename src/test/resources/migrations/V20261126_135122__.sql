DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "department_budgets";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "app_service_user";
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "manager_id" INTEGER
);
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "dept_id" INTEGER REFERENCES "departments"("id"),
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "salary" DECIMAL(12, 2),
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(500) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "priority_level" INTEGER
);
CREATE TABLE "department_budgets" (
    "id" SERIAL PRIMARY KEY,
    "dept_id" INTEGER REFERENCES "departments"("id"),
    "year" INTEGER NOT NULL,
    "amount" DECIMAL(15, 2)
);
CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER,
    "change_description" TEXT,
    "changed_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON "departments" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "employees" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "projects" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "department_budgets" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "project_assignments" TO "app_service_user";
GRANT SELECT, INSERT ON "employee_audit_logs" TO "app_service_user";
INSERT INTO "departments" ("name", "location") VALUES ('Engineering', 'Building A');
INSERT INTO "departments" ("name", "location") VALUES ('Marketing', 'Building B');
INSERT INTO "departments" ("name", "location") VALUES ('Human Resources', 'Building C');
INSERT INTO "employees" ("first_name", "last_name", "email", "dept_id", "salary") VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "dept_id", "salary") VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "dept_id", "salary") VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 75000.00);
INSERT INTO "projects" ("title", "priority_level") VALUES ('Cloud Migration', 1);
INSERT INTO "projects" ("title", "priority_level") VALUES ('Internal Portal', 2);
INSERT INTO "department_budgets" ("dept_id", "year", "amount") VALUES (1, 2024, 500000.00);
INSERT INTO "department_budgets" ("dept_id", "year", "amount") VALUES (2, 2024, 250000.00);
INSERT INTO "project_assignments" ("project_id", "employee_id") VALUES (1, 1);
INSERT INTO "project_assignments" ("project_id", "employee_id") VALUES (2, 2);
INSERT INTO "employee_audit_logs" ("employee_id", "change_description") VALUES (1, 'Initial record creation');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description") VALUES (2, 'Initial record creation');
INSERT INTO "employee_audit_logs" ("employee_id", "change_description") VALUES (3, 'Initial record creation');
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "description" TEXT;
ALTER TABLE "departments" ADD COLUMN "headcount_limit" INTEGER;
ALTER TABLE "departments" ADD COLUMN "is_remote_friendly" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "job_title" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "office_desk" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "is_manager" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "last_promotion_date" DATE;
ALTER TABLE "employees" ADD COLUMN "security_clearance_level" INTEGER DEFAULT 0;
ALTER TABLE "projects" ADD COLUMN "budget_cap" DECIMAL(15, 2);
ALTER TABLE "projects" ADD COLUMN "owner_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "status_code" VARCHAR(10);
ALTER TABLE "department_budgets" ADD COLUMN "fiscal_quarter" INTEGER;
ALTER TABLE "department_budgets" ADD COLUMN "approved_by" VARCHAR(100);
ALTER TABLE "department_budgets" ADD COLUMN "comments" TEXT;
ALTER TABLE "department_budgets" ADD COLUMN "is_finalized" BOOLEAN DEFAULT FALSE;
ALTER TABLE "department_budgets" ADD COLUMN "last_updated" TIMESTAMP;
ALTER TABLE "project_assignments" ADD COLUMN "role_description" VARCHAR(255);
ALTER TABLE "project_assignments" ADD COLUMN "hours_allocated" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "is_billable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "affected_table" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "performed_by" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "employee_audit_logs" ADD COLUMN "application_source" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_system_generated" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "severity_level" INTEGER DEFAULT 1;
ALTER TABLE "employees" ALTER COLUMN "salary" SET DEFAULT 0.00;
ALTER TABLE "projects" ALTER COLUMN "priority_level" SET DEFAULT 3;
ALTER TABLE "departments" ALTER COLUMN "location" SET DEFAULT 'HQ';
ALTER TABLE "employees" ALTER COLUMN "is_active" SET DEFAULT TRUE;
ALTER TABLE "projects" ALTER COLUMN "status_code" SET DEFAULT 'NEW';
ALTER TABLE "department_budgets" ALTER COLUMN "is_finalized" SET DEFAULT FALSE;
ALTER TABLE "project_assignments" ALTER COLUMN "is_billable" SET DEFAULT TRUE;
ALTER TABLE "employee_audit_logs" ALTER COLUMN "is_system_generated" SET DEFAULT TRUE;
ALTER TABLE "employee_audit_logs" ALTER COLUMN "severity_level" SET DEFAULT 1;
ALTER TABLE "departments" ALTER COLUMN "name" SET NOT NULL;
ALTER TABLE "employees" ALTER COLUMN "email" SET NOT NULL;
ALTER TABLE "projects" ALTER COLUMN "title" SET NOT NULL;
ALTER TABLE "department_budgets" ALTER COLUMN "year" SET NOT NULL;
ALTER TABLE "departments" ALTER COLUMN "name" DROP DEFAULT;
ALTER TABLE "employees" ALTER COLUMN "email" DROP DEFAULT;
ALTER TABLE "projects" ALTER COLUMN "title" DROP DEFAULT;
ALTER TABLE "department_budgets" ALTER COLUMN "year" DROP DEFAULT;
ALTER TABLE "employees" RENAME COLUMN "hire_date" TO "onboarding_date";
ALTER TABLE "projects" RENAME COLUMN "title" TO "project_name";
ALTER TABLE "departments" RENAME COLUMN "name" TO "department_label";
ALTER TABLE "department_budgets" RENAME COLUMN "amount" TO "total_allocation";
ALTER TABLE "project_assignments" RENAME COLUMN "assigned_at" TO "assignment_timestamp";
ALTER TABLE "employee_audit_logs" RENAME COLUMN "log_id" TO "entry_id";
ALTER TABLE "employees" RENAME COLUMN "dept_id" TO "department_ref";
ALTER TABLE "projects" RENAME COLUMN "priority_level" TO "importance_score";
ALTER TABLE "department_budgets" RENAME COLUMN "dept_id" TO "target_department";
ALTER TABLE "project_assignments" RENAME COLUMN "project_id" TO "target_project";
ALTER TABLE "project_assignments" RENAME COLUMN "employee_id" TO "member_id"