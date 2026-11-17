DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS department_configs;
DROP TABLE IF EXISTS audit_records;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS access_control_lists;
DROP TABLE IF EXISTS application_settings;
DROP USER IF EXISTS service_account;
DROP USER IF EXISTS data_analyst;

CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_configs (
    config_id INT PRIMARY KEY,
    config_key TEXT NOT NULL,
    config_value TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    emp_id INT PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INT
);

CREATE TABLE project_data (
    project_id INT PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    priority INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY,
    username TEXT UNIQUE,
    bio TEXT,
    theme_preference TEXT,
    last_login TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT,
    project_id INT,
    role_name TEXT,
    assigned_on DATE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    severity TEXT,
    log_message TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_records (
    audit_id SERIAL PRIMARY KEY,
    table_name TEXT,
    operation_type TEXT,
    executed_by TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE access_control_lists (
    acl_id SERIAL PRIMARY KEY,
    resource_name TEXT,
    permission_level TEXT,
    role_group TEXT
);

CREATE TABLE application_settings (
    setting_key TEXT PRIMARY KEY,
    setting_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employee_records ADD COLUMN middle_name TEXT;
ALTER TABLE employee_records ADD COLUMN job_title TEXT;
ALTER TABLE project_data ADD COLUMN project_status TEXT;
ALTER TABLE project_data ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE user_profiles ADD COLUMN email_notifications BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE system_logs ADD COLUMN node_id TEXT;
ALTER TABLE system_logs ADD COLUMN request_id TEXT;

GRANT SELECT, INSERT, UPDATE ON department_configs TO service_account;
GRANT SELECT, INSERT, UPDATE ON employee_records TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_data TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_account;
GRANT SELECT, INSERT ON system_logs TO service_account;
GRANT SELECT, INSERT ON audit_records TO service_account;
GRANT SELECT ON access_control_lists TO data_analyst;
GRANT SELECT ON project_data TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON employee_records TO data_analyst;

INSERT INTO department_configs (config_id, config_key, config_value) VALUES (1, 'timeout_seconds', '30');
INSERT INTO department_configs (config_id, config_key, config_value) VALUES (2, 'max_connections', '100');
INSERT INTO department_configs (config_id, config_key, config_value) VALUES (3, 'enable_logging', 'true');
INSERT INTO department_configs (config_id, config_key, config_value) VALUES (4, 'cache_size', '512');
INSERT INTO department_configs (config_id, config_key, config_value) VALUES (5, 'environment', 'production');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('app_version', '1.0.0');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('support_email', 'admin@internal.local');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('api_endpoint', 'https://api.internal.local');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('default_locale', 'en_US');