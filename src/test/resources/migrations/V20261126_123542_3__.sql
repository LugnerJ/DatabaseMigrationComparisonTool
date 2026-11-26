DROP TABLE IF EXISTS "employee_audit";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "db_read_user";
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "budget" DECIMAL(15, 2)
);
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "hire_date" DATE,
    "salary" DECIMAL(15, 2),
    "is_active" BOOLEAN DEFAULT TRUE,
    "phone" VARCHAR(50),
    "address" TEXT
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "start_date" DATE,
    "end_date" DATE,
    "priority" INTEGER,
    "manager_id" INTEGER REFERENCES "employees"("id")
);
CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "role" VARCHAR(100),
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employee_audit" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER,
    "action" VARCHAR(50),
    "changed_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "old_value" TEXT,
    "new_value" TEXT,
    "performed_by" VARCHAR(100)
);
CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "db_read_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO "db_admin_user";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "db_read_user";
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Human Resources', 'Building B', 1000000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary") VALUES ('John', 'Doe', 'john.doe@example.com', 1, 85000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary") VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 92000.00);
INSERT INTO "projects" ("title", "description", "priority", "manager_id") VALUES ('Migration Project', 'Database migration tasks', 1, 1);
INSERT INTO "project_assignments" ("project_id", "employee_id", "role") VALUES (1, 2, 'Lead Developer');
INSERT INTO "employee_audit" ("employee_id", "action", "new_value") VALUES (1, 'CREATE', 'User initialized');
INSERT INTO "employee_audit" ("employee_id", "action", "new_value") VALUES (2, 'CREATE', 'User initialized');
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Marketing', 'Building C', 2000000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary") VALUES ('Alice', 'Johnson', 'alice.j@example.com', 3, 75000.00);
INSERT INTO "projects" ("title", "description", "priority", "manager_id") VALUES ('Q4 Marketing', 'Campaign planning', 2, 2);
INSERT INTO "project_assignments" ("project_id", "employee_id", "role") VALUES (2, 3, 'Specialist');
INSERT INTO "employee_audit" ("employee_id", "action", "new_value") VALUES (3, 'CREATE', 'User initialized');
ALTER TABLE "departments" ADD COLUMN "head_of_department" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "performance_rating" INTEGER;
ALTER TABLE "projects" ADD COLUMN "is_completed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "hours_allocated" INTEGER;
ALTER TABLE "employee_audit" ADD COLUMN "ip_address" VARCHAR(45);
UPDATE "employees" SET "performance_rating" = 5 WHERE "id" = 1;
UPDATE "employees" SET "performance_rating" = 4 WHERE "id" = 2;
UPDATE "projects" SET "is_completed" = TRUE WHERE "id" = 1;
UPDATE "project_assignments" SET "hours_allocated" = 40 WHERE "id" = 1;
UPDATE "departments" SET "head_of_department" = 'John Doe' WHERE "id" = 1;
UPDATE "departments" SET "head_of_department" = 'Jane Smith' WHERE "id" = 3;
UPDATE "employee_audit" SET "ip_address" = '192.168.1.1' WHERE "id" = 1;
UPDATE "employee_audit" SET "ip_address" = '192.168.1.2' WHERE "id" = 2;
UPDATE "employee_audit" SET "ip_address" = '192.168.1.3' WHERE "id" = 3;
INSERT INTO "departments" ("name", "location", "budget", "head_of_department") VALUES ('Finance', 'Building D', 3500000.00, 'Robert Brown');
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary", "performance_rating") VALUES ('Robert', 'Brown', 'robert.b@example.com', 4, 95000.00, 5);
INSERT INTO "projects" ("title", "description", "priority", "manager_id", "is_completed") VALUES ('Audit 2024', 'Internal fiscal review', 1, 4, FALSE);
INSERT INTO "project_assignments" ("project_id", "employee_id", "role", "hours_allocated") VALUES (3, 4, 'Financial Analyst', 80);
INSERT INTO "employee_audit" ("employee_id", "action", "new_value", "ip_address") VALUES (4, 'CREATE', 'Manager initialized', '192.168.1.4');
UPDATE "employees" SET "salary" = "salary" * 1.05 WHERE "performance_rating" = 5;
UPDATE "departments" SET "budget" = "budget" + 100000 WHERE "name" = 'Engineering';
UPDATE "projects" SET "priority" = "priority" + 1 WHERE "priority" < 3;
UPDATE "project_assignments" SET "hours_allocated" = "hours_allocated" + 10 WHERE "role" = 'Lead Developer';
UPDATE "employees" SET "phone" = '555-0101' WHERE "id" = 1;
UPDATE "employees" SET "phone" = '555-0102' WHERE "id" = 2;
UPDATE "employees" SET "phone" = '555-0103' WHERE "id" = 3;
UPDATE "employees" SET "phone" = '555-0104' WHERE "id" = 4;
UPDATE "projects" SET "description" = 'High priority migration task' WHERE "id" = 1;
UPDATE "departments" SET "location" = 'Building E' WHERE "name" = 'Finance';
UPDATE "employee_audit" SET "action" = 'UPDATED_ROLE' WHERE "id" = 1;
INSERT INTO "employee_audit" ("employee_id", "action", "new_value", "ip_address", "performed_by") VALUES (1, 'PAY_RAISE', 'Increased by 5%', '192.168.1.1', 'admin');
INSERT INTO "employee_audit" ("employee_id", "action", "new_value", "ip_address", "performed_by") VALUES (4, 'PAY_RAISE', 'Increased by 5%', '192.168.1.4', 'admin');
INSERT INTO "projects" ("title", "description", "priority", "manager_id") VALUES ('Offsite Event', 'Company annual party', 5, 2);
INSERT INTO "project_assignments" ("project_id", "employee_id", "role", "hours_allocated") VALUES (4, 1, 'Planner', 5);
INSERT INTO "project_assignments" ("project_id", "employee_id", "role", "hours_allocated") VALUES (4, 2, 'Coordinator', 10);
UPDATE "employees" SET "address" = '123 Main St' WHERE "id" = 1;
UPDATE "employees" SET "address" = '456 Oak Ave' WHERE "id" = 2;
UPDATE "employees" SET "address" = '789 Pine Rd' WHERE "id" = 3;
UPDATE "employees" SET "address" = '101 Maple Ln' WHERE "id" = 4;
UPDATE "departments" SET "budget" = "budget" - 50000 WHERE "name" = 'Human Resources';
UPDATE "projects" SET "end_date" = '2024-12-31' WHERE "id" = 3;
UPDATE "projects" SET "start_date" = '2024-01-01' WHERE "id" = 1;
UPDATE "project_assignments" SET "assigned_at" = CURRENT_TIMESTAMP WHERE "id" = 4;
UPDATE "employee_audit" SET "performed_by" = 'system' WHERE "performed_by" IS NULL;
UPDATE "employees" SET "is_active" = FALSE WHERE "id" = 3;
UPDATE "employees" SET "is_active" = TRUE WHERE "id" = 1;
UPDATE "employees" SET "is_active" = TRUE WHERE "id" = 2;
UPDATE "employees" SET "is_active" = TRUE WHERE "id" = 4;
UPDATE "departments" SET "location" = 'Building F' WHERE "name" = 'Marketing';
UPDATE "projects" SET "priority" = 3 WHERE "id" = 4;
UPDATE "project_assignments" SET "role" = 'Senior Financial Analyst' WHERE "id" = 3;
INSERT INTO "employee_audit" ("employee_id", "action", "new_value", "ip_address", "performed_by") VALUES (3, 'STATUS_CHANGE', 'Deactivated', '192.168.1.5', 'admin');
UPDATE "employees" SET "salary" = 100000 WHERE "id" = 4;
UPDATE "departments" SET "budget" = 4000000 WHERE "name" = 'Finance';
UPDATE "projects" SET "title" = 'Fiscal Audit 2024' WHERE "id" = 3;
UPDATE "project_assignments" SET "hours_allocated" = 90 WHERE "id" = 3;
UPDATE "employee_audit" SET "performed_by" = 'super_admin' WHERE "performed_by" = 'admin';
UPDATE "employees" SET "performance_rating" = 3 WHERE "id" = 3;
UPDATE "departments" SET "head_of_department" = 'Jane Smith' WHERE "id" = 1;
UPDATE "projects" SET "description" = 'Updated marketing tasks' WHERE "id" = 2;
UPDATE "project_assignments" SET "role" = 'Junior Marketing' WHERE "id" = 2;
UPDATE "employee_audit" SET "action" = 'ROLE_CHANGE' WHERE "id" = 2;
UPDATE "employees" SET "email" = 'john.d@company.com' WHERE "id" = 1;
UPDATE "employees" SET "email" = 'jane.s@company.com' WHERE "id" = 2;
UPDATE "employees" SET "email" = 'alice.j@company.com' WHERE "id" = 3;
UPDATE "employees" SET "email" = 'robert.b@company.com' WHERE "id" = 4;
UPDATE "departments" SET "location" = 'Headquarters' WHERE "name" = 'Engineering';
UPDATE "projects" SET "priority" = 1 WHERE "id" = 1;
UPDATE "project_assignments" SET "hours_allocated" = 50 WHERE "id" = 1;
UPDATE "employee_audit" SET "ip_address" = '10.0.0.1' WHERE "id" = 4;
UPDATE "employees" SET "hire_date" = '2020-01-01' WHERE "id" = 1;
UPDATE "employees" SET "hire_date" = '2021-05-15' WHERE "id" = 2;
UPDATE "employees" SET "hire_date" = '2022-03-10' WHERE "id" = 3;
UPDATE "employees" SET "hire_date" = '2019-11-20' WHERE "id" = 4;
UPDATE "departments" SET "name" = 'Systems Engineering' WHERE "id" = 1;
UPDATE "projects" SET "title" = 'Q4 Marketing Review' WHERE "id" = 2;
UPDATE "project_assignments" SET "role" = 'Analyst' WHERE "id" = 2;
UPDATE "employee_audit" SET "action" = 'INFO_UPDATE' WHERE "id" = 5;
UPDATE "employees" SET "salary" = 95000 WHERE "id" = 1;
UPDATE "employees" SET "salary" = 100000 WHERE "id" = 2;
UPDATE "employees" SET "salary" = 80000 WHERE "id" = 3;
UPDATE "employees" SET "salary" = 110000 WHERE "id" = 4;
UPDATE "departments" SET "budget" = 5500000 WHERE "id" = 1;
UPDATE "projects" SET "priority" = 2 WHERE "id" = 2;
UPDATE "project_assignments" SET "hours_allocated" = 15 WHERE "id" = 2;
UPDATE "employee_audit" SET "performed_by" = 'audit_bot' WHERE "id" = 3;
UPDATE "employees" SET "performance_rating" = 5 WHERE "id" = 1;
UPDATE "employees" SET "performance_rating" = 5 WHERE "id" = 2;
UPDATE "employees" SET "performance_rating" = 2 WHERE "id" = 3;
UPDATE "employees" SET "performance_rating" = 4 WHERE "id" = 4;
UPDATE "departments" SET "head_of_department" = 'John D' WHERE "id" = 1;
UPDATE "projects" SET "description" = 'Marketing planning for year end' WHERE "id" = 2;
UPDATE "project_assignments" SET "role" = 'Team Lead' WHERE "id" = 1;
UPDATE "employee_audit" SET "action" = 'SYSTEM_SYNC' WHERE "id" = 6;
UPDATE "employees" SET "address" = '999 New Way' WHERE "id" = 1;
UPDATE "employees" SET "address" = '888 New Ave' WHERE "id" = 2;
UPDATE "employees" SET "address" = '777 New Rd' WHERE "id" = 3;
UPDATE "employees" SET "address" = '666 New Ln' WHERE "id" = 4;
UPDATE "departments" SET "location" = 'Suite 100' WHERE "id" = 1;
UPDATE "projects" SET "priority" = 1 WHERE "id" = 3;
UPDATE "project_assignments" SET "hours_allocated" = 100 WHERE "id" = 3;
UPDATE "employee_audit" SET "performed_by" = 'master_user' WHERE "id" = 4;
UPDATE "employees" SET "is_active" = TRUE WHERE "id" = 3;
UPDATE "departments" SET "budget" = 4500000 WHERE "id" = 4;
UPDATE "projects" SET "is_completed" = FALSE WHERE "id" = 4;
UPDATE "project_assignments" SET "assigned_at" = '2024-01-01 09:00:00' WHERE "id" = 4;
UPDATE "employee_audit" SET "action" = 'REFRESH_DATA' WHERE "id" = 2;
UPDATE "employees" SET "phone" = '555-9999' WHERE "id" = 1;
UPDATE "employees" SET "phone" = '555-8888' WHERE "id" = 2;
UPDATE "employees" SET "phone" = '555-7777' WHERE "id" = 3;
UPDATE "employees" SET "phone" = '555-6666' WHERE "id" = 4;
UPDATE "departments" SET "name" = 'Engineering Dev' WHERE "id" = 1;
UPDATE "projects" SET "title" = 'Year End Audit' WHERE "id" = 3;
UPDATE "project_assignments" SET "role" = 'Analyst Lead' WHERE "id" = 3;
UPDATE "employee_audit" SET "performed_by" = 'root' WHERE "id" = 1;
UPDATE "employees" SET "salary" = 98000 WHERE "id" = 1;
UPDATE "employees" SET "salary" = 105000 WHERE "id" = 2;
UPDATE "employees" SET "salary" = 78000 WHERE "id" = 3;
UPDATE "employees" SET "salary" = 115000 WHERE "id" = 4;
UPDATE "departments" SET "budget" = 6000000 WHERE "id" = 1;
UPDATE "projects" SET "priority" = 1 WHERE "id" = 4;
UPDATE "project_assignments" SET "hours_allocated" = 20 WHERE "id" = 4;
UPDATE "employee_audit" SET "action" = 'DONE' WHERE "id" = 5;
UPDATE "employees" SET "performance_rating" = 5 WHERE "id" = 1;
UPDATE "employees" SET "performance_rating" = 5 WHERE "id" = 2;
UPDATE "employees" SET "performance_rating" = 3 WHERE "id" = 3;
UPDATE "employees" SET "performance_rating" = 5 WHERE "id" = 4;
UPDATE "departments" SET "head_of_department" = 'John' WHERE "id" = 1;
UPDATE "projects" SET "description" = 'Company Event' WHERE "id" = 4;
UPDATE "project_assignments" SET "role" = 'Planner' WHERE "id" = 4;
UPDATE "employee_audit" SET "performed_by" = 'admin' WHERE "id" = 6;
UPDATE "employees" SET "address" = '1 City Plaza' WHERE "id" = 1;
UPDATE "employees" SET "address" = '2 City Plaza' WHERE "id" = 2;
UPDATE "employees" SET "address" = '3 City Plaza' WHERE "id" = 3;
UPDATE "employees" SET "address" = '4 City Plaza' WHERE "id" = 4;
UPDATE "departments" SET "location" = 'Central' WHERE "id" = 1;
UPDATE "projects" SET "priority" = 1 WHERE "id" = 1;
UPDATE "project_assignments" SET "hours_allocated" = 50 WHERE "id" = 1;
UPDATE "employee_audit" SET "performed_by" = 'admin' WHERE "id" = 2;
UPDATE "employees" SET "is_active" = TRUE WHERE "id" = 3;
UPDATE "departments" SET "budget" = 5000000 WHERE "id" = 4;
UPDATE "projects" SET "is_completed" = TRUE WHERE "id" = 4;
UPDATE "project_assignments" SET "assigned_at" = '2024-02-01 10:00:00' WHERE "id" = 4;
UPDATE "employee_audit" SET "action" = 'FINISH' WHERE "id" = 3