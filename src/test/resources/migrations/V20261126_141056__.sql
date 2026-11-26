DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_migrator_user";
CREATE USER "db_migrator_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" DECIMAL(15, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "department_id" INT REFERENCES "departments"("id"),
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255) UNIQUE,
    "hire_date" DATE,
    "salary" DECIMAL(12, 2),
    "is_active" BOOLEAN DEFAULT TRUE,
    "metadata" TEXT
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(500),
    "start_date" DATE,
    "end_date" DATE,
    "priority" INT
);
CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INT REFERENCES "employees"("id"),
    "project_id" INT REFERENCES "projects"("id"),
    "role" VARCHAR(100),
    "hours_allocated" INT
);
CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "employee_id" INT,
    "action_type" VARCHAR(50),
    "old_value" TEXT,
    "new_value" TEXT,
    "performed_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE "departments" ADD COLUMN "manager_id" INT;
ALTER TABLE "departments" ADD COLUMN "cost_center" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "is_remote_friendly" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "region" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "employees" ADD COLUMN "job_title" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "last_login" TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "budget_estimate" DECIMAL(15, 2);
ALTER TABLE "projects" ADD COLUMN "is_completed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "internal_code" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "category" VARCHAR(100);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "departments" TO "db_migrator_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "employees" TO "db_migrator_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "projects" TO "db_migrator_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "project_assignments" TO "db_migrator_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "employee_audit_logs" TO "db_migrator_user";
INSERT INTO "departments" ("name", "location", "budget", "cost_center") VALUES ('Engineering', 'Remote', 500000.00, 'CC-101');
INSERT INTO "departments" ("name", "location", "budget", "cost_center") VALUES ('Human Resources', 'New York', 200000.00, 'CC-102');
INSERT INTO "departments" ("name", "location", "budget", "cost_center") VALUES ('Marketing', 'London', 350000.00, 'CC-103');
INSERT INTO "departments" ("name", "location", "budget", "cost_center") VALUES ('Sales', 'Berlin', 400000.00, 'CC-104');
INSERT INTO "departments" ("name", "location", "budget", "cost_center") VALUES ('Finance', 'Paris', 250000.00, 'CC-105');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (1, 'John', 'Doe', 'john.doe@example.com', 95000.00, 'Senior Engineer');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', 105000.00, 'Lead Architect');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (2, 'Alice', 'Brown', 'alice.b@example.com', 75000.00, 'HR Manager');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (3, 'Bob', 'Wilson', 'bob.wilson@example.com', 80000.00, 'Content Lead');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (4, 'Charlie', 'Davis', 'charlie.d@example.com', 85000.00, 'Sales Rep');
INSERT INTO "projects" ("title", "priority", "budget_estimate", "category") VALUES ('Alpha Migration', 1, 15000.00, 'Infrastructure');
INSERT INTO "projects" ("title", "priority", "budget_estimate", "category") VALUES ('Beta Release', 2, 25000.00, 'Development');
INSERT INTO "projects" ("title", "priority", "budget_estimate", "category") VALUES ('Gamma Campaign', 3, 10000.00, 'Marketing');
INSERT INTO "projects" ("title", "priority", "budget_estimate", "category") VALUES ('Delta Audit', 1, 5000.00, 'Operations');
INSERT INTO "projects" ("title", "priority", "budget_estimate", "category") VALUES ('Epsilon Expansion', 2, 50000.00, 'Growth');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role", "hours_allocated") VALUES (1, 1, 'Tech Lead', 120);
INSERT INTO "project_assignments" ("employee_id", "project_id", "role", "hours_allocated") VALUES (2, 1, 'Architect', 100);
INSERT INTO "project_assignments" ("employee_id", "project_id", "role", "hours_allocated") VALUES (3, 2, 'Coordinator', 40);
INSERT INTO "project_assignments" ("employee_id", "project_id", "role", "hours_allocated") VALUES (4, 3, 'Content Lead', 80);
INSERT INTO "project_assignments" ("employee_id", "project_id", "role", "hours_allocated") VALUES (5, 5, 'Sales Lead', 60);
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "old_value", "new_value") VALUES (1, 'UPDATE', 'Salary: 90000', 'Salary: 95000');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "old_value", "new_value") VALUES (2, 'INSERT', 'N/A', 'Profile Created');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "old_value", "new_value") VALUES (3, 'UPDATE', 'Role: Assistant', 'Role: Manager');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "old_value", "new_value") VALUES (4, 'INSERT', 'N/A', 'Profile Created');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "old_value", "new_value") VALUES (5, 'UPDATE', 'Target: 100k', 'Target: 150k');
ALTER TABLE "employees" RENAME COLUMN "metadata" TO "additional_info";
ALTER TABLE "projects" RENAME COLUMN "internal_code" TO "project_code";
ALTER TABLE "departments" RENAME COLUMN "tax_id" TO "registration_number";
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "office_location" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "access_level" INT DEFAULT 1;
ALTER TABLE "employees" ADD COLUMN "performance_rating" INT;
ALTER TABLE "employees" ADD COLUMN "years_of_experience" INT;
ALTER TABLE "projects" ADD COLUMN "deadline" DATE;
ALTER TABLE "projects" ADD COLUMN "status" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "owner_department_id" INT;
ALTER TABLE "projects" ADD COLUMN "manager_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "start_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "end_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "hours_logged" INT DEFAULT 0;
ALTER TABLE "project_assignments" ADD COLUMN "is_paid" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "comments" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "performed_by" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "employee_audit_logs" ADD COLUMN "browser_agent" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "session_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_system_generated" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "parent_department_id" INT;
ALTER TABLE "departments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "currency_code" VARCHAR(3);
ALTER TABLE "departments" ADD COLUMN "time_zone" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "business_unit" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "supervisor_id" INT;
ALTER TABLE "employees" ADD COLUMN "skill_set" TEXT;
ALTER TABLE "employees" ADD COLUMN "preferred_language" VARCHAR(5);
ALTER TABLE "employees" ADD COLUMN "contract_type" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "termination_date" DATE;
ALTER TABLE "projects" ADD COLUMN "risk_score" INT;
ALTER TABLE "projects" ADD COLUMN "tag" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "milestones" TEXT;
ALTER TABLE "projects" ADD COLUMN "requirements_doc" TEXT;
ALTER TABLE "projects" ADD COLUMN "version" VARCHAR(10);
ALTER TABLE "project_assignments" ADD COLUMN "task_priority" INT;
ALTER TABLE "project_assignments" ADD COLUMN "is_primary" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "billable_rate" DECIMAL(12,2);
ALTER TABLE "project_assignments" ADD COLUMN "overtime_pay" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "resource_type" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "correlation_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "environment" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "log_level" VARCHAR(20);
ALTER TABLE "employee_audit_logs" ADD COLUMN "error_code" VARCHAR(20)