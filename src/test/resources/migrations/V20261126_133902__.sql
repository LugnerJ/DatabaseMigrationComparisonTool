DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_migrator_user";
DROP USER IF EXISTS "app_reporting_user";

CREATE USER "db_migrator_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "code" VARCHAR(50) UNIQUE NOT NULL,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "budget_limit" NUMERIC(15, 2) DEFAULT 0.00,
    "headquarters_city" VARCHAR(100),
    "contact_email" VARCHAR(255),
    "internal_phone_ext" INTEGER
);

CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "hire_date" DATE NOT NULL,
    "salary_base" NUMERIC(12, 2),
    "job_title" VARCHAR(100),
    "is_full_time" BOOLEAN DEFAULT TRUE,
    "emergency_contact" VARCHAR(255),
    "office_location" VARCHAR(100),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50),
    "priority" INTEGER DEFAULT 1,
    "manager_id" INTEGER REFERENCES "employees"("id"),
    "department_id" INTEGER REFERENCES "departments"("id"),
    "budget" NUMERIC(15, 2),
    "notes" TEXT
);

CREATE TABLE "project_assignments" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "assignment_date" DATE DEFAULT CURRENT_DATE,
    "hours_allocated" INTEGER,
    "role_in_project" VARCHAR(100),
    "is_lead" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "employee_audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("id"),
    "change_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "action_type" VARCHAR(50),
    "old_value" TEXT,
    "new_value" TEXT,
    "performed_by" VARCHAR(100),
    "ip_address" VARCHAR(45)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO "app_reporting_user";
GRANT INSERT, UPDATE, DELETE ON "employee_audit_logs" TO "app_reporting_user";

ALTER TABLE "departments" ADD COLUMN "priority_index" INTEGER DEFAULT 0;
ALTER TABLE "departments" ADD COLUMN "cost_center" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "regional_lead" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "office_building" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "floor_number" INTEGER;
ALTER TABLE "departments" ADD COLUMN "is_remote_friendly" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "yearly_review_month" INTEGER;
ALTER TABLE "departments" ADD COLUMN "slack_channel" VARCHAR(100);
ALTER TABLE "departments" ADD COLUMN "parent_department_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "site_code" VARCHAR(10);
ALTER TABLE "departments" ADD COLUMN "has_kiosk" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "meeting_room_count" INTEGER;
ALTER TABLE "departments" ADD COLUMN "manager_count" INTEGER;
ALTER TABLE "departments" ADD COLUMN "last_audit_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "departments" ADD COLUMN "access_level" INTEGER;
ALTER TABLE "departments" ADD COLUMN "storage_capacity" BIGINT;
ALTER TABLE "departments" ADD COLUMN "maintenance_schedule" TEXT;
ALTER TABLE "departments" ADD COLUMN "emergency_exit_point" VARCHAR(50);
ALTER TABLE "departments" ADD COLUMN "parking_slots" INTEGER;
ALTER TABLE "departments" ADD COLUMN "vpn_required" BOOLEAN DEFAULT TRUE;

ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "ssn_hash" TEXT;
ALTER TABLE "employees" ADD COLUMN "termination_date" DATE;
ALTER TABLE "employees" ADD COLUMN "has_security_clearance" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "clearance_level" INTEGER;
ALTER TABLE "employees" ADD COLUMN "linkedin_profile" VARCHAR(500);
ALTER TABLE "employees" ADD COLUMN "github_profile" VARCHAR(500);
ALTER TABLE "employees" ADD COLUMN "work_laptop_id" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "mobile_device_id" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "employees" ADD COLUMN "training_completion_status" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "last_login_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "employees" ADD COLUMN "performance_rating" INTEGER;
ALTER TABLE "employees" ADD COLUMN "bonus_eligible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employees" ADD COLUMN "vacation_days_accrued" INTEGER;
ALTER TABLE "employees" ADD COLUMN "sick_days_accrued" INTEGER;
ALTER TABLE "employees" ADD COLUMN "previous_company" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "highest_degree" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "emergency_contact_phone" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "is_union_member" BOOLEAN DEFAULT FALSE;

ALTER TABLE "projects" ADD COLUMN "external_partner_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "is_billable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "billing_rate" NUMERIC(10, 2);
ALTER TABLE "projects" ADD COLUMN "contract_number" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "risk_assessment_score" INTEGER;
ALTER TABLE "projects" ADD COLUMN "complexity_level" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "is_agile" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "sprint_duration_days" INTEGER;
ALTER TABLE "projects" ADD COLUMN "repo_url" VARCHAR(500);
ALTER TABLE "projects" ADD COLUMN "documentation_url" VARCHAR(500);
ALTER TABLE "projects" ADD COLUMN "customer_contact" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "project_manager_email" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "estimated_hours" INTEGER;
ALTER TABLE "projects" ADD COLUMN "actual_hours" INTEGER;
ALTER TABLE "projects" ADD COLUMN "milestone_count" INTEGER;
ALTER TABLE "projects" ADD COLUMN "uses_cloud_infrastructure" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "cloud_provider" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "security_compliance_standard" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "downtime_allowed_hours" INTEGER;
ALTER TABLE "projects" ADD COLUMN "internal_project_code" VARCHAR(50);

ALTER TABLE "project_assignments" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "allocation_percentage" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "start_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "end_date" DATE;
ALTER TABLE "project_assignments" ADD COLUMN "weekly_commit_goal" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "is_part_time" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "comments" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "supervisor_id" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "access_granted_by" VARCHAR(100);
ALTER TABLE "project_assignments" ADD COLUMN "hardware_assets_assigned" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "access_logs_enabled" BOOLEAN DEFAULT TRUE;
ALTER TABLE "project_assignments" ADD COLUMN "priority_override" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "review_frequency" VARCHAR(20);
ALTER TABLE "project_assignments" ADD COLUMN "skills_utilized" TEXT;
ALTER TABLE "project_assignments" ADD COLUMN "training_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "workspace_id" VARCHAR(50);
ALTER TABLE "project_assignments" ADD COLUMN "access_card_number" VARCHAR(50);
ALTER TABLE "project_assignments" ADD COLUMN "vpn_access_granted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_assignments" ADD COLUMN "external_vendor_id" INTEGER;
ALTER TABLE "project_assignments" ADD COLUMN "license_required" BOOLEAN DEFAULT FALSE;