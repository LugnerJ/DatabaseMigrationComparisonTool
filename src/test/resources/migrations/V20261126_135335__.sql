DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_preferences;
DROP TABLE IF EXISTS notification_templates;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS data_archives;
DROP TABLE IF EXISTS config_settings;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_meta (
    id INT PRIMARY KEY,
    key_name VARCHAR(100),
    key_value TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(255),
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    salary NUMERIC(15, 2),
    hire_date DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    action_type VARCHAR(50),
    user_performed VARCHAR(100),
    log_timestamp TIMESTAMP,
    affected_table VARCHAR(100),
    details TEXT
);

CREATE TABLE system_preferences (
    pref_key VARCHAR(100) PRIMARY KEY,
    pref_value TEXT,
    is_active BOOLEAN,
    version INT
);

CREATE TABLE notification_templates (
    template_id INT PRIMARY KEY,
    template_name VARCHAR(100),
    content TEXT,
    is_html BOOLEAN
);

CREATE TABLE api_keys (
    key_id INT PRIMARY KEY,
    app_name VARCHAR(100),
    secret_hash VARCHAR(255),
    expires_at TIMESTAMP
);

CREATE TABLE data_archives (
    archive_id INT PRIMARY KEY,
    table_name VARCHAR(100),
    archived_at TIMESTAMP,
    row_count INT,
    storage_path VARCHAR(500)
);

CREATE TABLE config_settings (
    config_id INT PRIMARY KEY,
    setting_name VARCHAR(255),
    setting_value TEXT,
    category VARCHAR(100)
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_preferences TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON notification_templates TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON api_keys TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON data_archives TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON config_settings TO service_admin;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;
GRANT SELECT ON data_archives TO data_analyst;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours FLOAT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_preferences ADD COLUMN environment VARCHAR(50);
ALTER TABLE notification_templates ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE api_keys ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE data_archives ADD COLUMN compression_type VARCHAR(50);
ALTER TABLE config_settings ADD COLUMN is_encrypted BOOLEAN;
ALTER TABLE company_meta ADD COLUMN region VARCHAR(50);