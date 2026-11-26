DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS application_metadata;
DROP TABLE IF EXISTS deployment_history;
DROP TABLE IF EXISTS security_tokens;
DROP USER IF EXISTS service_account;
DROP USER IF EXISTS data_analyst;

CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_units (
    unit_id INT PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    hierarchy_level INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    unit_id INT REFERENCES organization_units(unit_id),
    salary_grade INT DEFAULT 1,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_data (
    project_id INT PRIMARY KEY,
    project_title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES project_data(project_id),
    task_description TEXT,
    priority_level INT,
    assigned_to INT REFERENCES employee_records(emp_id),
    completion_percentage INT DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    user_email VARCHAR(255),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100),
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    details TEXT
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_metadata (
    meta_id INT PRIMARY KEY,
    app_version VARCHAR(20),
    build_number INT,
    release_date DATE
);

CREATE TABLE deployment_history (
    deploy_id INT PRIMARY KEY,
    environment_name VARCHAR(50),
    deployed_by VARCHAR(100),
    success_status BOOLEAN
);

CREATE TABLE security_tokens (
    token_id SERIAL PRIMARY KEY,
    token_string TEXT,
    expiry_date TIMESTAMP,
    issued_for INT REFERENCES user_profiles(profile_id)
);

GRANT SELECT, INSERT, UPDATE ON organization_units TO service_account;
GRANT SELECT, INSERT, UPDATE ON employee_records TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_data TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_account;
GRANT SELECT ON audit_logs TO service_account;
GRANT SELECT ON system_settings TO service_account;
GRANT SELECT ON application_metadata TO service_account;
GRANT SELECT, INSERT ON deployment_history TO service_account;
GRANT SELECT, INSERT, UPDATE ON security_tokens TO service_account;

GRANT SELECT ON organization_units TO data_analyst;
GRANT SELECT ON employee_records TO data_analyst;
GRANT SELECT ON project_data TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO organization_units (unit_id, unit_name) VALUES (1, 'Engineering');
INSERT INTO organization_units (unit_id, unit_name) VALUES (2, 'Marketing');
INSERT INTO organization_units (unit_id, unit_name) VALUES (3, 'Finance');

ALTER TABLE employee_records ADD COLUMN hire_date DATE;
ALTER TABLE employee_records ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);

ALTER TABLE project_data ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE project_data ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_data ADD COLUMN project_tags TEXT;

ALTER TABLE user_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN password_hash TEXT;
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;

ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);

ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE system_settings ADD COLUMN is_read_only BOOLEAN DEFAULT FALSE;
ALTER TABLE system_settings ADD COLUMN category VARCHAR(50);

ALTER TABLE application_metadata ADD COLUMN environment_config TEXT;
ALTER TABLE application_metadata ADD COLUMN maintainer VARCHAR(100);
ALTER TABLE application_metadata ADD COLUMN repository_url VARCHAR(255);

ALTER TABLE deployment_history ADD COLUMN deployment_logs TEXT;
ALTER TABLE deployment_history ADD COLUMN rollback_id INT;
ALTER TABLE deployment_history ADD COLUMN node_id VARCHAR(50);

ALTER TABLE security_tokens ADD COLUMN revoke_status BOOLEAN DEFAULT FALSE;
ALTER TABLE security_tokens ADD COLUMN scope_permissions TEXT;
ALTER TABLE security_tokens ADD COLUMN algorithm VARCHAR(20);