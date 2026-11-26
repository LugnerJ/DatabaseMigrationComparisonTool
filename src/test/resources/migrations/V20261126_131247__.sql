DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    dept_code VARCHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    birth_date DATE,
    is_contractor BOOLEAN DEFAULT FALSE,
    termination_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_level INTEGER,
    budget_limit NUMERIC(15, 2),
    client_name VARCHAR(255),
    notes TEXT,
    created_by VARCHAR(100)
);

CREATE TABLE employee_salaries (
    salary_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary NUMERIC(15, 2),
    bonus_amount NUMERIC(15, 2),
    currency_code VARCHAR(3),
    effective_date DATE,
    annual_review_score INTEGER
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    reviewer_id INTEGER REFERENCES employees(emp_id),
    rating_value INTEGER,
    comments TEXT,
    improvement_plan_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    hours_allocated NUMERIC(10, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_salaries TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN linked_in_profile TEXT;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN home_office_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_preference TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN favorite_snack VARCHAR(100);
ALTER TABLE employees ADD COLUMN hobby_notes TEXT;
ALTER TABLE employees ADD COLUMN car_plate_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN library_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN military_service_record TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours_total INTEGER;
ALTER TABLE employees ADD COLUMN mentorship_count INTEGER;
ALTER TABLE employees ADD COLUMN patent_count INTEGER;
ALTER TABLE employees ADD COLUMN publications_count INTEGER;
ALTER TABLE employees ADD COLUMN training_completed_count INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank_index INTEGER;
ALTER TABLE employees ADD COLUMN wellness_score INTEGER;
ALTER TABLE employees ADD COLUMN stress_level_indicator INTEGER;
ALTER TABLE employees ADD COLUMN team_player_rating INTEGER;
ALTER TABLE employees ADD COLUMN innovation_score INTEGER;
ALTER TABLE employees ADD COLUMN communication_score INTEGER;
ALTER TABLE employees ADD COLUMN reliability_score INTEGER;
ALTER TABLE employees ADD COLUMN technical_debt_assigned INTEGER;
ALTER TABLE employees ADD COLUMN ticket_resolution_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN code_review_frequency INTEGER;
ALTER TABLE employees ADD COLUMN meeting_punctuality_rate NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN email_response_time_minutes INTEGER;
ALTER TABLE employees ADD COLUMN coffee_consumption_cups INTEGER;
ALTER TABLE employees ADD COLUMN ergonomic_chair_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location_coordinate VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN vpn_token_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN network_access_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN data_privacy_consent BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_plan_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(255);
ALTER TABLE employees ADD COLUMN retirement_contribution_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN vesting_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN stock_option_grant_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN relocation_package_accepted BOOLEAN;
ALTER TABLE employees ADD COLUMN last_vacation_start_date DATE;
ALTER TABLE employees ADD COLUMN next_vacation_start_date DATE;
ALTER TABLE employees ADD COLUMN overtime_hours_accrued NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN holiday_bonus_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN training_budget_limit NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN personal_device_allowance NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_make VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_year INTEGER;
ALTER TABLE employees ADD COLUMN pet_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN pet_species VARCHAR(100);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN dream_vacation_destination VARCHAR(255);
ALTER TABLE employees ADD COLUMN motivational_quote TEXT;
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN wing_identifier VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN mailbox_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN directory_visibility BOOLEAN;
ALTER TABLE employees ADD COLUMN employee_handbook_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN code_of_conduct_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN ethics_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN diversity_training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN supervisor_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE employees ADD COLUMN labor_union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_withholding_allowances INTEGER;
ALTER TABLE employees ADD COLUMN payroll_account_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_emergency_contact BOOLEAN;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact_phone VARCHAR(20)