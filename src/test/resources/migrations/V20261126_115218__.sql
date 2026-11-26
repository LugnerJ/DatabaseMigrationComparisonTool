DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "project_milestones";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "app_migration_user";
DROP USER IF EXISTS "app_read_only_user";

CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "code" VARCHAR(50) UNIQUE NOT NULL,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "salary" DECIMAL(12, 2) DEFAULT 0.00,
    "joined_date" DATE NOT NULL,
    "is_manager" BOOLEAN DEFAULT FALSE,
    "performance_rating" INTEGER DEFAULT 3
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "manager_id" INTEGER REFERENCES "employees"("id"),
    "budget" DECIMAL(15, 2) NOT NULL,
    "start_date" DATE NOT NULL,
    "end_date" DATE,
    "status" VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE "project_milestones" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "milestone_name" VARCHAR(255) NOT NULL,
    "due_date" DATE NOT NULL,
    "completed" BOOLEAN DEFAULT FALSE,
    "description" TEXT
);

CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "role" VARCHAR(100),
    "hours_allocated" INTEGER DEFAULT 0
);

CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "action_type" VARCHAR(50),
    "timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "details" TEXT
);

CREATE USER "app_migration_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_read_only_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON "departments" TO "app_migration_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "employees" TO "app_migration_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "projects" TO "app_migration_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "project_milestones" TO "app_migration_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "project_assignments" TO "app_migration_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "employee_audit_logs" TO "app_migration_user";

GRANT SELECT ON "departments" TO "app_read_only_user";
GRANT SELECT ON "employees" TO "app_read_only_user";
GRANT SELECT ON "projects" TO "app_read_only_user";
GRANT SELECT ON "project_milestones" TO "app_read_only_user";
GRANT SELECT ON "project_assignments" TO "app_read_only_user";
GRANT SELECT ON "employee_audit_logs" TO "app_read_only_user";

ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "priority_level" INTEGER DEFAULT 1;
ALTER TABLE "projects" ADD COLUMN "location_code" VARCHAR(10);
ALTER TABLE "departments" ADD COLUMN "head_count" INTEGER DEFAULT 0;

INSERT INTO "departments" ("name", "code") VALUES ('Engineering', 'ENG');
INSERT INTO "departments" ("name", "code") VALUES ('Human Resources', 'HR');
INSERT INTO "departments" ("name", "code") VALUES ('Marketing', 'MKT');
INSERT INTO "departments" ("name", "code") VALUES ('Finance', 'FIN');
INSERT INTO "departments" ("name", "code") VALUES ('Sales', 'SLS');

INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "joined_date") VALUES (1, 'Alice', 'Smith', 'alice.s@corp.com', 85000.00, '2020-01-15');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "joined_date") VALUES (1, 'Bob', 'Jones', 'bob.j@corp.com', 92000.00, '2019-05-20');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "joined_date") VALUES (2, 'Charlie', 'Davis', 'charlie.d@corp.com', 65000.00, '2021-03-10');

INSERT INTO "projects" ("name", "manager_id", "budget", "start_date", "status") VALUES ('Database Migration', 1, 50000.00, '2023-10-01', 'active');
INSERT INTO "projects" ("name", "manager_id", "budget", "start_date", "status") VALUES ('Cloud Transition', 2, 120000.00, '2023-11-01', 'pending');

INSERT INTO "project_milestones" ("project_id", "milestone_name", "due_date", "description") VALUES (1, 'Schema Design', '2023-10-15', 'Initial schema normalization');
INSERT INTO "project_milestones" ("project_id", "milestone_name", "due_date", "description") VALUES (1, 'Data Import', '2023-10-30', 'Loading legacy data');

INSERT INTO "project_assignments" ("project_id", "employee_id", "role", "hours_allocated") VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO "project_assignments" ("project_id", "employee_id", "role", "hours_allocated") VALUES (1, 2, 'Senior Developer', 120);

INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "details") VALUES (1, 'CREATE', 'Added new employee to Eng');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "details") VALUES (2, 'UPDATE', 'Salary adjustment');

ALTER TABLE "employees" ALTER COLUMN "salary" SET DEFAULT 0.00;
ALTER TABLE "employees" ALTER COLUMN "performance_rating" SET DEFAULT 3;
ALTER TABLE "projects" ALTER COLUMN "budget" SET DEFAULT 0.00;
ALTER TABLE "departments" ALTER COLUMN "name" SET DATA TYPE VARCHAR(300);
ALTER TABLE "projects" ALTER COLUMN "name" SET DATA TYPE VARCHAR(300);
ALTER TABLE "project_milestones" ALTER COLUMN "milestone_name" SET DATA TYPE VARCHAR(300);

ALTER TABLE "employees" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "departments" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "project_milestones" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE "employees" RENAME COLUMN "is_remote" TO "remote_worker";
ALTER TABLE "projects" RENAME COLUMN "budget" TO "project_budget";
ALTER TABLE "departments" RENAME COLUMN "head_count" TO "department_size";

ALTER TABLE "employees" ADD COLUMN "social_security" VARCHAR(15);
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "bank_account" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "tags" VARCHAR(500);
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "building_id" INTEGER;