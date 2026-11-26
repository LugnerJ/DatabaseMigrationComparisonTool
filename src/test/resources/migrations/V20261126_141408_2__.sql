DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "employee_skills";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "app_worker";
DROP USER IF EXISTS "data_analyst";
CREATE TABLE "departments" (
    "department_id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" NUMERIC(15, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employees" (
    "employee_id" INTEGER PRIMARY KEY,
    "department_id" INTEGER REFERENCES "departments" ("department_id"),
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "salary" NUMERIC(12, 2),
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "projects" (
    "project_id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50)
);
CREATE TABLE "employee_skills" (
    "skill_id" INTEGER PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees" ("employee_id"),
    "skill_name" VARCHAR(100),
    "proficiency_level" INTEGER
);
CREATE TABLE "project_assignments" (
    "assignment_id" INTEGER PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects" ("project_id"),
    "employee_id" INTEGER REFERENCES "employees" ("employee_id"),
    "role" VARCHAR(100),
    "hours_allocated" INTEGER
);
CREATE TABLE "employee_audit_logs" (
    "log_id" INTEGER PRIMARY KEY,
    "employee_id" INTEGER,
    "action_type" VARCHAR(50),
    "change_timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "details" TEXT
);
CREATE USER "app_worker" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "data_analyst" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON "departments" TO "app_worker";
GRANT SELECT, INSERT, UPDATE ON "employees" TO "app_worker";
GRANT SELECT, INSERT, UPDATE ON "projects" TO "app_worker";
GRANT SELECT, INSERT, UPDATE ON "employee_skills" TO "app_worker";
GRANT SELECT, INSERT, UPDATE ON "project_assignments" TO "app_worker";
GRANT SELECT, INSERT, UPDATE ON "employee_audit_logs" TO "app_worker";
GRANT SELECT ON "departments" TO "data_analyst";
GRANT SELECT ON "employees" TO "data_analyst";
GRANT SELECT ON "projects" TO "data_analyst";
GRANT SELECT ON "employee_skills" TO "data_analyst";
GRANT SELECT ON "project_assignments" TO "data_analyst";
GRANT SELECT ON "employee_audit_logs" TO "data_analyst";
INSERT INTO "departments" ("department_id", "name", "location", "budget") VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO "departments" ("department_id", "name", "location", "budget") VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO "employees" ("employee_id", "department_id", "first_name", "last_name", "email", "salary") VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO "employees" ("employee_id", "department_id", "first_name", "last_name", "email", "salary") VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00);
INSERT INTO "employees" ("employee_id", "department_id", "first_name", "last_name", "email", "salary") VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', 70000.00);
INSERT INTO "projects" ("project_id", "name", "status") VALUES (1, 'Alpha', 'Ongoing');
INSERT INTO "projects" ("project_id", "name", "status") VALUES (2, 'Beta', 'Planning');
INSERT INTO "employee_skills" ("skill_id", "employee_id", "skill_name", "proficiency_level") VALUES (1, 101, 'Python', 5);
INSERT INTO "employee_skills" ("skill_id", "employee_id", "skill_name", "proficiency_level") VALUES (2, 101, 'SQL', 4);
INSERT INTO "employee_skills" ("skill_id", "employee_id", "skill_name", "proficiency_level") VALUES (3, 102, 'Java', 5);
INSERT INTO "project_assignments" ("assignment_id", "project_id", "employee_id", "role", "hours_allocated") VALUES (1, 1, 101, 'Lead', 40);
INSERT INTO "project_assignments" ("assignment_id", "project_id", "employee_id", "role", "hours_allocated") VALUES (2, 1, 102, 'Developer', 30);
INSERT INTO "project_assignments" ("assignment_id", "project_id", "employee_id", "role", "hours_allocated") VALUES (3, 2, 103, 'Manager', 20);
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "address" TEXT;
ALTER TABLE "employees" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "description" TEXT;
ALTER TABLE "projects" ADD COLUMN "priority" INTEGER;
ALTER TABLE "projects" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "head_of_department" INTEGER;
ALTER TABLE "departments" ADD COLUMN "operating_hours" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "performed_by" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "employee_audit_logs" ADD COLUMN "affected_table" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "query_text" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "execution_time" DOUBLE PRECISION;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_success" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "error_message" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "app_version" VARCHAR(20);
ALTER TABLE "employee_audit_logs" ADD COLUMN "environment" VARCHAR(20);
ALTER TABLE "employee_audit_logs" ADD COLUMN "session_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "trace_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "span_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "client_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "user_agent" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "device_type" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "os_version" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "browser_name" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "browser_version" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_method" VARCHAR(10);
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_url" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "http_status" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_headers" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "request_body" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "response_body" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "latency_ms" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "retry_count" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_cached" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "cache_key" VARCHAR(255);
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_authenticated" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "auth_provider" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "auth_user_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "auth_token_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "auth_scope" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "auth_roles" TEXT;
ALTER TABLE "employee_audit_logs" ADD COLUMN "tenant_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "region" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "data_center" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "server_id" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "cluster_id" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "node_id" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "container_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "image_version" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "deployment_id" VARCHAR(100);
ALTER TABLE "employee_audit_logs" ADD COLUMN "build_number" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "release_tag" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "git_commit" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "branch_name" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "ci_pipeline_id" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "ci_job_id" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "test_suite_id" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "test_case_id" VARCHAR(50);
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_test_run" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_mocked" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_dry_run" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_scheduled" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "scheduled_time" TIMESTAMP;
ALTER TABLE "employee_audit_logs" ADD COLUMN "is_priority_task" BOOLEAN;
ALTER TABLE "employee_audit_logs" ADD COLUMN "task_priority_level" INTEGER;
ALTER TABLE "employee_audit_logs" ADD COLUMN "task_queue_name" VARCHAR(100)