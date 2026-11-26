DROP TABLE IF EXISTS "employee_audit";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "db_report_user";

CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "code" VARCHAR(10) NOT NULL,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "budget" DECIMAL(15, 2)
);

CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "salary" DECIMAL(15, 2),
    "joined_date" DATE,
    "is_active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "is_internal" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "project_id" INTEGER REFERENCES "projects"("id"),
    "role" VARCHAR(100),
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "employee_audit" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER,
    "action_type" VARCHAR(50),
    "old_value" TEXT,
    "new_value" TEXT,
    "changed_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "db_report_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE "departments" TO "db_admin_user";
GRANT ALL PRIVILEGES ON TABLE "employees" TO "db_admin_user";
GRANT ALL PRIVILEGES ON TABLE "projects" TO "db_admin_user";
GRANT ALL PRIVILEGES ON TABLE "project_assignments" TO "db_admin_user";
GRANT ALL PRIVILEGES ON TABLE "employee_audit" TO "db_admin_user";

GRANT SELECT ON TABLE "departments" TO "db_report_user";
GRANT SELECT ON TABLE "employees" TO "db_report_user";
GRANT SELECT ON TABLE "projects" TO "db_report_user";
GRANT SELECT ON TABLE "project_assignments" TO "db_report_user";

INSERT INTO "departments" ("name", "code", "budget") VALUES ('Engineering', 'ENG', 1000000.00);
INSERT INTO "departments" ("name", "code", "budget") VALUES ('Human Resources', 'HR', 500000.00);
INSERT INTO "departments" ("name", "code", "budget") VALUES ('Marketing', 'MKT', 750000.00);

INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "joined_date") VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 95000.00, '2020-01-15');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "joined_date") VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 105000.00, '2019-05-20');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "joined_date") VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', 80000.00, '2021-03-10');

INSERT INTO "projects" ("name", "start_date", "is_internal") VALUES ('Cloud Migration', '2023-01-01', TRUE);
INSERT INTO "projects" ("name", "start_date", "is_internal") VALUES ('Brand Revamp', '2023-06-01', FALSE);

INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (1, 1, 'Lead Architect');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (2, 1, 'Developer');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (3, 2, 'Project Manager');

ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "manager_id" INTEGER REFERENCES "employees"("id");
ALTER TABLE "employees" ADD COLUMN "office_location" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "description" TEXT;
ALTER TABLE "projects" ADD COLUMN "priority_level" INTEGER;
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "contract_value" DECIMAL(15, 2);
ALTER TABLE "projects" ADD COLUMN "team_lead_id" INTEGER;

UPDATE "employees" SET "middle_name" = 'A' WHERE "id" = 1;
UPDATE "employees" SET "middle_name" = 'B' WHERE "id" = 2;
UPDATE "employees" SET "middle_name" = 'C' WHERE "id" = 3;

ALTER TABLE "employee_audit" ADD COLUMN "changed_by_user" VARCHAR(100);
ALTER TABLE "employee_audit" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "employee_audit" ADD COLUMN "session_id" VARCHAR(100);
ALTER TABLE "employee_audit" ADD COLUMN "application_name" VARCHAR(100);

CREATE TABLE "archive_logs" (
    "id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "operation" VARCHAR(50),
    "archived_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE "departments" ADD COLUMN "head_of_department" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "floor_number" INTEGER;
ALTER TABLE "departments" ADD COLUMN "office_extension" VARCHAR(10);
ALTER TABLE "departments" ADD COLUMN "region" VARCHAR(50);

INSERT INTO "archive_logs" ("table_name", "operation") VALUES ('employees', 'INITIAL_LOAD');
INSERT INTO "archive_logs" ("table_name", "operation") VALUES ('projects', 'INITIAL_LOAD');
INSERT INTO "archive_logs" ("table_name", "operation") VALUES ('departments', 'INITIAL_LOAD');

ALTER TABLE "project_assignments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "allocation_percentage" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "comments" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "due_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "completed_at" TIMESTAMP;

ALTER TABLE "employees" ADD COLUMN "last_login" TIMESTAMP;
ALTER TABLE "employees" ADD COLUMN "password_hash" VARCHAR(512);
ALTER TABLE "employees" ADD COLUMN "login_attempts" INTEGER DEFAULT 0;
ALTER TABLE "employees" ADD COLUMN "account_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "account_locked_at" TIMESTAMP;

ALTER TABLE "projects" ADD COLUMN "budget_allocated" DECIMAL(15, 2);
ALTER TABLE "projects" ADD COLUMN "actual_spend" DECIMAL(15, 2);
ALTER TABLE "projects" ADD COLUMN "risk_score" INTEGER;
ALTER TABLE "projects" ADD COLUMN "phase" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "tag" VARCHAR(100);

ALTER TABLE "departments" ADD COLUMN "fax_number" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "website" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "parent_department_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "cost_center" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "tax_id" VARCHAR(50);

ALTER TABLE "employee_audit" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "employee_audit" ADD COLUMN "execution_time_ms" INTEGER;
ALTER TABLE "employee_audit" ADD COLUMN "status_code" INTEGER;
ALTER TABLE "employee_audit" ADD COLUMN "error_message" TEXT;
ALTER TABLE "employee_audit" ADD COLUMN "is_system_generated" BOOLEAN DEFAULT FALSE;

ALTER TABLE "archive_logs" ADD COLUMN "user_id" INTEGER;
ALTER TABLE "archive_logs" ADD COLUMN "row_count" INTEGER;
ALTER TABLE "archive_logs" ADD COLUMN "success" BOOLEAN;
ALTER TABLE "archive_logs" ADD COLUMN "details" TEXT;
ALTER TABLE "archive_logs" ADD COLUMN "system_version" VARCHAR(20);