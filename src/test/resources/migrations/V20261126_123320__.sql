DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS project_manager;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_id INT,
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES company_departments(dept_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_name VARCHAR(100),
    role VARCHAR(50),
    joined_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_records (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE
);

CREATE TABLE employee_salaries (
    salary_id INT PRIMARY KEY,
    emp_id INT REFERENCES employee_records(emp_id),
    annual_amount NUMERIC(15, 2),
    currency VARCHAR(3),
    effective_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    changed_by VARCHAR(100)
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    modified_at TIMESTAMP
);

ALTER TABLE organizations ADD COLUMN metadata TEXT;
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE employee_records ADD COLUMN department_id INT;

GRANT SELECT, INSERT, UPDATE ON organizations TO service_admin;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE ON employee_records TO service_admin;
GRANT SELECT, INSERT, UPDATE ON employee_salaries TO service_admin;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO service_admin;
GRANT SELECT, INSERT, UPDATE ON system_settings TO service_admin;

GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON employee_records TO data_analyst;
GRANT SELECT ON employee_salaries TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('environment', 'production', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('max_connections', '100', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('timeout', '300', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('logging_level', 'info', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('retention_days', '365', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('maintenance_mode', 'false', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('default_locale', 'en_US', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('enable_cache', 'true', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('cluster_id', 'prod-01', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('backup_path', '/mnt/backups', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('encryption_key_id', 'k-9982', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('smtp_host', 'mail.internal', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('smtp_port', '587', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('auth_provider', 'ldap', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('session_duration', '3600', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('max_retry', '3', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('debug_mode', 'false', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('api_key_expiry', '90', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('feature_flags', 'all_on', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('region', 'us-east-1', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('deployment_mode', 'rolling', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('monitoring_service', 'prometheus', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('service_discovery', 'consul', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('db_proxy', 'pgbouncer', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('log_format', 'json', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('node_count', '10', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('cpu_limit', '4', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('mem_limit', '16GB', CURRENT_TIMESTAMP);
INSERT INTO system_settings (setting_key, setting_value, modified_at) VALUES ('storage_class', 'ssd', CURRENT_TIMESTAMP)