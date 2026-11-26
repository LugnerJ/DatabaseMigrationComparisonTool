DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "tasks";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "app_manager";
DROP USER IF EXISTS "app_reporter";
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "code" VARCHAR(50) UNIQUE NOT NULL,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "department_id" INTEGER REFERENCES "departments" ("id"),
    "hire_date" DATE NOT NULL,
    "salary" DECIMAL(12, 2) DEFAULT 0.00,
    "is_manager" BOOLEAN DEFAULT FALSE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "budget" DECIMAL(15, 2),
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50) DEFAULT 'planned',
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects" ("id"),
    "assigned_to" INTEGER REFERENCES "employees" ("id"),
    "title" VARCHAR(255) NOT NULL,
    "priority" INTEGER DEFAULT 1,
    "due_date" DATE,
    "is_completed" BOOLEAN DEFAULT FALSE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "project_assignments" (
    "assignment_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees" ("id"),
    "project_id" INTEGER REFERENCES "projects" ("id"),
    "role" VARCHAR(100),
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER,
    "action_type" VARCHAR(50),
    "previous_value" TEXT,
    "new_value" TEXT,
    "changed_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER "app_manager" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_reporter" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON "departments" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "employees" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "projects" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "tasks" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "project_assignments" TO "app_manager";
GRANT SELECT ON "employee_audit_logs" TO "app_manager";
GRANT SELECT ON "departments" TO "app_reporter";
GRANT SELECT ON "employees" TO "app_reporter";
GRANT SELECT ON "projects" TO "app_reporter";
GRANT SELECT ON "tasks" TO "app_reporter";
GRANT SELECT ON "project_assignments" TO "app_reporter";
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "manager_id" INTEGER REFERENCES "employees" ("id");
ALTER TABLE "tasks" ADD COLUMN "estimated_hours" DECIMAL(5, 2);
INSERT INTO "departments" ("name", "code") VALUES ('Engineering', 'ENG');
INSERT INTO "departments" ("name", "code") VALUES ('Human Resources', 'HR');
INSERT INTO "departments" ("name", "code") VALUES ('Marketing', 'MKT');
INSERT INTO "departments" ("name", "code") VALUES ('Sales', 'SLS');
INSERT INTO "departments" ("name", "code") VALUES ('Finance', 'FIN');
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "salary") VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 75000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "salary") VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2019-05-20', 65000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "salary") VALUES ('Alice', 'Johnson', 'alice.j@example.com', 3, '2021-03-10', 55000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "salary") VALUES ('Bob', 'Williams', 'bob.w@example.com', 1, '2022-07-01', 82000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "salary") VALUES ('Charlie', 'Brown', 'charlie.b@example.com', 4, '2018-11-12', 60000.00);
INSERT INTO "projects" ("title", "description", "budget", "status") VALUES ('Cloud Migration', 'Migrating servers to AWS', 50000.00, 'active');
INSERT INTO "projects" ("title", "description", "budget", "status") VALUES ('HR Portal', 'New employee portal', 25000.00, 'planned');
INSERT INTO "tasks" ("project_id", "assigned_to", "title", "priority") VALUES (1, 1, 'Setup VPC', 1);
INSERT INTO "tasks" ("project_id", "assigned_to", "title", "priority") VALUES (1, 4, 'Database Migration', 2);
INSERT INTO "tasks" ("project_id", "assigned_to", "title", "priority") VALUES (2, 2, 'UI Design', 3);
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (1, 1, 'Lead Architect');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (4, 1, 'DevOps Engineer');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (2, 2, 'Project Manager');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "previous_value", "new_value") VALUES (1, 'UPDATE', '75000', '78000');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "previous_value", "new_value") VALUES (2, 'INSERT', NULL, 'Jane Smith');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "previous_value", "new_value") VALUES (3, 'INSERT', NULL, 'Alice Johnson');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "previous_value", "new_value") VALUES (4, 'INSERT', NULL, 'Bob Williams');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "previous_value", "new_value") VALUES (5, 'INSERT', NULL, 'Charlie Brown');
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "priority_level" INTEGER DEFAULT 1;
ALTER TABLE "tasks" ADD COLUMN "notes" TEXT;
UPDATE "employees" SET "is_remote" = TRUE WHERE "department_id" = 1;
UPDATE "projects" SET "priority_level" = 2 WHERE "budget" > 30000.00;
UPDATE "tasks" SET "notes" = 'Urgent requirement' WHERE "priority" = 1;
ALTER TABLE "employees" ALTER COLUMN "salary" SET DEFAULT 0.00;
ALTER TABLE "departments" ADD COLUMN "location" VARCHAR(200);
ALTER TABLE "tasks" ADD COLUMN "task_type" VARCHAR(50);
ALTER TABLE "project_assignments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
UPDATE "departments" SET "location" = 'New York' WHERE "code" = 'ENG';
UPDATE "departments" SET "location" = 'San Francisco' WHERE "code" = 'HR';
UPDATE "departments" SET "location" = 'London' WHERE "code" = 'MKT';
UPDATE "departments" SET "location" = 'Tokyo' WHERE "code" = 'SLS';
UPDATE "departments" SET "location" = 'Berlin' WHERE "code" = 'FIN';
UPDATE "tasks" SET "task_type" = 'Development' WHERE "id" = 1;
UPDATE "tasks" SET "task_type" = 'Maintenance' WHERE "id" = 2;
UPDATE "tasks" SET "task_type" = 'Design' WHERE "id" = 3;
ALTER TABLE "projects" ADD COLUMN "category" VARCHAR(100);
UPDATE "projects" SET "category" = 'Infrastructure' WHERE "title" = 'Cloud Migration';
UPDATE "projects" SET "category" = 'Software' WHERE "title" = 'HR Portal';
ALTER TABLE "employees" ADD COLUMN "last_login" TIMESTAMP;
UPDATE "employees" SET "last_login" = CURRENT_TIMESTAMP WHERE "id" = 1;
UPDATE "employees" SET "last_login" = CURRENT_TIMESTAMP WHERE "id" = 2;
UPDATE "employees" SET "last_login" = CURRENT_TIMESTAMP WHERE "id" = 3;
UPDATE "employees" SET "last_login" = CURRENT_TIMESTAMP WHERE "id" = 4;
UPDATE "employees" SET "last_login" = CURRENT_TIMESTAMP WHERE "id" = 5;
ALTER TABLE "employee_audit_logs" ADD COLUMN "system_user" VARCHAR(100);
UPDATE "employee_audit_logs" SET "system_user" = 'admin_user';
ALTER TABLE "projects" ADD COLUMN "internal_code" VARCHAR(20);
UPDATE "projects" SET "internal_code" = 'PRJ-001' WHERE "id" = 1;
UPDATE "projects" SET "internal_code" = 'PRJ-002' WHERE "id" = 2;
ALTER TABLE "departments" ADD COLUMN "manager_email" VARCHAR(255);
UPDATE "departments" SET "manager_email" = 'eng-lead@example.com' WHERE "code" = 'ENG';
UPDATE "departments" SET "manager_email" = 'hr-lead@example.com' WHERE "code" = 'HR';
ALTER TABLE "tasks" ADD COLUMN "tags" VARCHAR(255);
UPDATE "tasks" SET "tags" = 'high-priority' WHERE "priority" = 1;
UPDATE "tasks" SET "tags" = 'standard' WHERE "priority" > 1;
ALTER TABLE "project_assignments" ADD COLUMN "hourly_rate" DECIMAL(10, 2);
UPDATE "project_assignments" SET "hourly_rate" = 150.00 WHERE "assignment_id" = 1;
UPDATE "project_assignments" SET "hourly_rate" = 120.00 WHERE "assignment_id" = 2;
UPDATE "project_assignments" SET "hourly_rate" = 100.00 WHERE "assignment_id" = 3;
ALTER TABLE "employees" ADD COLUMN "profile_bio" TEXT;
UPDATE "employees" SET "profile_bio" = 'Seasoned professional' WHERE "id" = 1;
UPDATE "employees" SET "profile_bio" = 'Hard worker' WHERE "id" = 2;
UPDATE "employees" SET "profile_bio" = 'Junior team member' WHERE "id" = 3;
UPDATE "employees" SET "profile_bio" = 'Senior lead' WHERE "id" = 4;
UPDATE "employees" SET "profile_bio" = 'Sales specialist' WHERE "id" = 5;
ALTER TABLE "departments" ADD COLUMN "budget_limit" DECIMAL(20, 2);
UPDATE "departments" SET "budget_limit" = 1000000.00;
ALTER TABLE "projects" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "tasks" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "employees" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "departments" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "project_assignments" ADD COLUMN "version" INTEGER DEFAULT 1;
ALTER TABLE "employee_audit_logs" ADD COLUMN "severity" VARCHAR(20);
UPDATE "employee_audit_logs" SET "severity" = 'INFO';
ALTER TABLE "projects" ADD COLUMN "is_public" BOOLEAN DEFAULT TRUE;
ALTER TABLE "tasks" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "is_contractor" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "is_international" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "is_primary" BOOLEAN DEFAULT TRUE;
UPDATE "employees" SET "is_contractor" = FALSE;
UPDATE "departments" SET "is_international" = FALSE;
UPDATE "projects" SET "is_public" = TRUE;
UPDATE "tasks" SET "is_archived" = FALSE;
UPDATE "project_assignments" SET "is_primary" = TRUE;
COMMIT;