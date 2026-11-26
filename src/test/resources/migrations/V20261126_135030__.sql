DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "salary_history";
DROP TABLE IF EXISTS "department_assignments";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "data_analyst_user";
CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "data_analyst_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "dept_name" VARCHAR(255) NOT NULL,
    "location_code" VARCHAR(50),
    "budget_allocation" NUMERIC(15, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "manager_email" VARCHAR(255)
);
CREATE TABLE "employees" (
    "emp_id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "hire_date" DATE NOT NULL,
    "employment_status" VARCHAR(50),
    "base_salary" NUMERIC(15, 2),
    "tax_id" VARCHAR(20),
    "contact_number" VARCHAR(20)
);
CREATE TABLE "department_assignments" (
    "assignment_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("emp_id"),
    "department_id" INTEGER REFERENCES "departments"("id"),
    "role_title" VARCHAR(100),
    "start_date" DATE,
    "end_date" DATE
);
CREATE TABLE "salary_history" (
    "history_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("emp_id"),
    "amount" NUMERIC(15, 2),
    "effective_date" DATE,
    "reason_code" VARCHAR(50)
);
CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "operation_type" VARCHAR(20),
    "recorded_at" TIMESTAMP,
    "actor_user" VARCHAR(100),
    "row_reference" INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO "db_admin_user";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "data_analyst_user";
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "preferred_language" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "parent_dept_id" INTEGER;
ALTER TABLE "salary_history" ADD COLUMN "currency_type" VARCHAR(10);
ALTER TABLE "salary_history" ADD COLUMN "bonus_amount" NUMERIC(15, 2);
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
INSERT INTO "departments" ("dept_name", "location_code", "budget_allocation", "manager_email") VALUES ('Engineering', 'NYC-01', 5000000.00, 'mgr1@company.com');
INSERT INTO "departments" ("dept_name", "location_code", "budget_allocation", "manager_email") VALUES ('Marketing', 'LON-02', 2500000.00, 'mgr2@company.com');
INSERT INTO "departments" ("dept_name", "location_code", "budget_allocation", "manager_email") VALUES ('Human Resources', 'TOK-03', 1000000.00, 'mgr3@company.com');
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "employment_status", "base_salary") VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 'Full-time', 85000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "employment_status", "base_salary") VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 'Full-time', 92000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "employment_status", "base_salary") VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, '2019-11-05', 'Part-time', 45000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "hire_date", "employment_status", "base_salary") VALUES ('Bob', 'Wilson', 'bwilson@corp.com', 3, '2022-06-12', 'Full-time', 60000.00);
INSERT INTO "salary_history" ("employee_id", "amount", "effective_date", "reason_code") VALUES (1, 85000.00, '2020-01-15', 'INITIAL');
INSERT INTO "salary_history" ("employee_id", "amount", "effective_date", "reason_code") VALUES (1, 90000.00, '2021-01-15', 'ANNUAL_REVIEW');
INSERT INTO "salary_history" ("employee_id", "amount", "effective_date", "reason_code") VALUES (2, 92000.00, '2021-03-22', 'INITIAL');
INSERT INTO "department_assignments" ("employee_id", "department_id", "role_title", "start_date") VALUES (1, 1, 'Senior Engineer', '2020-01-15');
INSERT INTO "department_assignments" ("employee_id", "department_id", "role_title", "start_date") VALUES (2, 1, 'Lead Engineer', '2021-03-22');
INSERT INTO "department_assignments" ("employee_id", "department_id", "role_title", "start_date") VALUES (3, 2, 'Marketing Analyst', '2019-11-05');
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 1);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 2);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 3);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 4);
ALTER TABLE "employees" ALTER COLUMN "email" SET DATA TYPE VARCHAR(300);
ALTER TABLE "departments" ALTER COLUMN "dept_name" SET DATA TYPE VARCHAR(300);
ALTER TABLE "departments" ALTER COLUMN "location_code" SET DATA TYPE VARCHAR(100);
ALTER TABLE "salary_history" ALTER COLUMN "amount" SET DATA TYPE NUMERIC(20, 2);
ALTER TABLE "employee_audit_logs" ALTER COLUMN "table_name" SET DATA TYPE VARCHAR(200);
ALTER TABLE "employees" ALTER COLUMN "first_name" SET DATA TYPE VARCHAR(150);
ALTER TABLE "employees" ALTER COLUMN "last_name" SET DATA TYPE VARCHAR(150);
ALTER TABLE "employees" ALTER COLUMN "employment_status" SET DATA TYPE VARCHAR(100);
ALTER TABLE "department_assignments" ALTER COLUMN "role_title" SET DATA TYPE VARCHAR(200);
ALTER TABLE "departments" ALTER COLUMN "manager_email" SET DATA TYPE VARCHAR(300);
ALTER TABLE "employees" ALTER COLUMN "contact_number" SET DATA TYPE VARCHAR(30);
ALTER TABLE "salary_history" ALTER COLUMN "reason_code" SET DATA TYPE VARCHAR(100);
ALTER TABLE "employee_audit_logs" ALTER COLUMN "actor_user" SET DATA TYPE VARCHAR(150);
ALTER TABLE "employees" ALTER COLUMN "middle_name" SET DATA TYPE VARCHAR(150);
ALTER TABLE "employees" ALTER COLUMN "emergency_contact" SET DATA TYPE VARCHAR(300);
ALTER TABLE "employees" ALTER COLUMN "preferred_language" SET DATA TYPE VARCHAR(50);
ALTER TABLE "salary_history" ALTER COLUMN "currency_type" SET DATA TYPE VARCHAR(20);
ALTER TABLE "salary_history" ALTER COLUMN "bonus_amount" SET DATA TYPE NUMERIC(20, 2);
ALTER TABLE "employee_audit_logs" ALTER COLUMN "ip_address" SET DATA TYPE VARCHAR(64);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO "employee_audit_logs" ("table_name", "operation_type", "recorded_at", "actor_user", "row_reference") VALUES ('schema_migration', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 0)