DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    legal_name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(50) UNIQUE,
    registration_date DATE,
    industry_sector VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    annual_revenue NUMERIC(15, 2)
);

CREATE TABLE client_profiles (
    profile_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(20),
    service_level_agreement TEXT,
    preferred_language VARCHAR(10),
    notes TEXT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    cost_center_code VARCHAR(20),
    head_of_department VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary_grade INT,
    is_remote BOOLEAN
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    owner_id INT REFERENCES employees(emp_id),
    start_date DATE,
    target_end_date DATE,
    budget_limit NUMERIC(15, 2),
    status_code VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INT,
    assigned_to INT REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    assignment_role VARCHAR(50),
    allocated_hours INT
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    action_performed TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;

GRANT SELECT ON companies TO data_analyst;
GRANT SELECT ON client_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

ALTER TABLE companies ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE companies ADD COLUMN region_code VARCHAR(10);
ALTER TABLE companies ADD COLUMN risk_rating INT;
ALTER TABLE companies ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE companies ADD COLUMN metadata_info TEXT;

ALTER TABLE client_profiles ADD COLUMN internal_rating INT;
ALTER TABLE client_profiles ADD COLUMN account_manager_id INT;
ALTER TABLE client_profiles ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE client_profiles ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE client_profiles ADD COLUMN custom_config_settings TEXT;

ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_list TEXT;

ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN priority_score FLOAT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN project_charter TEXT;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN estimated_hours FLOAT;
ALTER TABLE tasks ADD COLUMN actual_hours FLOAT;
ALTER TABLE tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;

ALTER TABLE audit_logs ADD COLUMN audit_system_user VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN log_payload TEXT;

ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_office VARCHAR(50);
ALTER TABLE departments ADD COLUMN departmental_goals TEXT;

CREATE TABLE extra_metadata_01 (id INT PRIMARY KEY, val TEXT);
CREATE TABLE extra_metadata_02 (id INT PRIMARY KEY, val TEXT);
CREATE TABLE extra_metadata_03 (id INT PRIMARY KEY, val TEXT);
CREATE TABLE extra_metadata_04 (id INT PRIMARY KEY, val TEXT);
CREATE TABLE extra_metadata_05 (id INT PRIMARY KEY, val TEXT);
CREATE TABLE extra_metadata_06 (id INT PRIMARY KEY, val TEXT);
CREATE TABLE extra_metadata_07 (id INT PRIMARY KEY, val TEXT);
CREATE TABLE extra_metadata_08 (id INT PRIMARY KEY, val TEXT);
CREATE TABLE extra_metadata_09 (id INT PRIMARY KEY, val TEXT);
CREATE TABLE extra_metadata_10 (id INT PRIMARY KEY, val TEXT)