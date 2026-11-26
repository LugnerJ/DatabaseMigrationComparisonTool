DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS dev_user_01;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_description TEXT,
    due_date TIMESTAMP,
    status_code VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    author_id INTEGER,
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    emp_id INTEGER,
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT developer_role TO dev_user_01;

INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (1, 'Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (2, 'Design', 'DES', 200000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (3, 'HR', 'HRM', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (5002, 'UI Refactor', '2023-06-01', '2023-09-01', 2);

INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, status_code) VALUES (9001, 5001, 101, 'Setup VPC', '2023-02-01', 'IN_PROGRESS');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, status_code) VALUES (9002, 5001, 102, 'Configure Database', '2023-03-01', 'OPEN');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, status_code) VALUES (9003, 5002, 103, 'Create Mockups', '2023-07-01', 'OPEN');

INSERT INTO task_comments (comment_id, task_id, author_id, content, created_at) VALUES (1, 9001, 101, 'Starting setup...', '2023-01-05 09:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, content, created_at) VALUES (2, 9002, 102, 'Need access to server.', '2023-01-10 10:00:00');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (1, 5001, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (2, 5001, 102, 'Backend Dev', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (3, 5002, 103, 'UI Designer', '2023-06-01');

ALTER TABLE employees ADD COLUMN hire_date DATE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_level INTEGER;
ALTER TABLE employees ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_license_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN project_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN home_address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN alumni_university VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN hobbies_text TEXT;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank_tier INTEGER;
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_media_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN signature_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN sick_leave_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN personal_day_balance NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN total_bonus_accrued NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member_status BOOLEAN;
ALTER TABLE employees ADD COLUMN military_service_years INTEGER;
ALTER TABLE employees ADD COLUMN visa_status_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_cell_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN keycard_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_location_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN asset_tag_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN fleet_vehicle_assigned VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN organ_donor_status BOOLEAN;
ALTER TABLE employees ADD COLUMN allergy_information TEXT;
ALTER TABLE employees ADD COLUMN preferred_office_temp INTEGER;
ALTER TABLE employees ADD COLUMN favorite_desk_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN hardware_budget_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN travel_policy_tier INTEGER;
ALTER TABLE employees ADD COLUMN last_training_date DATE;
ALTER TABLE employees ADD COLUMN next_training_due_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employees ADD COLUMN commendation_count INTEGER;
ALTER TABLE employees ADD COLUMN community_service_hours NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN assigned_locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN key_fob_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN digital_signature_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN public_key_fingerprint VARCHAR(255);
ALTER TABLE employees ADD COLUMN corporate_credit_limit NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN is_exempt_employee BOOLEAN;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_rep_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN full_time_equivalent_ratio NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN severance_package_tier INTEGER;
ALTER TABLE employees ADD COLUMN legal_hold_status BOOLEAN;
ALTER TABLE employees ADD COLUMN data_classification_access VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_module_completions INTEGER;
ALTER TABLE employees ADD COLUMN compliance_certification_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN ethics_training_date DATE;
ALTER TABLE employees ADD COLUMN conflict_of_interest_disclosure_date DATE;
ALTER TABLE employees ADD COLUMN ip_assignment_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN non_compete_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN non_disclosure_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN data_privacy_policy_acknowledged BOOLEAN;
ALTER TABLE employees ADD COLUMN hr_handbook_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN equipment_return_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN departure_reason_code VARCHAR(20)