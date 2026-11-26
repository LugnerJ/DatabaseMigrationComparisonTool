DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(10)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 75000.00);
INSERT INTO projects (project_name, department_id, status) VALUES ('System Overhaul', 1, 'active');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees, projects, project_members, project_tasks TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO project_manager;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO project_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE employees ADD COLUMN vaccination_status BOOLEAN;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(4);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN weekly_hours_target INTEGER;
ALTER TABLE employees ADD COLUMN primary_skillset TEXT;
ALTER TABLE employees ADD COLUMN secondary_skillset TEXT;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN dietary_restriction TEXT;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN desk_location_building VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_location_floor INTEGER;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN manager_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN digital_signature_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN two_fa_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN hardware_token_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN file_share_quota_gb INTEGER;
ALTER TABLE employees ADD COLUMN internal_wiki_access BOOLEAN;
ALTER TABLE employees ADD COLUMN cafeteria_account_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE employees ADD COLUMN shuttle_bus_route VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_from_home_days_per_week INTEGER;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(10);
ALTER TABLE employees ADD COLUMN retirement_plan_enrolled BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employees ADD COLUMN tenure_award_date DATE;
ALTER TABLE employees ADD COLUMN last_performance_score INTEGER;
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE employees ADD COLUMN linked_in_profile_url TEXT;
ALTER TABLE employees ADD COLUMN github_profile_url TEXT;
ALTER TABLE employees ADD COLUMN stack_overflow_url TEXT;
ALTER TABLE employees ADD COLUMN personal_web_site_url TEXT;
ALTER TABLE employees ADD COLUMN primary_mentor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_mentor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN employee_rank VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_messaging_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN hardware_refresh_year INTEGER;
ALTER TABLE employees ADD COLUMN keyboard_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN mouse_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN docking_station_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_policy_tier INTEGER;
ALTER TABLE employees ADD COLUMN expense_approval_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN quarterly_bonus_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN stock_option_grant_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN sabbatical_balance_days INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_balance_days INTEGER;
ALTER TABLE employees ADD COLUMN vacation_balance_days INTEGER;
ALTER TABLE employees ADD COLUMN bereavement_leave_days_taken INTEGER;
ALTER TABLE employees ADD COLUMN parental_leave_taken_days INTEGER;
ALTER TABLE employees ADD COLUMN training_budget_annual NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN remote_stipend_monthly NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN mobile_phone_plan_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN internet_stipend_amount NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN office_chair_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN sit_stand_desk BOOLEAN;
ALTER TABLE employees ADD COLUMN ergonomic_assessment_date DATE;
ALTER TABLE employees ADD COLUMN diversity_committee_member BOOLEAN;
ALTER TABLE employees ADD COLUMN volunteer_hours_annual INTEGER;
ALTER TABLE employees ADD COLUMN referral_bonus_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_response_trained BOOLEAN;
ALTER TABLE employees ADD COLUMN first_aid_certified BOOLEAN;
ALTER TABLE employees ADD COLUMN cpr_certified BOOLEAN;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN drug_test_date DATE;
ALTER TABLE employees ADD COLUMN security_badge_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN elevator_access_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN cafeteria_dietary_notes TEXT;
ALTER TABLE employees ADD COLUMN custom_badge_text VARCHAR(50);