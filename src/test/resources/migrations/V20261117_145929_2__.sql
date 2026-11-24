DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_audit_logs;
DROP TABLE IF EXISTS organization_metadata;
DROP TABLE IF EXISTS application_settings;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    project_name VARCHAR(500),
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500),
    status VARCHAR(50),
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    complexity_score INTEGER,
    task_description TEXT
);

CREATE TABLE user_audit_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_performed TEXT,
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE organization_metadata (
    meta_key VARCHAR(100) PRIMARY KEY,
    meta_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_settings (
    config_id SERIAL PRIMARY KEY,
    config_name VARCHAR(255),
    config_value VARCHAR(255),
    is_enabled BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON user_audit_logs TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN rank_level INTEGER;
ALTER TABLE employees ADD COLUMN access_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN revision_number INTEGER;

ALTER TABLE application_settings ADD COLUMN description TEXT;
ALTER TABLE application_settings ADD COLUMN created_by VARCHAR(100);
ALTER TABLE application_settings ADD COLUMN environment VARCHAR(50);
ALTER TABLE application_settings ADD COLUMN category VARCHAR(100);
ALTER TABLE application_settings ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE application_settings ADD COLUMN validation_regex VARCHAR(500);
ALTER TABLE application_settings ADD COLUMN default_value VARCHAR(255);

ALTER TABLE organization_metadata ADD COLUMN created_by VARCHAR(100);
ALTER TABLE organization_metadata ADD COLUMN owner_department_id INTEGER;
ALTER TABLE organization_metadata ADD COLUMN sensitivity_level INTEGER;
ALTER TABLE organization_metadata ADD COLUMN version_major INTEGER;
ALTER TABLE organization_metadata ADD COLUMN version_minor INTEGER;
ALTER TABLE organization_metadata ADD COLUMN archival_date DATE;
ALTER TABLE organization_metadata ADD COLUMN is_encrypted BOOLEAN;

INSERT INTO organization_metadata (meta_key, meta_value, created_by) VALUES ('COMPANY_NAME', 'Global Dynamics', 'SYSTEM');
INSERT INTO organization_metadata (meta_key, meta_value, created_by) VALUES ('REGION', 'EMEA', 'SYSTEM');
INSERT INTO organization_metadata (meta_key, meta_value, created_by) VALUES ('TIMEZONE', 'UTC', 'SYSTEM');
INSERT INTO application_settings (config_name, config_value, environment) VALUES ('MAX_RETRIES', '5', 'PROD');
INSERT INTO application_settings (config_name, config_value, environment) VALUES ('DEBUG_MODE', 'FALSE', 'PROD');
INSERT INTO application_settings (config_name, config_value, environment) VALUES ('API_TIMEOUT', '30000', 'PROD')