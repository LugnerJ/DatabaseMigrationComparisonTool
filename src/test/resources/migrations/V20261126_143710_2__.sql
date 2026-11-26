DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "salary_history";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "departments";
DROP TABLE IF EXISTS "employees";
DROP USER IF EXISTS "app_service_user";
DROP USER IF EXISTS "read_only_reporter";
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "read_only_reporter" WITH PASSWORD 'iAmAHighlySecure!Password!1';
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
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255) UNIQUE,
    "hire_date" DATE,
    "job_title" VARCHAR(100),
    "salary" NUMERIC(12, 2),
    "manager_id" INTEGER REFERENCES "employees"("id"),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255),
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50),
    "priority" INTEGER,
    "department_id" INTEGER REFERENCES "departments"("id")
);
CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "project_id" INTEGER REFERENCES "projects"("id"),
    "role" VARCHAR(100),
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "salary_history" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "old_salary" NUMERIC(12, 2),
    "new_salary" NUMERIC(12, 2),
    "change_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employee_audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "operation" VARCHAR(50),
    "user_executed" VARCHAR(100),
    "recorded_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "app_service_user";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "read_only_reporter";
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Human Resources', 'Chicago', 1500000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Marketing', 'San Francisco', 2500000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Sales', 'Austin', 3000000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Operations', 'Seattle', 4000000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Senior Engineer', 120000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Junior Engineer', 85000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 'HR Specialist', 70000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (3, 'Diana', 'Prince', 'diana@company.com', 'Marketing Lead', 95000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (4, 'Edward', 'Norton', 'edward@company.com', 'Sales Rep', 65000.00);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Cloud Migration', '2023-01-10', 'In Progress', 1, 1);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Internal Training', '2023-02-15', 'Planned', 2, 2);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Q3 Campaign', '2023-03-01', 'In Progress', 1, 3);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Client Outreach', '2023-04-10', 'Pending', 3, 4);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Inventory Audit', '2023-05-20', 'Completed', 2, 5);
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (1, 1, 'Lead Architect');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (2, 1, 'Developer');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (3, 2, 'Coordinator');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (4, 3, 'Campaign Manager');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (5, 4, 'Representative');
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (1, 110000.00, 120000.00);
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (2, 80000.00, 85000.00);
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (3, 65000.00, 70000.00);
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (4, 90000.00, 95000.00);
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (5, 60000.00, 65000.00);
INSERT INTO "employee_audit_logs" ("table_name", "operation", "user_executed") VALUES ('employees', 'INSERT', 'admin');
INSERT INTO "employee_audit_logs" ("table_name", "operation", "user_executed") VALUES ('employees', 'INSERT', 'admin');
INSERT INTO "employee_audit_logs" ("table_name", "operation", "user_executed") VALUES ('employees', 'INSERT', 'admin');
INSERT INTO "employee_audit_logs" ("table_name", "operation", "user_executed") VALUES ('employees', 'INSERT', 'admin');
INSERT INTO "employee_audit_logs" ("table_name", "operation", "user_executed") VALUES ('employees', 'INSERT', 'admin');
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Research', 'Boston', 2000000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Security', 'Austin', 1200000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Legal', 'New York', 800000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Finance', 'Chicago', 2200000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Facilities', 'San Francisco', 500000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (6, 'Frank', 'Castle', 'frank@company.com', 'Researcher', 92000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (7, 'Grace', 'Hopper', 'grace@company.com', 'Security Analyst', 98000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (8, 'Hank', 'Pym', 'hank@company.com', 'Legal Advisor', 105000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (9, 'Ivy', 'Pepper', 'ivy@company.com', 'Accountant', 75000.00);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "job_title", "salary") VALUES (10, 'Jack', 'Frost', 'jack@company.com', 'Facility Manager', 55000.00);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Data Mining', '2023-06-01', 'Started', 2, 6);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Firewall Upgrade', '2023-07-01', 'Planned', 1, 7);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Contract Review', '2023-08-01', 'In Progress', 2, 8);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Budget Forecasting', '2023-09-01', 'Pending', 3, 9);
INSERT INTO "projects" ("title", "start_date", "status", "priority", "department_id") VALUES ('Office Move', '2023-10-01', 'In Progress', 1, 10);
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (6, 6, 'Researcher');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (7, 7, 'Security Engineer');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (8, 8, 'Counsel');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (9, 9, 'Financial Analyst');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (10, 10, 'Planner');
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (6, 88000.00, 92000.00);
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (7, 95000.00, 98000.00);
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (8, 100000.00, 105000.00);
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (9, 70000.00, 75000.00);
INSERT INTO "salary_history" ("employee_id", "old_salary", "new_salary") VALUES (10, 50000.00, 55000.00)