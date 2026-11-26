DROP TABLE IF EXISTS "employee_history";
DROP TABLE IF EXISTS "department_assignments";
DROP TABLE IF EXISTS "project_tasks";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP TABLE IF EXISTS "projects";
DROP USER IF EXISTS "app_manager";
DROP USER IF EXISTS "app_analyst";
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" DECIMAL(15, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "hire_date" DATE,
    "salary" DECIMAL(12, 2),
    "department_id" INTEGER,
    "phone_number" VARCHAR(20),
    "address" TEXT,
    "job_title" VARCHAR(100)
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50),
    "priority" INTEGER,
    "owner_id" INTEGER
);
CREATE TABLE "project_tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER NOT NULL,
    "employee_id" INTEGER,
    "task_description" TEXT,
    "due_date" DATE,
    "completed" BOOLEAN DEFAULT FALSE,
    "priority_level" INTEGER
);
CREATE TABLE "department_assignments" (
    "assignment_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER NOT NULL,
    "department_id" INTEGER NOT NULL,
    "role" VARCHAR(100),
    "assigned_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "employee_history" (
    "history_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER,
    "old_job_title" VARCHAR(100),
    "new_job_title" VARCHAR(100),
    "change_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "reason" TEXT
);
CREATE USER "app_manager" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_analyst" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON "departments" TO "app_manager";
GRANT SELECT, INSERT, UPDATE ON "employees" TO "app_manager";
GRANT SELECT, INSERT, UPDATE ON "projects" TO "app_manager";
GRANT SELECT, INSERT, UPDATE ON "project_tasks" TO "app_manager";
GRANT SELECT, INSERT, UPDATE ON "department_assignments" TO "app_manager";
GRANT SELECT, INSERT, UPDATE ON "employee_history" TO "app_manager";
GRANT SELECT ON "departments" TO "app_analyst";
GRANT SELECT ON "employees" TO "app_analyst";
GRANT SELECT ON "projects" TO "app_analyst";
GRANT SELECT ON "project_tasks" TO "app_analyst";
GRANT SELECT ON "department_assignments" TO "app_analyst";
GRANT SELECT ON "employee_history" TO "app_analyst";
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "social_security_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "emergency_contact_name" VARCHAR(200);
ALTER TABLE "employees" ADD COLUMN "emergency_contact_phone" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "contract_type" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "previous_employer" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "education_level" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "languages_spoken" TEXT;
ALTER TABLE "employees" ADD COLUMN "certifications" TEXT;
ALTER TABLE "projects" ADD COLUMN "total_budget" DECIMAL(15, 2);
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "internal_code" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "risk_assessment" TEXT;
ALTER TABLE "projects" ADD COLUMN "milestones" TEXT;
ALTER TABLE "projects" ADD COLUMN "feedback" TEXT;
ALTER TABLE "projects" ADD COLUMN "last_updated_by" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "version_number" INTEGER DEFAULT 1;
ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "tags" TEXT;
ALTER TABLE "departments" ADD COLUMN "head_of_department_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "office_room" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "floor_number" INTEGER;
ALTER TABLE "departments" ADD COLUMN "is_public" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "department_email" VARCHAR(255);
ALTER TABLE "departments" ADD COLUMN "extension_number" VARCHAR(10);
ALTER TABLE "departments" ADD COLUMN "mission_statement" TEXT;
ALTER TABLE "departments" ADD COLUMN "corporate_strategy" TEXT;
ALTER TABLE "departments" ADD COLUMN "is_satellite" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "parent_department_id" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "estimated_hours" DECIMAL(5, 2);
ALTER TABLE "project_tasks" ADD COLUMN "actual_hours" DECIMAL(5, 2);
ALTER TABLE "project_tasks" ADD COLUMN "dependency_task_id" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "attachment_url" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "is_billable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_tasks" ADD COLUMN "invoice_id" VARCHAR(50);
ALTER TABLE "project_tasks" ADD COLUMN "qa_passed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_tasks" ADD COLUMN "assigned_date" DATE;
ALTER TABLE "project_tasks" ADD COLUMN "completion_date" TIMESTAMP;
ALTER TABLE "project_tasks" ADD COLUMN "created_by_user" VARCHAR(100);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('HR', 'Building A', 150000.00);
INSERT INTO "employees" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john.doe@corp.com');
INSERT INTO "employees" ("first_name", "last_name", "email") VALUES ('Jane', 'Smith', 'jane.smith@corp.com');
INSERT INTO "employees" ("first_name", "last_name", "email") VALUES ('Alice', 'Brown', 'alice.brown@corp.com');
INSERT INTO "projects" ("title", "status") VALUES ('Cloud Migration', 'In Progress');
INSERT INTO "projects" ("title", "status") VALUES ('Market Research', 'Planning');
INSERT INTO "projects" ("title", "status") VALUES ('HR Audit', 'Started');