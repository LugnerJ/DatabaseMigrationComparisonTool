DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    description TEXT,
    office_floor INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    headcount_limit INTEGER,
    tax_identifier VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    birth_date DATE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    social_security_number VARCHAR(20),
    bank_account_number VARCHAR(50),
    tax_withholding_rate NUMERIC(5, 4),
    is_remote BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    project_manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority_level VARCHAR(20),
    milestones_count INTEGER,
    completion_percentage NUMERIC(5, 2),
    client_name VARCHAR(255),
    is_internal BOOLEAN DEFAULT TRUE,
    risk_assessment_score INTEGER,
    technical_stack VARCHAR(500),
    git_repository_url VARCHAR(500),
    cloud_provider VARCHAR(50),
    architecture_type VARCHAR(100),
    performance_target_ms INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    hours_per_week NUMERIC(5, 2),
    start_date DATE,
    end_date DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    assignment_notes TEXT,
    reporting_line_manager_id INTEGER,
    approval_status VARCHAR(50),
    security_clearance_level INTEGER,
    access_granted_at TIMESTAMP,
    software_licenses_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    user_performed VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    browser_user_agent TEXT,
    session_id VARCHAR(100),
    error_code VARCHAR(20),
    is_system_generated BOOLEAN DEFAULT TRUE,
    correlation_id UUID
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN building_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN training_certifications TEXT;
ALTER TABLE employees ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN is_flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_last_promotion DATE;
ALTER TABLE employees ADD COLUMN previous_role VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_salary NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN relocation_package_value NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN university_degree VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN mobile_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_eligible_for_rehire BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN forwarded_email_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN vesting_start_date DATE;
ALTER TABLE employees ADD COLUMN vesting_end_date DATE;
ALTER TABLE employees ADD COLUMN current_bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN commission_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN region_assigned VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN working_hours_start TIME;
ALTER TABLE employees ADD COLUMN working_hours_end TIME;
ALTER TABLE employees ADD COLUMN lunch_break_duration_minutes INTEGER;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN max_overtime_hours_per_week NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN preferred_communication_channel VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_insurance_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN life_insurance_coverage_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN disability_insurance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_state_residence VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiration_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiration_date DATE;
ALTER TABLE employees ADD COLUMN country_of_citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_veteran BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN military_service_details TEXT;
ALTER TABLE employees ADD COLUMN hobby_interests TEXT;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN hat_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN allergic_reactions TEXT;
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN volunteer_hours_per_year INTEGER;
ALTER TABLE employees ADD COLUMN preferred_desk_location VARCHAR(50)