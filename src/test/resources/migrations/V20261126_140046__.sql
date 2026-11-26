DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_history;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE employee_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    previous_title VARCHAR(100),
    start_date DATE,
    end_date DATE,
    reason_for_change TEXT
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    manager_comments TEXT,
    self_assessment TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    role_in_project VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE,
    status VARCHAR(50)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;

INSERT INTO departments (name, budget, office_location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, office_location) VALUES ('Sales', 250000.00, 'London');
INSERT INTO departments (name, budget, office_location) VALUES ('Marketing', 150000.00, 'Berlin');
INSERT INTO departments (name, budget, office_location) VALUES ('HR', 100000.00, 'Tokyo');
INSERT INTO departments (name, budget, office_location) VALUES ('Finance', 300000.00, 'Paris');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 90000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@example.com', 1, '2021-03-10', 85000, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, '2019-06-20', 70000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('David', 'Davis', 'david@example.com', 2, '2022-09-05', 72000, 'Account Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Eve', 'Wilson', 'eve@example.com', 3, '2023-01-12', 65000, 'Copywriter');

INSERT INTO project_assignments (employee_id, project_name, role_in_project, hours_allocated, start_date, status) VALUES (1, 'Alpha', 'Architect', 400, '2023-10-01', 'Active');
INSERT INTO project_assignments (employee_id, project_name, role_in_project, hours_allocated, start_date, status) VALUES (2, 'Alpha', 'Developer', 350, '2023-10-01', 'Active');
INSERT INTO project_assignments (employee_id, project_name, role_in_project, hours_allocated, start_date, status) VALUES (3, 'Beta', 'Sales Lead', 200, '2023-11-01', 'Active');
INSERT INTO project_assignments (employee_id, project_name, role_in_project, hours_allocated, start_date, status) VALUES (4, 'Beta', 'Sales Support', 150, '2023-11-01', 'Planning');
INSERT INTO project_assignments (employee_id, project_name, role_in_project, hours_allocated, start_date, status) VALUES (5, 'Gamma', 'Content Lead', 100, '2023-12-01', 'Active');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN full_time_equivalent NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN reference_check_status BOOLEAN;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE employees ADD COLUMN training_completed_count INTEGER;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN management_level_code INTEGER;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN desktop_asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_card_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN lifetime_hours_worked INTEGER;
ALTER TABLE employees ADD COLUMN total_bonus_earned NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN performance_score_avg NUMERIC(4,2);
ALTER TABLE employees ADD COLUMN total_vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN total_sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_bank_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN routing_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(100);
ALTER TABLE employees ADD COLUMN religious_affiliation VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_floor_number INTEGER;
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN;
ALTER TABLE employees ADD COLUMN reports_to_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN corporate_credit_card_limit NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN corporate_credit_card_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN work_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN confluence_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN gitlab_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN aws_iam_arn VARCHAR(255);
ALTER TABLE employees ADD COLUMN azure_object_id VARCHAR(255);
ALTER TABLE employees ADD COLUMN google_workspace_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN salesforce_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN hubspot_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN trello_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN asana_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN monday_dot_com_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN clickup_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN notion_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN miro_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN figma_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN adobe_creative_cloud_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN microsoft_365_account VARCHAR(255);
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN biometric_id_verified BOOLEAN;
ALTER TABLE employees ADD COLUMN physical_security_badge_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_wifi_password_access BOOLEAN;
ALTER TABLE employees ADD COLUMN vpn_profile_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN ssh_public_key TEXT;
ALTER TABLE employees ADD COLUMN encryption_certificate_thumbprint VARCHAR(255);
ALTER TABLE employees ADD COLUMN hardware_token_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_token_id VARCHAR(100)