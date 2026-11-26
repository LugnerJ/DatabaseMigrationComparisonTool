DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "reporting_user";
DROP USER IF EXISTS "admin_user";

CREATE TABLE "departments" (
    "id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" DECIMAL(15, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "employees" (
    "id" INTEGER PRIMARY KEY,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255) UNIQUE,
    "hire_date" DATE,
    "salary" DECIMAL(15, 2),
    "is_active" BOOLEAN DEFAULT TRUE,
    "performance_score" INTEGER
);

CREATE TABLE "projects" (
    "id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255),
    "start_date" DATE,
    "end_date" DATE,
    "priority" VARCHAR(50)
);

CREATE TABLE "project_assignments" (
    "id" INTEGER PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "project_id" INTEGER REFERENCES "projects"("id"),
    "role" VARCHAR(100),
    "hours_allocated" INTEGER
);

CREATE TABLE "employee_audit_logs" (
    "id" INTEGER PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "action" VARCHAR(50),
    "changed_at" TIMESTAMP,
    "details" VARCHAR(500)
);

CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON "departments" TO "reporting_user";
GRANT SELECT ON "employees" TO "reporting_user";
GRANT SELECT ON "projects" TO "reporting_user";
GRANT SELECT ON "project_assignments" TO "reporting_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "admin_user";

INSERT INTO "departments" ("id", "name", "location", "budget") VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO "departments" ("id", "name", "location", "budget") VALUES (2, 'Marketing', 'San Francisco', 2000000.00);
INSERT INTO "departments" ("id", "name", "location", "budget") VALUES (3, 'HR', 'Chicago', 1000000.00);
INSERT INTO "departments" ("id", "name", "location", "budget") VALUES (4, 'Finance', 'Boston', 3000000.00);
INSERT INTO "departments" ("id", "name", "location", "budget") VALUES (5, 'Sales', 'Los Angeles', 4000000.00);

INSERT INTO "employees" ("id", "department_id", "first_name", "last_name", "email", "hire_date", "salary", "performance_score") VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 95000.00, 90);
INSERT INTO "employees" ("id", "department_id", "first_name", "last_name", "email", "hire_date", "salary", "performance_score") VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 98000.00, 95);
INSERT INTO "employees" ("id", "department_id", "first_name", "last_name", "email", "hire_date", "salary", "performance_score") VALUES (103, 2, 'Alice', 'Johnson', 'alice.j@corp.com', '2019-11-10', 85000.00, 88);
INSERT INTO "employees" ("id", "department_id", "first_name", "last_name", "email", "hire_date", "salary", "performance_score") VALUES (104, 3, 'Bob', 'Williams', 'bob.w@corp.com', '2022-07-01', 75000.00, 82);
INSERT INTO "employees" ("id", "department_id", "first_name", "last_name", "email", "hire_date", "salary", "performance_score") VALUES (105, 4, 'Charlie', 'Brown', 'charlie.b@corp.com', '2023-02-14', 92000.00, 85);

INSERT INTO "projects" ("id", "name", "start_date", "end_date", "priority") VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 'High');
INSERT INTO "projects" ("id", "name", "start_date", "end_date", "priority") VALUES (2, 'New Web Portal', '2024-02-01', '2024-06-30', 'Medium');
INSERT INTO "projects" ("id", "name", "start_date", "end_date", "priority") VALUES (3, 'Annual Audit', '2024-03-01', '2024-04-30', 'Critical');

INSERT INTO "project_assignments" ("id", "employee_id", "project_id", "role", "hours_allocated") VALUES (1, 101, 1, 'Lead Architect', 1000);
INSERT INTO "project_assignments" ("id", "employee_id", "project_id", "role", "hours_allocated") VALUES (2, 102, 1, 'DevOps Engineer', 800);
INSERT INTO "project_assignments" ("id", "employee_id", "project_id", "role", "hours_allocated") VALUES (3, 103, 2, 'UI Designer', 500);

INSERT INTO "employee_audit_logs" ("id", "employee_id", "action", "changed_at", "details") VALUES (1, 101, 'UPDATE', CURRENT_TIMESTAMP, 'Salary increase to 95000');
INSERT INTO "employee_audit_logs" ("id", "employee_id", "action", "changed_at", "details") VALUES (2, 102, 'INSERT', CURRENT_TIMESTAMP, 'Employee added to system');
INSERT INTO "employee_audit_logs" ("id", "employee_id", "action", "changed_at", "details") VALUES (3, 105, 'INSERT', CURRENT_TIMESTAMP, 'Employee added to system');

ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "social_security_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "previous_company" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "degree_level" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "certification" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "office_room" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "remote_work_allowed" BOOLEAN;
ALTER TABLE "employees" ADD COLUMN "tax_code" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "blood_type" VARCHAR(5);
ALTER TABLE "projects" ADD COLUMN "budget_allocated" DECIMAL(15, 2);
ALTER TABLE "projects" ADD COLUMN "owner_department_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "is_internal" BOOLEAN;
ALTER TABLE "projects" ADD COLUMN "documentation_url" VARCHAR(500);
ALTER TABLE "projects" ADD COLUMN "jira_project_key" VARCHAR(10);
ALTER TABLE "projects" ADD COLUMN "is_archived" BOOLEAN;
ALTER TABLE "departments" ADD COLUMN "parent_department_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "head_employee_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "is_active" BOOLEAN;
ALTER TABLE "departments" ADD COLUMN "internal_code" VARCHAR(20);
ALTER TABLE "employee_audit_logs" ADD COLUMN "performed_by" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "employee_audit_logs" ADD COLUMN "severity" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "category" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "status_code" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "allocation_percentage" DECIMAL(5, 2);
ALTER TABLE "project_assignments" ADD COLUMN "start_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "end_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "is_lead" BOOLEAN;
ALTER TABLE "project_assignments" ADD COLUMN "manager_notes" VARCHAR(1000);