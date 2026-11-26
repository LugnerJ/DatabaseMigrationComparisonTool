DROP TABLE IF EXISTS "project_members";
DROP TABLE IF EXISTS "project_tasks";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "departments";
DROP TABLE IF EXISTS "employees";
DROP USER IF EXISTS "app_manager";
DROP USER IF EXISTS "app_reporter";
CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "is_active" BOOLEAN DEFAULT TRUE,
    "salary_level" INTEGER DEFAULT 1,
    "internal_code" VARCHAR(50)
);
CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "dept_name" VARCHAR(100) NOT NULL,
    "location" VARCHAR(100),
    "manager_id" INTEGER,
    "budget_code" VARCHAR(50)
);
CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "project_name" VARCHAR(200) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(20) DEFAULT 'planned',
    "priority" INTEGER DEFAULT 0,
    "budget" DECIMAL(15, 2),
    "department_id" INTEGER REFERENCES "departments"("id")
);
CREATE TABLE "project_tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "task_name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "estimated_hours" DECIMAL(10, 2),
    "actual_hours" DECIMAL(10, 2),
    "deadline" TIMESTAMP,
    "completed" BOOLEAN DEFAULT FALSE
);
CREATE TABLE "project_members" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "role" VARCHAR(50),
    "joined_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_lead" BOOLEAN DEFAULT FALSE
);
CREATE USER "app_manager" WITH PASSWORD 'iAmAHighlySecure!Password!';
CREATE USER "app_reporter" WITH PASSWORD 'iAmAHighlySecure!Password!';
GRANT SELECT, INSERT, UPDATE, DELETE ON "employees" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "departments" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "projects" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "project_tasks" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON "project_members" TO "app_manager";
GRANT SELECT ON "employees" TO "app_reporter";
GRANT SELECT ON "departments" TO "app_reporter";
GRANT SELECT ON "projects" TO "app_reporter";
GRANT SELECT ON "project_tasks" TO "app_reporter";
GRANT SELECT ON "project_members" TO "app_reporter";
INSERT INTO "employees" ("first_name", "last_name", "email", "internal_code") VALUES ('Alice', 'Smith', 'alice@company.com', 'EMP001');
INSERT INTO "employees" ("first_name", "last_name", "email", "internal_code") VALUES ('Bob', 'Jones', 'bob@company.com', 'EMP002');
INSERT INTO "departments" ("dept_name", "location", "manager_id", "budget_code") VALUES ('Engineering', 'Building A', 1, 'ENG-99');
INSERT INTO "projects" ("project_name", "budget", "department_id") VALUES ('Database Migration', 50000.00, 1);
INSERT INTO "project_tasks" ("project_id", "task_name", "estimated_hours") VALUES (1, 'Schema Design', 40.00);
INSERT INTO "project_tasks" ("project_id", "task_name", "estimated_hours") VALUES (1, 'Data Import', 20.00);
INSERT INTO "project_tasks" ("project_id", "task_name", "estimated_hours") VALUES (1, 'Testing Phase', 60.00);
INSERT INTO "project_members" ("project_id", "employee_id", "role", "is_lead") VALUES (1, 1, 'Architect', TRUE);
INSERT INTO "project_members" ("project_id", "employee_id", "role", "is_lead") VALUES (1, 2, 'Developer', FALSE);
ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "home_phone" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "work_phone" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "office_room" VARCHAR(10);
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "termination_date" DATE;
ALTER TABLE "employees" ADD COLUMN "probation_end" DATE;
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(200);
ALTER TABLE "projects" ADD COLUMN "contract_ref" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "security_level" INTEGER DEFAULT 1;
ALTER TABLE "project_tasks" ADD COLUMN "assigned_to" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "priority_code" VARCHAR(10);
ALTER TABLE "project_tasks" ADD COLUMN "severity" INTEGER DEFAULT 1;
ALTER TABLE "departments" ADD COLUMN "cost_center" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "region" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "parent_dept_id" INTEGER;
ALTER TABLE "employees" ADD COLUMN "pension_number" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "bank_account" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "social_security" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "completion_percentage" INTEGER DEFAULT 0;
ALTER TABLE "projects" ADD COLUMN "milestone_date" DATE;
ALTER TABLE "project_tasks" ADD COLUMN "tag_list" TEXT;
ALTER TABLE "project_tasks" ADD COLUMN "linked_ticket" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "language_pref" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "time_zone" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "skype_id" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "tech_stack" TEXT;
ALTER TABLE "projects" ADD COLUMN "project_manager_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "headcount_limit" INTEGER;
ALTER TABLE "departments" ADD COLUMN "audit_compliance" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_tasks" ADD COLUMN "dependency_id" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "notes" TEXT;
ALTER TABLE "project_members" ADD COLUMN "allocation_percent" INTEGER DEFAULT 100;
ALTER TABLE "project_members" ADD COLUMN "is_subcontractor" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "contract_expiry" DATE;
ALTER TABLE "employees" ADD COLUMN "skill_set" TEXT;
ALTER TABLE "employees" ADD COLUMN "education_degree" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "years_experience" INTEGER;
ALTER TABLE "projects" ADD COLUMN "wiki_url" VARCHAR(500);
ALTER TABLE "projects" ADD COLUMN "repo_url" VARCHAR(500);
ALTER TABLE "projects" ADD COLUMN "jira_board" VARCHAR(500);
ALTER TABLE "departments" ADD COLUMN "site_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "office_id" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "review_requested" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_tasks" ADD COLUMN "approved_by" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "approval_date" TIMESTAMP;
ALTER TABLE "project_members" ADD COLUMN "access_level" INTEGER DEFAULT 1;
ALTER TABLE "project_members" ADD COLUMN "remote_worker" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_members" ADD COLUMN "access_card_id" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "is_manager" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "is_contractor" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "project_type" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "is_internal" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "billing_type" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "cost_center_code" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "gl_account" VARCHAR(50);
ALTER TABLE "project_tasks" ADD COLUMN "parent_task_id" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "is_milestone" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_tasks" ADD COLUMN "color_code" VARCHAR(10);
ALTER TABLE "project_members" ADD COLUMN "start_date" DATE;
ALTER TABLE "project_members" ADD COLUMN "end_date" DATE;
ALTER TABLE "project_members" ADD COLUMN "status_report" BOOLEAN DEFAULT FALSE;