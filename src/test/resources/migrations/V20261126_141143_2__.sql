DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    complexity_score INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    performed_by VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW(), TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, NOW(), TRUE);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 75000.00, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 2, '2021-03-22', 65000.00, 'Manager');

GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON project_details TO report_viewer;
GRANT SELECT ON employee_tasks TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_details TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO migration_admin;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_project_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN hobby_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN state VARCHAR(50);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN blog_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours INTEGER;
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_office_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN assigned_workstation_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN has_security_token BOOLEAN;
ALTER TABLE employees ADD COLUMN last_review_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN vpn_access_required BOOLEAN;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN rehire_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_call_list TEXT;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_office_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_completed_count INTEGER;
ALTER TABLE employees ADD COLUMN mentoring_others BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_communication_tool VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_car_provided BOOLEAN;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN safety_training_date DATE;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_withholding_rate NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN direct_deposit_routing_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN personal_days_accrued NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN last_raise_date DATE;
ALTER TABLE employees ADD COLUMN total_service_years NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN is_high_potential BOOLEAN;
ALTER TABLE employees ADD COLUMN talent_pool_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_entry_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN assigned_mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN reference_check_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN orientation_completed_date DATE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_expiry_date DATE;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN medical_conditions_disclosed BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_seat_layout VARCHAR(20);
ALTER TABLE employees ADD COLUMN daily_standup_attended BOOLEAN;
ALTER TABLE employees ADD COLUMN code_review_access BOOLEAN;
ALTER TABLE employees ADD COLUMN has_managerial_approval BOOLEAN;
ALTER TABLE employees ADD COLUMN quarterly_goals_set BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN signature_file_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN remote_internet_speed_mbps INTEGER;
ALTER TABLE employees ADD COLUMN ergonomic_chair_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN standing_desk_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN office_key_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN mailbox_number VARCHAR(10)