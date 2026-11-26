DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "reporting_user";
DROP USER IF EXISTS "admin_user";

CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" NUMERIC(15, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "salary" NUMERIC(12, 2),
    "is_active" BOOLEAN DEFAULT TRUE,
    "job_title" VARCHAR(100)
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "priority" INTEGER,
    "status" VARCHAR(50)
);

CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER NOT NULL REFERENCES "employees"("id"),
    "project_id" INTEGER NOT NULL REFERENCES "projects"("id"),
    "role" VARCHAR(100),
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER,
    "action" VARCHAR(50),
    "timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "details" TEXT
);

CREATE USER "admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE "departments" TO "admin_user";
GRANT ALL PRIVILEGES ON TABLE "employees" TO "admin_user";
GRANT ALL PRIVILEGES ON TABLE "projects" TO "admin_user";
GRANT ALL PRIVILEGES ON TABLE "project_assignments" TO "admin_user";
GRANT ALL PRIVILEGES ON TABLE "employee_audit_logs" TO "admin_user";

GRANT SELECT ON TABLE "departments" TO "reporting_user";
GRANT SELECT ON TABLE "employees" TO "reporting_user";
GRANT SELECT ON TABLE "projects" TO "reporting_user";
GRANT SELECT ON TABLE "project_assignments" TO "reporting_user";

INSERT INTO "departments" ("name", "location", "budget") VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Human Resources', 'Building B', 1000000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Marketing', 'Building C', 2500000.00);

INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary", "job_title") 
VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Senior Engineer');
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary", "job_title") 
VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000.00, 'Junior Developer');
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary", "job_title") 
VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 70000.00, 'Recruiter');

INSERT INTO "projects" ("title", "start_date", "priority", "status") VALUES ('Cloud Migration', '2023-01-01', 1, 'Active');
INSERT INTO "projects" ("title", "start_date", "priority", "status") VALUES ('Mobile App', '2023-06-01', 2, 'Planning');
INSERT INTO "projects" ("title", "start_date", "priority", "status") VALUES ('Database Optimization', '2023-10-01', 1, 'In-Progress');

INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (1, 1, 'Lead Architect');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (2, 1, 'Developer');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (1, 3, 'Consultant');

INSERT INTO "employee_audit_logs" ("employee_id", "action", "details") VALUES (1, 'INSERT', 'Created employee Alice');
INSERT INTO "employee_audit_logs" ("employee_id", "action", "details") VALUES (2, 'INSERT', 'Created employee Bob');
INSERT INTO "employee_audit_logs" ("employee_id", "action", "details") VALUES (3, 'INSERT', 'Created employee Charlie');

ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;

UPDATE "employees" SET "phone_number" = '555-0101' WHERE "id" = 1;
UPDATE "employees" SET "phone_number" = '555-0102' WHERE "id" = 2;
UPDATE "employees" SET "phone_number" = '555-0103' WHERE "id" = 3;

UPDATE "projects" SET "manager_id" = 1 WHERE "id" = 1;
UPDATE "projects" SET "manager_id" = 1 WHERE "id" = 2;

CREATE INDEX "idx_employees_department" ON "employees" ("department_id");
CREATE INDEX "idx_project_assignments_employee" ON "project_assignments" ("employee_id");
CREATE INDEX "idx_project_assignments_project" ON "project_assignments" ("project_id");
CREATE INDEX "idx_employees_email" ON "employees" ("email");

INSERT INTO "employee_audit_logs" ("action", "details") VALUES ('SCHEMA_UPDATE', 'Added phone_number column');
INSERT INTO "employee_audit_logs" ("action", "details") VALUES ('SCHEMA_UPDATE', 'Added manager_id to projects');
INSERT INTO "employee_audit_logs" ("action", "details") VALUES ('INDEX_CREATE', 'Created index on employees department_id');

SELECT count(*) FROM "employees" WHERE "salary" > 80000;
SELECT * FROM "departments" WHERE "budget" > 1000000;
SELECT * FROM "projects" WHERE "status" = 'Active';

UPDATE "departments" SET "budget" = "budget" * 1.05 WHERE "name" = 'Engineering';
UPDATE "employees" SET "salary" = "salary" + 5000 WHERE "job_title" = 'Senior Engineer';

INSERT INTO "employee_audit_logs" ("action", "details") VALUES ('UPDATE', 'Increased Engineering budget');
INSERT INTO "employee_audit_logs" ("action", "details") VALUES ('UPDATE', 'Updated Senior Engineer salaries');

SELECT "first_name", "last_name", "job_title" FROM "employees" WHERE "department_id" = (SELECT "id" FROM "departments" WHERE "name" = 'Engineering');
SELECT "title" FROM "projects" WHERE "id" IN (SELECT "project_id" FROM "project_assignments" WHERE "employee_id" = 1);

CREATE TABLE "internal_notes" (
    "id" SERIAL PRIMARY KEY,
    "reference_table" VARCHAR(50),
    "reference_id" INTEGER,
    "content" TEXT
);

INSERT INTO "internal_notes" ("reference_table", "reference_id", "content") VALUES ('employees', 1, 'High performer');
INSERT INTO "internal_notes" ("reference_table", "reference_id", "content") VALUES ('projects', 1, 'High priority project');

GRANT ALL PRIVILEGES ON TABLE "internal_notes" TO "admin_user";

INSERT INTO "employee_audit_logs" ("action", "details") VALUES ('FINALIZE', 'Migration script completed successfully');

VACUUM ANALYZE "employees";
VACUUM ANALYZE "projects";
VACUUM ANALYZE "departments"