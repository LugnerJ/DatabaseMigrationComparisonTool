DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget_code INT,
    manager_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INT,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget DECIMAL(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_title VARCHAR(500),
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_description VARCHAR(255),
    hours_allocated INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_name, budget_code) VALUES ('Engineering', 101);
INSERT INTO departments (department_name, budget_code) VALUES ('Marketing', 102);
INSERT INTO departments (department_name, budget_code) VALUES ('HR', 103);
INSERT INTO departments (department_name, budget_code) VALUES ('Finance', 104);
INSERT INTO departments (department_name, budget_code) VALUES ('Sales', 105);

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('David', 'Davis', 'david@company.com', 3);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Eve', 'Evans', 'eve@company.com', 4);

INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 50000.00, 'In Progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Q4 Marketing', 25000.00, 'Planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Internal Portal', 15000.00, 'Completed');

INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'Database Schema Setup', 1);
INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'API Development', 2);
INSERT INTO tasks (project_id, task_title, priority) VALUES (2, 'Social Media Campaign', 1);
INSERT INTO tasks (project_id, task_title, priority) VALUES (3, 'UI Refactor', 3);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Backend Dev');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'Strategist');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level INT;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN previous_experience_years INT;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN total_bonus_earned DECIMAL(15,2);
ALTER TABLE employees ADD COLUMN stock_options_granted INT;
ALTER TABLE employees ADD COLUMN pension_fund_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN num_dependents INT;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN local_tax_authority VARCHAR(100);
ALTER TABLE employees ADD COLUMN building_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN computer_asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN wiki_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_hours_completed INT;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN password_last_reset TIMESTAMP;
ALTER TABLE employees ADD COLUMN account_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN preference_theme VARCHAR(20);
ALTER TABLE employees ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN display_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN calendar_sync_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN biometric_id_stored BOOLEAN;
ALTER TABLE employees ADD COLUMN desk_location_coordinates VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN keycard_issue_date DATE;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN corporate_credit_card_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN credit_limit DECIMAL(15,2);
ALTER TABLE employees ADD COLUMN travel_preferences TEXT;
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN visa_required BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN policy_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_plan_active BOOLEAN;
ALTER TABLE employees ADD COLUMN dental_plan_active BOOLEAN;
ALTER TABLE employees ADD COLUMN last_vaccination_date DATE;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship_status VARCHAR(50)