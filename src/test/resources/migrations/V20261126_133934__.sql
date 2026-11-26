DROP TABLE IF EXISTS "employee_audit_logs";
DROP TABLE IF EXISTS "salary_history";
DROP TABLE IF EXISTS "project_assignments";
DROP TABLE IF EXISTS "department_projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "db_read_only_user";

CREATE TABLE "departments" (
    "department_id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" NUMERIC(15, 2) DEFAULT 0.00,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "employees" (
    "employee_id" SERIAL PRIMARY KEY,
    "department_id" INTEGER REFERENCES "departments"("department_id"),
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "is_active" BOOLEAN DEFAULT TRUE,
    "job_title" VARCHAR(100),
    "manager_id" INTEGER REFERENCES "employees"("employee_id"),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "department_projects" (
    "project_id" SERIAL PRIMARY KEY,
    "department_id" INTEGER REFERENCES "departments"("department_id"),
    "project_name" VARCHAR(255) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE "project_assignments" (
    "assignment_id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "department_projects"("project_id"),
    "employee_id" INTEGER REFERENCES "employees"("employee_id"),
    "assigned_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "role_in_project" VARCHAR(100)
);

CREATE TABLE "salary_history" (
    "salary_id" SERIAL PRIMARY KEY,
    "employee_id" INTEGER REFERENCES "employees"("employee_id"),
    "amount" NUMERIC(15, 2) NOT NULL,
    "effective_date" DATE NOT NULL,
    "remarks" TEXT
);

CREATE TABLE "employee_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "record_id" INTEGER,
    "action" VARCHAR(50),
    "changed_by" VARCHAR(100),
    "change_timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "db_read_only_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE "departments" TO "db_admin_user";
GRANT ALL PRIVILEGES ON TABLE "employees" TO "db_admin_user";
GRANT ALL PRIVILEGES ON TABLE "department_projects" TO "db_admin_user";
GRANT ALL PRIVILEGES ON TABLE "project_assignments" TO "db_admin_user";
GRANT ALL PRIVILEGES ON TABLE "salary_history" TO "db_admin_user";
GRANT ALL PRIVILEGES ON TABLE "employee_audit_logs" TO "db_admin_user";

GRANT SELECT ON TABLE "departments" TO "db_read_only_user";
GRANT SELECT ON TABLE "employees" TO "db_read_only_user";
GRANT SELECT ON TABLE "department_projects" TO "db_read_only_user";
GRANT SELECT ON TABLE "project_assignments" TO "db_read_only_user";
GRANT SELECT ON TABLE "salary_history" TO "db_read_only_user";

ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "address" TEXT;
ALTER TABLE "employees" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "employees" ADD COLUMN "emergency_contact_name" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "emergency_contact_phone" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "social_security_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "nationality" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "blood_type" VARCHAR(5);
ALTER TABLE "employees" ADD COLUMN "highest_degree" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "university" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "graduation_year" INTEGER;
ALTER TABLE "employees" ADD COLUMN "previous_employer" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "years_of_experience" INTEGER;
ALTER TABLE "employees" ADD COLUMN "remote_work_eligible" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "office_desk_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "is_union_member" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "preferred_language" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "last_performance_rating" INTEGER;
ALTER TABLE "employees" ADD COLUMN "next_review_date" DATE;
ALTER TABLE "employees" ADD COLUMN "is_on_probation" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "probation_end_date" DATE;
ALTER TABLE "employees" ADD COLUMN "termination_reason" TEXT;
ALTER TABLE "employees" ADD COLUMN "rehire_eligible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employees" ADD COLUMN "exit_interview_conducted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "exit_interview_notes" TEXT;
ALTER TABLE "employees" ADD COLUMN "linkedin_profile" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "github_profile" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "slack_id" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "is_manager" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "reports_to_department" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "work_email" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "personal_email" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "skype_id" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "certification_names" TEXT;
ALTER TABLE "employees" ADD COLUMN "special_skills" TEXT;
ALTER TABLE "employees" ADD COLUMN "tshirt_size" VARCHAR(5);
ALTER TABLE "employees" ADD COLUMN "dietary_restrictions" TEXT;
ALTER TABLE "employees" ADD COLUMN "office_access_level" INTEGER;
ALTER TABLE "employees" ADD COLUMN "company_laptop_serial" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "company_phone_imei" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "parking_spot_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "is_contractor" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "contract_end_date" DATE;
ALTER TABLE "employees" ADD COLUMN "visa_status" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "visa_expiry_date" DATE;
ALTER TABLE "employees" ADD COLUMN "work_permit_number" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "background_check_passed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "security_clearance_level" INTEGER;
ALTER TABLE "employees" ADD COLUMN "has_signed_nda" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "nda_signed_date" DATE;
ALTER TABLE "employees" ADD COLUMN "health_insurance_provider" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "health_insurance_policy_number" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "retirement_plan_contributor" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "tax_id_number" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "bank_name" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "bank_account_number" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "bank_routing_number" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "is_international_traveler" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "passport_number" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "passport_expiry_date" DATE;
ALTER TABLE "employees" ADD COLUMN "preferred_currency" VARCHAR(10);
ALTER TABLE "employees" ADD COLUMN "is_disabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "accommodation_needed" TEXT;
ALTER TABLE "employees" ADD COLUMN "gender" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "pronouns" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "marital_status" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "number_of_dependents" INTEGER;
ALTER TABLE "employees" ADD COLUMN "emergency_contact_relation" VARCHAR(100)