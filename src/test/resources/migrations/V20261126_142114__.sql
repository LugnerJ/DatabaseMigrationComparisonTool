DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_migrator";
DROP USER IF EXISTS "app_reporter";
CREATE USER "db_migrator" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_reporter" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "code" VARCHAR(10) UNIQUE NOT NULL,
    "budget" DECIMAL(15, 2),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "salary" DECIMAL(12, 2),
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(500) NOT NULL,
    "description" TEXT,
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50)
);
CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER NOT NULL REFERENCES "employees"("id"),
    "project_id" INTEGER NOT NULL REFERENCES "projects"("id"),
    "role" VARCHAR(100),
    "assigned_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employee_audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER NOT NULL REFERENCES "employees"("id"),
    "change_type" VARCHAR(50),
    "changed_by" VARCHAR(100),
    "change_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "old_value" TEXT,
    "new_value" TEXT
);
INSERT INTO "departments" ("name", "code", "budget") VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO "departments" ("name", "code", "budget") VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO "departments" ("name", "code", "budget") VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary") VALUES ('John', 'Doe', 'john.doe@company.com', 1, 85000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary") VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 92000.00);
INSERT INTO "employees" ("first_name", "last_name", "email", "department_id", "salary") VALUES ('Alice', 'Brown', 'alice.brown@company.com', 2, 60000.00);
INSERT INTO "projects" ("title", "description", "status") VALUES ('Internal Tooling', 'Building internal management software', 'ACTIVE');
INSERT INTO "projects" ("title", "description", "status") VALUES ('Marketing Campaign 2024', 'Q4 advertising push', 'PLANNED');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (1, 1, 'Lead Developer');
INSERT INTO "project_assignments" ("employee_id", "project_id", "role") VALUES (2, 1, 'QA Engineer');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "app_reporter";
GRANT SELECT, INSERT, UPDATE ON "employees" TO "db_migrator";
GRANT SELECT, INSERT, UPDATE ON "projects" TO "db_migrator";
GRANT SELECT, INSERT, UPDATE ON "project_assignments" TO "db_migrator";
GRANT SELECT, INSERT ON "employee_audit_logs" TO "db_migrator";
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "priority_level" INTEGER DEFAULT 1;
ALTER TABLE "departments" ADD COLUMN "location" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "is_headquarters" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "hours_allocated" DECIMAL(5, 2);
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "employee_audit_logs" ADD COLUMN "user_agent" TEXT;
ALTER TABLE "employees" ALTER COLUMN "salary" SET DEFAULT 0.00;
ALTER TABLE "projects" ALTER COLUMN "status" SET DEFAULT 'PENDING';
ALTER TABLE "departments" ALTER COLUMN "name" SET DATA TYPE VARCHAR(300);
ALTER TABLE "project_assignments" ADD COLUMN "notes" TEXT;
ALTER TABLE "employees" ADD COLUMN "termination_date" DATE;
ALTER TABLE "projects" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "manager_email" VARCHAR(255);
ALTER TABLE "employee_audit_logs" ADD COLUMN "session_id" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "contract_type" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "budget_cap" DECIMAL(15, 2);
ALTER TABLE "departments" ADD COLUMN "office_capacity" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "is_billable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "severity_level" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "region" VARCHAR(100);
ALTER TABLE "project_assignments" ADD COLUMN "start_time" TIMESTAMP;
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "bank_account" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "is_external" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "operating_hours" VARCHAR(100);
ALTER TABLE "project_assignments" ADD COLUMN "end_time" TIMESTAMP;
ALTER TABLE "employee_audit_logs" ADD COLUMN "error_code" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "dietary_restrictions" TEXT;
ALTER TABLE "projects" ADD COLUMN "tags" TEXT;
ALTER TABLE "departments" ADD COLUMN "facilities" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "milestone_id" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "affected_rows" INTEGER;
ALTER TABLE "employees" ADD COLUMN "skill_set" TEXT;
ALTER TABLE "projects" ADD COLUMN "project_code" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "floor_number" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "approval_status" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "transaction_id" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "profile_image_url" TEXT;
ALTER TABLE "projects" ADD COLUMN "completion_percentage" INTEGER;
ALTER TABLE "departments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "created_by" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "app_version" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "last_login" TIMESTAMP;
ALTER TABLE "projects" ADD COLUMN "last_modified" TIMESTAMP;
ALTER TABLE "departments" ADD COLUMN "last_audit_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "modified_by" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "log_details" TEXT;
ALTER TABLE "employees" ADD COLUMN "access_level" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "archived_at" TIMESTAMP;
ALTER TABLE "departments" ADD COLUMN "parent_dept_id" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "task_priority" VARCHAR(20);
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_critical" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "team_lead_name" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "timezone" VARCHAR(100);
ALTER TABLE "project_assignments" ADD COLUMN "dependency_id" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "checksum" TEXT;
ALTER TABLE "employees" ADD COLUMN "emergency_contact_phone" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "external_ref_id" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "dept_website" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "approval_date" DATE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "environment" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "birth_date" DATE;
ALTER TABLE "projects" ADD COLUMN "visibility" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "internal_mail_code" VARCHAR(20);
ALTER TABLE "project_assignments" ADD COLUMN "assigned_resource_group" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "latency_ms" INTEGER;
ALTER TABLE "employees" ADD COLUMN "emergency_contact_relation" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "confidentiality_level" INTEGER;
ALTER TABLE "departments" ADD COLUMN "cost_center" VARCHAR(50);
ALTER TABLE "project_assignments" ADD COLUMN "access_granted_at" TIMESTAMP;
ALTER TABLE "employee_audit_logs" ADD COLUMN "data_origin" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "is_disabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "auto_archive" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "contact_person" VARCHAR(255);
ALTER TABLE "project_assignments" ADD COLUMN "is_review_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "client_version" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "years_of_experience" INTEGER;
ALTER TABLE "projects" ADD COLUMN "owner_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "building_id" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "work_order_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "execution_context" TEXT;
ALTER TABLE "employees" ADD COLUMN "is_contractor" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "sprint_count" INTEGER;
ALTER TABLE "departments" ADD COLUMN "room_number" VARCHAR(20);
ALTER TABLE "project_assignments" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "validation_status" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "projects" ADD COLUMN "is_template" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "is_public" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "last_report_date" DATE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_deleted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "work_phone" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "customer_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "max_headcount" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "compliance_status" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "internal_comment" TEXT;
ALTER TABLE "employees" ADD COLUMN "clearance_level" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "last_review_by" VARCHAR(100);
ALTER TABLE "project_assignments" ADD COLUMN "review_score" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "source_module" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "billing_method" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "is_legacy" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "feedback" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "event_id" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "work_location_id" INTEGER;
ALTER TABLE "projects" ADD COLUMN "is_published" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "security_clearance_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "is_urgent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "emergency_notification_enabled" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "is_automated" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "is_internal" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "is_recurring" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employee_audit_logs" ADD COLUMN "trace_id" VARCHAR(100)