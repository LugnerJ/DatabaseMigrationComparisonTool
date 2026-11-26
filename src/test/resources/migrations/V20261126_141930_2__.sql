DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "reporting_user";
DROP USER IF EXISTS "manager_user";

CREATE TABLE "departments" (
    "department_id" INTEGER PRIMARY KEY,
    "department_name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" DECIMAL(15, 2),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "employees" (
    "employee_id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "hire_date" DATE,
    "salary" DECIMAL(12, 2),
    "dept_id" INTEGER REFERENCES "departments"("department_id"),
    "job_title" VARCHAR(100),
    "phone_number" VARCHAR(20),
    "address" TEXT,
    "postal_code" VARCHAR(20),
    "city" VARCHAR(100),
    "country" VARCHAR(100),
    "manager_id" INTEGER REFERENCES "employees"("employee_id")
);

CREATE TABLE "projects" (
    "project_id" INTEGER PRIMARY KEY,
    "project_name" VARCHAR(255) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "priority_level" INTEGER,
    "dept_owner_id" INTEGER REFERENCES "departments"("department_id"),
    "description" TEXT,
    "status" VARCHAR(50),
    "estimated_hours" INTEGER
);

CREATE TABLE "project_assignments" (
    "assignment_id" INTEGER PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("project_id"),
    "employee_id" INTEGER REFERENCES "employees"("employee_id"),
    "role_in_project" VARCHAR(100),
    "assigned_date" DATE,
    "hours_allocated" INTEGER,
    "is_lead" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER,
    "action_type" VARCHAR(50),
    "changed_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "old_value" TEXT,
    "new_value" TEXT,
    "performed_by" VARCHAR(100),
    "ip_address" VARCHAR(45),
    "session_id" VARCHAR(100),
    "details" TEXT
);

CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "manager_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON "departments" TO "reporting_user";
GRANT SELECT ON "employees" TO "reporting_user";
GRANT SELECT ON "projects" TO "reporting_user";
GRANT SELECT ON "project_assignments" TO "reporting_user";

GRANT SELECT, INSERT, UPDATE ON "employees" TO "manager_user";
GRANT SELECT, INSERT, UPDATE ON "projects" TO "manager_user";
GRANT SELECT, INSERT, UPDATE ON "project_assignments" TO "manager_user";

ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "is_fulltime" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employees" ADD COLUMN "termination_date" DATE;
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "employees" ADD COLUMN "tax_id" VARCHAR(50);

ALTER TABLE "projects" ADD COLUMN "is_external" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "funding_source" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "currency" VARCHAR(3);

ALTER TABLE "departments" ADD COLUMN "manager_id" INTEGER REFERENCES "employees"("employee_id");
ALTER TABLE "departments" ADD COLUMN "office_phone" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "building_code" VARCHAR(10);

ALTER TABLE "employee_audit_logs" ADD COLUMN "reason_code" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_critical" BOOLEAN DEFAULT FALSE;

INSERT INTO "departments" ("department_id", "department_name", "location", "budget") VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO "departments" ("department_id", "department_name", "location", "budget") VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO "departments" ("department_id", "department_name", "location", "budget") VALUES (3, 'Sales', 'Building C', 250000.00);
INSERT INTO "departments" ("department_id", "department_name", "location", "budget") VALUES (4, 'Marketing', 'Building A', 150000.00);
INSERT INTO "departments" ("department_id", "department_name", "location", "budget") VALUES (5, 'Operations', 'Building D', 300000.00);

INSERT INTO "employees" ("employee_id", "first_name", "last_name", "email", "dept_id", "job_title") VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 'CTO');
INSERT INTO "employees" ("employee_id", "first_name", "last_name", "email", "dept_id", "job_title") VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 'Engineer');
INSERT INTO "employees" ("employee_id", "first_name", "last_name", "email", "dept_id", "job_title") VALUES (103, 'Bob', 'Johnson', 'bob.j@corp.com', 2, 'HR Manager');

INSERT INTO "projects" ("project_id", "project_name", "dept_owner_id", "status") VALUES (501, 'Cloud Migration', 1, 'In-Progress');
INSERT INTO "projects" ("project_id", "project_name", "dept_owner_id", "status") VALUES (502, 'Recruitment Drive', 2, 'Planning');
INSERT INTO "projects" ("project_id", "project_name", "dept_owner_id", "status") VALUES (503, 'Q4 Sales Analysis', 3, 'Active');

INSERT INTO "project_assignments" ("assignment_id", "project_id", "employee_id", "role_in_project") VALUES (901, 501, 102, 'Developer');
INSERT INTO "project_assignments" ("assignment_id", "project_id", "employee_id", "role_in_project") VALUES (902, 502, 103, 'Coordinator');

INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "performed_by") VALUES (101, 'LOGIN', 'System');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "performed_by") VALUES (102, 'UPDATE', 'Admin');
INSERT INTO "employee_audit_logs" ("employee_id", "action_type", "performed_by") VALUES (103, 'INSERT', 'HR_Admin');

ALTER TABLE "employees" RENAME COLUMN "phone_number" TO "contact_number";
ALTER TABLE "employees" RENAME COLUMN "postal_code" TO "zip_code";
ALTER TABLE "projects" RENAME COLUMN "estimated_hours" TO "planned_hours";

ALTER TABLE "departments" ADD COLUMN "is_internal" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "log_source" VARCHAR(50);

-- Finalizing structural integrity
ALTER TABLE "projects" ADD COLUMN "compliance_level" INTEGER DEFAULT 1;
ALTER TABLE "departments" ADD COLUMN "division" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "security_clearance" INTEGER DEFAULT 0;
ALTER TABLE "project_assignments" ADD COLUMN "start_timestamp" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "project_assignments" ADD COLUMN "end_timestamp" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "severity_level" VARCHAR(20) DEFAULT 'INFO';
ALTER TABLE "departments" ADD COLUMN "tax_exempt" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "nickname" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "project_manager_id" INTEGER REFERENCES "employees"("employee_id");
ALTER TABLE "project_assignments" ADD COLUMN "comments" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_reverted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "created_by" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "projects" ADD COLUMN "last_reviewed" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "priority" INTEGER DEFAULT 1;
ALTER TABLE "employee_audit_logs" ADD COLUMN "transaction_id" BIGINT;
ALTER TABLE "departments" ADD COLUMN "contact_email" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "tags" VARCHAR(255);
ALTER TABLE "project_assignments" ADD COLUMN "is_billable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "error_log" TEXT;
ALTER TABLE "departments" ADD COLUMN "cost_center" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "hourly_rate" DECIMAL(12,2);
ALTER TABLE "projects" ADD COLUMN "budget_cap" DECIMAL(15,2);
ALTER TABLE "project_assignments" ADD COLUMN "allocation_percent" INTEGER DEFAULT 100;
ALTER TABLE "employee_audit_logs" ADD COLUMN "browser_user_agent" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "headcount_limit" INTEGER;
ALTER TABLE "employees" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "projects" ADD COLUMN "milestones" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "is_manager_approved" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "app_version" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "site_id" INTEGER;
ALTER TABLE "employees" ADD COLUMN "work_location" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "approved_by" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "region" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "emergency_phone" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "client_contact" VARCHAR(100);
ALTER TABLE "project_assignments" ADD COLUMN "phase" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "last_audit_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "employees" ADD COLUMN "skill_set" TEXT;
ALTER TABLE "projects" ADD COLUMN "category" VARCHAR(50);
ALTER TABLE "project_assignments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "execution_time_ms" INTEGER;
ALTER TABLE "departments" ADD COLUMN "is_managed" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employees" ADD COLUMN "is_contractor" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "is_template" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "created_by" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "client_ip" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "parent_dept_id" INTEGER;
ALTER TABLE "employees" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "total_tasks" INTEGER DEFAULT 0;
ALTER TABLE "project_assignments" ADD COLUMN "task_id_reference" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_processed" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "account_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "archive_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "project_assignments" ADD COLUMN "last_modified" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "employee_audit_logs" ADD COLUMN "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "departments" ADD COLUMN "update_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "employees" ADD COLUMN "update_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "update_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "project_assignments" ADD COLUMN "update_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "employee_audit_logs" ADD COLUMN "update_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "departments" ADD COLUMN "schema_version" VARCHAR(10) DEFAULT '1.0.0';
ALTER TABLE "employees" ADD COLUMN "schema_version" VARCHAR(10) DEFAULT '1.0.0';
ALTER TABLE "projects" ADD COLUMN "schema_version" VARCHAR(10) DEFAULT '1.0.0';
ALTER TABLE "project_assignments" ADD COLUMN "schema_version" VARCHAR(10) DEFAULT '1.0.0';
ALTER TABLE "employee_audit_logs" ADD COLUMN "schema_version" VARCHAR(10) DEFAULT '1.0.0'