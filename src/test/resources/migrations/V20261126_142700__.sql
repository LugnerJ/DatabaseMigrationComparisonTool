DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "department_budgets";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "client_contacts";
DROP TABLE IF EXISTS "office_locations";
DROP USER IF EXISTS "app_manager";
DROP USER IF EXISTS "report_viewer";

CREATE USER "app_manager" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "report_viewer" WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "office_locations" (
    "location_id" INTEGER PRIMARY KEY,
    "city_name" VARCHAR(100),
    "country_code" VARCHAR(3),
    "building_name" VARCHAR(200),
    "capacity" INTEGER,
    "is_active" BOOLEAN
);

CREATE TABLE "departments" (
    "dept_id" INTEGER PRIMARY KEY,
    "dept_name" VARCHAR(100),
    "manager_id" INTEGER,
    "established_date" DATE,
    "cost_center_code" VARCHAR(20),
    "region_code" VARCHAR(10)
);

CREATE TABLE "employees" (
    "emp_id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(50),
    "last_name" VARCHAR(50),
    "email_address" VARCHAR(255),
    "hire_date" DATE,
    "salary_amount" NUMERIC(15, 2),
    "dept_id" INTEGER REFERENCES "departments"("dept_id"),
    "job_title" VARCHAR(100),
    "office_id" INTEGER REFERENCES "office_locations"("location_id"),
    "is_remote" BOOLEAN,
    "supervisor_id" INTEGER
);

CREATE TABLE "projects" (
    "project_id" INTEGER PRIMARY KEY,
    "project_title" VARCHAR(250),
    "start_date" DATE,
    "end_date" DATE,
    "budget_allocated" NUMERIC(20, 2),
    "priority_level" VARCHAR(20),
    "lead_emp_id" INTEGER REFERENCES "employees"("emp_id")
);

CREATE TABLE "client_contacts" (
    "contact_id" INTEGER PRIMARY KEY,
    "full_name" VARCHAR(150),
    "phone_number" VARCHAR(30),
    "associated_project_id" INTEGER REFERENCES "projects"("project_id"),
    "notes" TEXT
);

CREATE TABLE "department_budgets" (
    "budget_id" INTEGER PRIMARY KEY,
    "dept_id" INTEGER REFERENCES "departments"("dept_id"),
    "fiscal_year" INTEGER,
    "total_allocated" NUMERIC(20, 2),
    "spent_amount" NUMERIC(20, 2),
    "description" TEXT
);

CREATE TABLE "project_assignments" (
    "assignment_id" INTEGER PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("project_id"),
    "emp_id" INTEGER REFERENCES "employees"("emp_id"),
    "role_in_project" VARCHAR(100),
    "hours_assigned" INTEGER,
    "assignment_start" DATE
);

CREATE TABLE "employee_audit_logs" (
    "log_id" INTEGER PRIMARY KEY,
    "emp_id" INTEGER REFERENCES "employees"("emp_id"),
    "action_performed" VARCHAR(50),
    "timestamp" TIMESTAMP,
    "changed_by_user" VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON "employees" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "departments" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "projects" TO "app_manager";
GRANT SELECT ON "employees" TO "report_viewer";
GRANT SELECT ON "departments" TO "report_viewer";
GRANT SELECT ON "projects" TO "report_viewer";
GRANT SELECT ON "department_budgets" TO "report_viewer";

INSERT INTO "office_locations" ("location_id", "city_name", "country_code", "building_name", "capacity", "is_active") VALUES (1, 'New York', 'USA', 'HQ One', 500, TRUE);
INSERT INTO "office_locations" ("location_id", "city_name", "country_code", "building_name", "capacity", "is_active") VALUES (2, 'London', 'GBR', 'Tower Bridge', 300, TRUE);
INSERT INTO "departments" ("dept_id", "dept_name", "manager_id", "established_date", "cost_center_code", "region_code") VALUES (10, 'Engineering', 101, '2020-01-15', 'CC-001', 'US-EAST');
INSERT INTO "departments" ("dept_id", "dept_name", "manager_id", "established_date", "cost_center_code", "region_code") VALUES (20, 'Sales', 102, '2021-06-20', 'CC-002', 'EU-WEST');
INSERT INTO "employees" ("emp_id", "first_name", "last_name", "email_address", "hire_date", "salary_amount", "dept_id", "job_title", "office_id", "is_remote", "supervisor_id") VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-02-01', 120000.00, 10, 'Manager', 1, FALSE, NULL);
INSERT INTO "employees" ("emp_id", "first_name", "last_name", "email_address", "hire_date", "salary_amount", "dept_id", "job_title", "office_id", "is_remote", "supervisor_id") VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-07-01', 95000.00, 20, 'Lead Sales', 2, TRUE, 101);
INSERT INTO "projects" ("project_id", "project_title", "start_date", "end_date", "budget_allocated", "priority_level", "lead_emp_id") VALUES (500, 'Migration Alpha', '2023-01-01', '2023-12-31', 500000.00, 'High', 101);
INSERT INTO "projects" ("project_id", "project_title", "start_date", "end_date", "budget_allocated", "priority_level", "lead_emp_id") VALUES (501, 'Sales Expansion', '2023-03-01', '2024-03-01', 250000.00, 'Medium', 102);
INSERT INTO "department_budgets" ("budget_id", "dept_id", "fiscal_year", "total_allocated", "spent_amount", "description") VALUES (1001, 10, 2023, 1000000.00, 450000.00, 'Engineering annual budget');
INSERT INTO "department_budgets" ("budget_id", "dept_id", "fiscal_year", "total_allocated", "spent_amount", "description") VALUES (1002, 20, 2023, 500000.00, 200000.00, 'Sales annual budget');
INSERT INTO "project_assignments" ("assignment_id", "project_id", "emp_id", "role_in_project", "hours_assigned", "assignment_start") VALUES (9001, 500, 101, 'Owner', 40, '2023-01-01');
INSERT INTO "project_assignments" ("assignment_id", "project_id", "emp_id", "role_in_project", "hours_assigned", "assignment_start") VALUES (9002, 501, 102, 'Lead', 35, '2023-03-01');
INSERT INTO "client_contacts" ("contact_id", "full_name", "phone_number", "associated_project_id", "notes") VALUES (1, 'John Doe', '+1-555-0199', 500, 'Primary lead for migration');
INSERT INTO "client_contacts" ("contact_id", "full_name", "phone_number", "associated_project_id", "notes") VALUES (2, 'Jane Doe', '+44-20-7946', 501, 'Regional sales contact');
INSERT INTO "employee_audit_logs" ("log_id", "emp_id", "action_performed", "timestamp", "changed_by_user") VALUES (1, 101, 'CREATE', '2023-01-01 10:00:00', 'admin');
INSERT INTO "employee_audit_logs" ("log_id", "emp_id", "action_performed", "timestamp", "changed_by_user") VALUES (2, 102, 'CREATE', '2023-01-01 10:05:00', 'admin');
ALTER TABLE "office_locations" ADD COLUMN "internal_code" VARCHAR(10);
ALTER TABLE "departments" ADD COLUMN "active_flag" BOOLEAN;
ALTER TABLE "employees" ADD COLUMN "secondary_email" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "is_closed" BOOLEAN;
ALTER TABLE "client_contacts" ADD COLUMN "email_contact" VARCHAR(255);
ALTER TABLE "department_budgets" ADD COLUMN "currency_type" VARCHAR(5);
ALTER TABLE "project_assignments" ADD COLUMN "is_billable" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "prev_salary" NUMERIC(15,2);
UPDATE "employees" SET "secondary_email" = 'none@company.com';
UPDATE "departments" SET "active_flag" = TRUE;
UPDATE "projects" SET "is_closed" = FALSE;
UPDATE "client_contacts" SET "email_contact" = 'unknown@client.com';
UPDATE "department_budgets" SET "currency_type" = 'USD';
UPDATE "project_assignments" SET "is_billable" = TRUE;
UPDATE "employee_audit_logs" SET "prev_salary" = 0.00;
ALTER TABLE "office_locations" ALTER COLUMN "is_active" SET DEFAULT TRUE;
ALTER TABLE "departments" ALTER COLUMN "active_flag" SET DEFAULT TRUE;
ALTER TABLE "employees" ALTER COLUMN "is_remote" SET DEFAULT FALSE;
ALTER TABLE "projects" ALTER COLUMN "is_closed" SET DEFAULT FALSE;
ALTER TABLE "project_assignments" ALTER COLUMN "is_billable" SET DEFAULT TRUE;
ALTER TABLE "employees" ALTER COLUMN "salary_amount" SET DEFAULT 0.00;
ALTER TABLE "departments" ADD COLUMN "location_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "department_id" INTEGER;
ALTER TABLE "client_contacts" ADD COLUMN "created_at" TIMESTAMP;
ALTER TABLE "department_budgets" ADD COLUMN "last_reviewed" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "priority" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "system_host" VARCHAR(50);
UPDATE "client_contacts" SET "created_at" = '2023-01-01 00:00:00';
UPDATE "department_budgets" SET "last_reviewed" = '2023-01-01';
UPDATE "project_assignments" SET "priority" = 1;
UPDATE "employee_audit_logs" SET "system_host" = 'server-01';
ALTER TABLE "employees" ADD COLUMN "status" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "headcount_limit" INTEGER;
ALTER TABLE "client_contacts" ADD COLUMN "is_primary" BOOLEAN;
ALTER TABLE "department_budgets" ADD COLUMN "region_id" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "task_details" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "session_id" VARCHAR(64);
UPDATE "employees" SET "status" = 'Active';
UPDATE "projects" SET "manager_id" = 101;
UPDATE "departments" SET "headcount_limit" = 100;
UPDATE "client_contacts" SET "is_primary" = TRUE;
UPDATE "department_budgets" SET "region_id" = 1;
UPDATE "project_assignments" SET "task_details" = 'TBD';
UPDATE "employee_audit_logs" SET "session_id" = 'sess_001';
ALTER TABLE "employees" ADD COLUMN "contract_type" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "phase" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "office_id" INTEGER;
ALTER TABLE "client_contacts" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "department_budgets" ADD COLUMN "department_category" VARCHAR(50);
ALTER TABLE "project_assignments" ADD COLUMN "end_date" DATE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "error_code" INTEGER;
UPDATE "employees" SET "contract_type" = 'Full-Time';
UPDATE "projects" SET "phase" = 'Planning';
UPDATE "departments" SET "office_id" = 1;
UPDATE "client_contacts" SET "preferred_language" = 'EN';
UPDATE "department_budgets" SET "department_category" = 'OPERATIONAL';
UPDATE "project_assignments" SET "end_date" = '2023-12-31';
UPDATE "employee_audit_logs" SET "error_code" = 0;
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(150);
ALTER TABLE "projects" ADD COLUMN "client_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "contact_email" VARCHAR(100);
ALTER TABLE "client_contacts" ADD COLUMN "is_active" BOOLEAN;
ALTER TABLE "department_budgets" ADD COLUMN "is_approved" BOOLEAN;
ALTER TABLE "project_assignments" ADD COLUMN "is_completed" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_successful" BOOLEAN;
UPDATE "employees" SET "emergency_contact" = 'Not Provided';
UPDATE "projects" SET "client_id" = 1;
UPDATE "departments" SET "contact_email" = 'dept@company.com';
UPDATE "client_contacts" SET "is_active" = TRUE;
UPDATE "department_budgets" SET "is_approved" = TRUE;
UPDATE "project_assignments" SET "is_completed" = FALSE;
UPDATE "employee_audit_logs" SET "is_successful" = TRUE;
ALTER TABLE "employees" ADD COLUMN "bank_account" VARCHAR(30);
ALTER TABLE "projects" ADD COLUMN "security_clearance" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "is_public" BOOLEAN;
ALTER TABLE "client_contacts" ADD COLUMN "contact_type" VARCHAR(20);
ALTER TABLE "department_budgets" ADD COLUMN "notes" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "review_score" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_ip" VARCHAR(45);
UPDATE "employees" SET "bank_account" = '0000000000';
UPDATE "projects" SET "security_clearance" = 'Public';
UPDATE "departments" SET "is_public" = TRUE;
UPDATE "client_contacts" SET "contact_type" = 'Standard';
UPDATE "department_budgets" SET "notes" = 'None';
UPDATE "project_assignments" SET "review_score" = 5;
UPDATE "employee_audit_logs" SET "request_ip" = '127.0.0.1';
ALTER TABLE "employees" ADD COLUMN "is_manager" BOOLEAN;
ALTER TABLE "projects" ADD COLUMN "is_visible" BOOLEAN;
ALTER TABLE "departments" ADD COLUMN "parent_dept_id" INTEGER;
ALTER TABLE "client_contacts" ADD COLUMN "fax_number" VARCHAR(30);
ALTER TABLE "department_budgets" ADD COLUMN "allocated_by" VARCHAR(50);
ALTER TABLE "project_assignments" ADD COLUMN "assigned_by" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "client_version" VARCHAR(20);
UPDATE "employees" SET "is_manager" = FALSE;
UPDATE "projects" SET "is_visible" = TRUE;
UPDATE "departments" SET "parent_dept_id" = 0;
UPDATE "client_contacts" SET "fax_number" = 'N/A';
UPDATE "department_budgets" SET "allocated_by" = 'admin';
UPDATE "project_assignments" SET "assigned_by" = 'admin';
UPDATE "employee_audit_logs" SET "client_version" = '1.0.0';