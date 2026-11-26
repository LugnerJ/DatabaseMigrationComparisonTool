DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    assigned_to INT,
    due_date DATE,
    completed BOOLEAN
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;

GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE ON project_tasks TO employee_user;
GRANT SELECT ON project_members TO employee_user;
GRANT SELECT ON employees TO employee_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'London', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, TRUE, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 95000.00, TRUE, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (104, 'David', 'Davis', 'david@company.com', '2022-11-05', 60000.00, TRUE, 'HR');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (2, 'Social Media Campaign', '2023-06-01', '2023-09-01', 2, 'Planning');

INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (1, 1, 101, 'Lead Engineer', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (2, 1, 103, 'Senior Dev', '2023-01-10');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (3, 2, 102, 'Campaign Lead', '2023-06-05');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1, 1, 'Setup AWS environment', 101, '2023-02-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (2, 1, 'Migrate Databases', 103, '2023-05-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (3, 2, 'Define brand guidelines', 102, '2023-07-01', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN has_insurance BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN years_experience INT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN remote_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_number INT;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level INT;
ALTER TABLE employees ADD COLUMN security_clearance_date DATE;
ALTER TABLE employees ADD COLUMN project_manager_id INT;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN review_score NUMERIC(3, 1);
ALTER TABLE employees ADD COLUMN performance_bonus NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN base_hours_per_week INT;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_last4 INT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN maiden_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry DATE;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INT;
ALTER TABLE employees ADD COLUMN emergency_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone_extension INT;
ALTER TABLE employees ADD COLUMN direct_report_count INT;
ALTER TABLE employees ADD COLUMN is_union_rep BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN sabbatical_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN company_car_provided BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN keycard_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN room_access_list TEXT;
ALTER TABLE employees ADD COLUMN travel_budget_annual NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN conference_allowance_annual NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN signature_on_file BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN background_check_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN drug_test_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN reference_check_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN onboarding_completed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN orientation_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_date DATE;
ALTER TABLE employees ADD COLUMN reason_for_leaving VARCHAR(255);
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN internal_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN legacy_system_id INT;
ALTER TABLE employees ADD COLUMN access_card_expiry DATE;
ALTER TABLE employees ADD COLUMN workstation_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN furniture_requests TEXT;
ALTER TABLE employees ADD COLUMN software_access_profile VARCHAR(50);
ALTER TABLE employees ADD COLUMN VPN_access BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN MFA_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_password_change DATE;
ALTER TABLE employees ADD COLUMN laptop_model VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INT;
ALTER TABLE employees ADD COLUMN desk_height_adjustable BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN ergonomic_chair_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_permit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_plan_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN vision_plan_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN life_insurance_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN health_spending_account_balance NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN flexible_spending_account_balance NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN mobile_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linked_in_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN git_hub_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN teams_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INT;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN locked_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN token_expiry_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN avatar_url VARCHAR(255)