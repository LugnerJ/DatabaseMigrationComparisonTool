DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_meta;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE company_meta (
    meta_id INT PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    founded_year INT,
    hq_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    registration_date DATE,
    internal_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    floor_number INT,
    cost_center_code VARCHAR(20)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    hiring_date DATE,
    is_manager BOOLEAN,
    employment_status VARCHAR(50),
    years_experience INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INT,
    budget_allocated INT,
    status_label VARCHAR(50)
);

CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    description TEXT,
    confidentiality_level INT,
    client_contact VARCHAR(200),
    is_urgent BOOLEAN
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN,
    assigned_to_emp_id INT REFERENCES employees(emp_id),
    complexity_score INT,
    feedback_notes TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp_val TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INT,
    details_summary TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON company_meta TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_details TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON employees TO manager_user;
GRANT SELECT ON departments TO manager_user;

ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN primary_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN current_project_count INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN corporate_credit_limit INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN building_access_badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_hours_completed INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);

ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN project_folder_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_board_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_billing_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN resource_intensity_index INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN compliance_standard_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_capacity_reserved INT;
ALTER TABLE projects ADD COLUMN backup_frequency_days INT;
ALTER TABLE projects ADD COLUMN maintenance_window_hour INT;
ALTER TABLE projects ADD COLUMN data_retention_period_months INT;
ALTER TABLE projects ADD COLUMN is_open_source BOOLEAN;
ALTER TABLE projects ADD COLUMN license_type VARCHAR(100);