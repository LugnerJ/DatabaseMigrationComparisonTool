DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_manager_user";
DROP USER IF EXISTS "db_reporter_user";
CREATE USER "db_manager_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "db_reporter_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" DECIMAL(15, 2),
    "established_date" DATE,
    "is_active" BOOLEAN DEFAULT TRUE,
    "manager_id" INTEGER
);
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "salary" DECIMAL(12, 2),
    "job_title" VARCHAR(100),
    "phone_number" VARCHAR(20),
    "is_full_time" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "start_date" DATE,
    "end_date" DATE,
    "budget" DECIMAL(15, 2),
    "department_owner_id" INTEGER REFERENCES "departments"("id"),
    "status" VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "role_in_project" VARCHAR(100),
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_lead" BOOLEAN DEFAULT FALSE
);
CREATE TABLE "employee_audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "action" VARCHAR(50),
    "changed_by" VARCHAR(100),
    "change_timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "previous_value" TEXT,
    "new_value" TEXT,
    "ip_address" VARCHAR(45),
    "remarks" TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "db_manager_user";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "db_reporter_user";
ALTER TABLE "departments" ADD COLUMN "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "departments" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "employees" ADD COLUMN "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "employees" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "project_assignments" ADD COLUMN "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "project_assignments" ADD COLUMN "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
INSERT INTO "departments" ("name", "location", "budget", "established_date") VALUES ('Engineering', 'Building A', 500000.00, '2020-01-01');
INSERT INTO "departments" ("name", "location", "budget", "established_date") VALUES ('Marketing', 'Building B', 250000.00, '2020-06-01');
INSERT INTO "departments" ("name", "location", "budget", "established_date") VALUES ('Human Resources', 'Building C', 150000.00, '2021-02-15');
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary", "job_title") VALUES ('John', 'Doe', 'john.doe@company.com', 1, 95000.00, 'Software Engineer');
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary", "job_title") VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 105000.00, 'Senior Engineer');
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary", "job_title") VALUES ('Alice', 'Brown', 'alice.brown@company.com', 2, 80000.00, 'Marketing Manager');
INSERT INTO "projects" ("title", "description", "start_date", "budget", "department_owner_id") VALUES ('Database Migration', 'Migrate legacy data', '2023-10-01', 50000.00, 1);
INSERT INTO "projects" ("title", "description", "start_date", "budget", "department_owner_id") VALUES ('Q4 Campaign', 'Global marketing', '2023-11-01', 30000.00, 2);
INSERT INTO "project_assignments" ("project_id", "employee_id", "role_in_project", "is_lead") VALUES (1, 1, 'Lead Developer', TRUE);
INSERT INTO "project_assignments" ("project_id", "employee_id", "role_in_project", "is_lead") VALUES (1, 2, 'Developer', FALSE);
INSERT INTO "project_assignments" ("project_id", "employee_id", "role_in_project", "is_lead") VALUES (2, 3, 'Campaign Lead', TRUE);
INSERT INTO "employee_audit_logs" ("employee_id", "action", "changed_by", "remarks") VALUES (1, 'UPDATE', 'admin', 'Salary increase');
INSERT INTO "employee_audit_logs" ("employee_id", "action", "changed_by", "remarks") VALUES (2, 'INSERT', 'system', 'Onboarding');
INSERT INTO "employee_audit_logs" ("employee_id", "action", "changed_by", "remarks") VALUES (3, 'INSERT', 'system', 'Onboarding');