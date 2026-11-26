DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "data_analyst_user";

CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" NUMERIC(15, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "salary" INTEGER,
    "job_title" VARCHAR(100),
    "is_manager" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "deadline" DATE,
    "status" VARCHAR(50),
    "priority" INTEGER,
    "total_hours_estimated" INTEGER
);

CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "project_id" INTEGER REFERENCES "projects"("id"),
    "assignment_date" DATE DEFAULT CURRENT_DATE,
    "role_in_project" VARCHAR(100)
);

CREATE TABLE "employee_audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "event_type" VARCHAR(50),
    "target_id" INTEGER,
    "timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "changed_by" VARCHAR(100)
);

CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "data_analyst_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "departments" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "employees" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "projects" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "project_assignments" TO "db_admin_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "employee_audit_logs" TO "db_admin_user";

GRANT SELECT ON TABLE "departments" TO "data_analyst_user";
GRANT SELECT ON TABLE "employees" TO "data_analyst_user";
GRANT SELECT ON TABLE "projects" TO "data_analyst_user";
GRANT SELECT ON TABLE "project_assignments" TO "data_analyst_user";
GRANT SELECT ON TABLE "employee_audit_logs" TO "data_analyst_user";

INSERT INTO "departments" ("name", "location", "budget") VALUES ('Research', 'Building A', 500000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Development', 'Building B', 750000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Operations', 'Building C', 300000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Marketing', 'Building D', 200000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('HR', 'Building E', 150000.00);

INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (1, 'Alice', 'Smith', 'alice.s@corp.com', 85000, 'Lead Researcher');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (2, 'Bob', 'Jones', 'bob.j@corp.com', 92000, 'Senior Developer');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (2, 'Charlie', 'Brown', 'charlie.b@corp.com', 78000, 'Junior Developer');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (3, 'Diana', 'Prince', 'diana.p@corp.com', 72000, 'Ops Manager');
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary", "job_title") VALUES (4, 'Edward', 'Norton', 'ed.n@corp.com', 65000, 'Analyst');

INSERT INTO "projects" ("title", "deadline", "status", "priority", "total_hours_estimated") VALUES ('Cloud Migration', '2025-12-31', 'In Progress', 1, 1000);
INSERT INTO "projects" ("title", "deadline", "status", "priority", "total_hours_estimated") VALUES ('Security Audit', '2025-06-30', 'Planning', 2, 500);
INSERT INTO "projects" ("title", "deadline", "status", "priority", "total_hours_estimated") VALUES ('Mobile App', '2026-01-15', 'Design', 3, 2000);
INSERT INTO "projects" ("title", "deadline", "status", "priority", "total_hours_estimated") VALUES ('Network Upgrade', '2025-09-01', 'Active', 1, 300);
INSERT INTO "projects" ("title", "deadline", "status", "priority", "total_hours_estimated") VALUES ('Database Scaling', '2025-11-20', 'Active', 2, 450);

INSERT INTO "project_assignments" ("employee_id", "project_id", "role_in_project") VALUES (1, 2, 'Lead Security Auditor');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role_in_project") VALUES (2, 1, 'Tech Lead');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role_in_project") VALUES (3, 1, 'Support');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role_in_project") VALUES (4, 4, 'Operations Lead');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role_in_project") VALUES (5, 3, 'Marketing Lead');

ALTER TABLE "employees" ADD COLUMN "internal_rating" INTEGER DEFAULT 3;
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "owner_department_id" INTEGER REFERENCES "departments"("id");
ALTER TABLE "departments" ADD COLUMN "head_employee_id" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "remarks" TEXT;
ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "tax_id" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "cost_center_code" VARCHAR(20);
ALTER TABLE "project_assignments" ADD COLUMN "hours_contributed" INTEGER DEFAULT 0;
ALTER TABLE "employees" ADD COLUMN "office_room_number" VARCHAR(10);

UPDATE "employees" SET "internal_rating" = 5 WHERE "first_name" = 'Alice';
UPDATE "employees" SET "internal_rating" = 4 WHERE "first_name" = 'Bob';
UPDATE "projects" SET "owner_department_id" = 1 WHERE "title" = 'Cloud Migration';
UPDATE "projects" SET "owner_department_id" = 2 WHERE "title" = 'Security Audit';
UPDATE "projects" SET "owner_department_id" = 3 WHERE "title" = 'Network Upgrade';
UPDATE "departments" SET "cost_center_code" = 'CC-100' WHERE "name" = 'Research';
UPDATE "departments" SET "cost_center_code" = 'CC-200' WHERE "name" = 'Development';
UPDATE "departments" SET "cost_center_code" = 'CC-300' WHERE "name" = 'Operations';
UPDATE "departments" SET "cost_center_code" = 'CC-400' WHERE "name" = 'Marketing';
UPDATE "departments" SET "cost_center_code" = 'CC-500' WHERE "name" = 'HR';

INSERT INTO "employee_audit_logs" ("event_type", "target_id", "changed_by", "remarks") VALUES ('INSERT', 1, 'System', 'Initial setup');
INSERT INTO "employee_audit_logs" ("event_type", "target_id", "changed_by", "remarks") VALUES ('INSERT', 2, 'System', 'Initial setup');
INSERT INTO "employee_audit_logs" ("event_type", "target_id", "changed_by", "remarks") VALUES ('INSERT', 3, 'System', 'Initial setup');
INSERT INTO "employee_audit_logs" ("event_type", "target_id", "changed_by", "remarks") VALUES ('INSERT', 4, 'System', 'Initial setup');
INSERT INTO "employee_audit_logs" ("event_type", "target_id", "changed_by", "remarks") VALUES ('INSERT', 5, 'System', 'Initial setup');

ALTER TABLE "employees" ADD COLUMN "emergency_contact_name" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "emergency_contact_phone" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "budget_cap" NUMERIC(15,2);
ALTER TABLE "projects" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "region" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "previous_value" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "new_value" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "is_completed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "has_health_insurance" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "contact_email" VARCHAR(255);

ALTER TABLE "employees" ADD COLUMN "security_clearance_level" INTEGER DEFAULT 1;
ALTER TABLE "projects" ADD COLUMN "github_repo_url" VARCHAR(512);
ALTER TABLE "departments" ADD COLUMN "floor_level" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "project_assignments" ADD COLUMN "manager_notes" TEXT;
ALTER TABLE "employees" ADD COLUMN "bank_account_number" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "tags" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "project_assignments" ADD COLUMN "completion_date" DATE;