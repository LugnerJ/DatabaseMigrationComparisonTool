DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO dev_user_01;
GRANT analyst_role TO dev_user_02;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget NUMERIC(20, 2),
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated_by VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO departments (department_name, location_code, budget, manager_id) VALUES ('Engineering', 'NYC-01', 500000.00, 1);
INSERT INTO projects (project_name, description, department_id, status) VALUES ('Cloud Migration', 'Moving infra to cloud', 1, 'in-progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, completion_percentage) VALUES (1, 'Initial Audit', 2, 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contractual_hours INTEGER DEFAULT 40;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN tertiary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN benefits_package_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN home_address_line1 TEXT;
ALTER TABLE employees ADD COLUMN home_address_line2 TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN state_province VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN alumni_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN stackoverflow_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN physical_disabilities_notes TEXT;
ALTER TABLE employees ADD COLUMN work_laptop_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_car_plate VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN entry_date_at_facility TIMESTAMP;
ALTER TABLE employees ADD COLUMN exit_date_at_facility TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN current_status_message TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN sick_leave_days_accrued INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN overtime_hours_accrued INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN pension_plan_enrolled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN life_insurance_coverage NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN stock_options_vested INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_bonus_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN last_bonus_date DATE;
ALTER TABLE employees ADD COLUMN training_budget_remaining NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN equipment_budget_remaining NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN buddy_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_wiki_page VARCHAR(500);
ALTER TABLE employees ADD COLUMN public_profile_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN employee_hobbies TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN next_of_kin_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN next_of_kin_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN religious_holidays_observed TEXT;
ALTER TABLE employees ADD COLUMN work_anniversary_email_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_laptop_os VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN internal_directory_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN daily_standup_participation BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN sprint_velocity_avg NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN bugs_fixed_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN pull_requests_merged_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN code_reviews_completed_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN project_lead_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_training_completed_date DATE;
ALTER TABLE employees ADD COLUMN hr_handbook_signed_date DATE;
ALTER TABLE employees ADD COLUMN nda_signed_date DATE;
ALTER TABLE employees ADD COLUMN ip_assignment_signed_date DATE;
ALTER TABLE employees ADD COLUMN conflict_of_interest_disclosure_date DATE;
ALTER TABLE employees ADD COLUMN last_performance_improvement_plan_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN offboarding_complete_date DATE;
ALTER TABLE employees ADD COLUMN system_access_revoked_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN building_access_revoked_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN hardware_returned_date DATE;
ALTER TABLE employees ADD COLUMN badge_returned_date DATE;
ALTER TABLE employees ADD COLUMN data_export_requested_date DATE;
ALTER TABLE employees ADD COLUMN archive_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN permanent_record_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN data_integrity_checksum VARCHAR(255);