DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS api_configurations;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS security_tokens;
DROP TABLE IF EXISTS database_backups;
DROP TABLE IF EXISTS external_integrations;
DROP TABLE IF EXISTS user_roles;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    role_priority INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10),
    registration_date DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(50)
);

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    office_location VARCHAR(200),
    budget_allocation NUMERIC(15, 2),
    established_date DATE,
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    department_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    total_estimated_hours INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hourly_rate NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    severity_level VARCHAR(20),
    created_by VARCHAR(100)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    severity VARCHAR(20),
    event_message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_user_id INTEGER
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_performed VARCHAR(50),
    performed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE api_configurations (
    config_id INTEGER PRIMARY KEY,
    api_key_name VARCHAR(100),
    api_endpoint VARCHAR(255),
    timeout_ms INTEGER,
    retry_limit INTEGER,
    is_enabled BOOLEAN,
    environment_name VARCHAR(50)
);

CREATE TABLE application_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    description TEXT,
    last_modified_by VARCHAR(100)
);

CREATE TABLE security_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(user_id),
    token_hash VARCHAR(512),
    expiration_date TIMESTAMP,
    token_type VARCHAR(50),
    is_revoked BOOLEAN DEFAULT FALSE
);

CREATE TABLE database_backups (
    backup_id SERIAL PRIMARY KEY,
    backup_filename VARCHAR(255),
    backup_size_bytes BIGINT,
    storage_path VARCHAR(500),
    backup_date TIMESTAMP,
    success_status BOOLEAN
);

CREATE TABLE external_integrations (
    integration_id INTEGER PRIMARY KEY,
    provider_name VARCHAR(100),
    client_id VARCHAR(100),
    secret_key VARCHAR(255),
    callback_url VARCHAR(500),
    auth_version VARCHAR(10)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN progress_tracker INTEGER;
ALTER TABLE system_logs ADD COLUMN node_id INTEGER;
ALTER TABLE api_configurations ADD COLUMN rate_limit_per_minute INTEGER;
ALTER TABLE application_settings ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE security_tokens ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE database_backups ADD COLUMN server_origin VARCHAR(100);
ALTER TABLE external_integrations ADD COLUMN connection_timeout_seconds INTEGER;
ALTER TABLE user_roles ADD COLUMN permissions_mask VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN assigned_hours_quota INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trails ADD COLUMN client_ip_address VARCHAR(45);

INSERT INTO user_roles (role_id, role_name, role_priority, permissions_mask) VALUES (1, 'SuperAdmin', 10, 'ALL');
INSERT INTO user_roles (role_id, role_name, role_priority, permissions_mask) VALUES (2, 'Developer', 5, 'READ_WRITE');
INSERT INTO user_roles (role_id, role_name, role_priority, permissions_mask) VALUES (3, 'Viewer', 1, 'READ_ONLY');

INSERT INTO company_departments (dept_id, dept_name, manager_id, office_location, budget_allocation, established_date, is_operational) VALUES (1, 'Engineering', 101, 'Building A', 500000.00, '2020-01-01', TRUE);
INSERT INTO company_departments (dept_id, dept_name, manager_id, office_location, budget_allocation, established_date, is_operational) VALUES (2, 'Marketing', 102, 'Building B', 250000.00, '2020-02-01', TRUE);
INSERT INTO company_departments (dept_id, dept_name, manager_id, office_location, budget_allocation, established_date, is_operational) VALUES (3, 'Human Resources', 103, 'Building C', 150000.00, '2020-03-01', TRUE);

INSERT INTO application_settings (setting_key, setting_value, description, last_modified_by) VALUES ('MAINTENANCE_MODE', 'FALSE', 'Global maintenance toggle', 'system');
INSERT INTO application_settings (setting_key, setting_value, description, last_modified_by) VALUES ('MAX_LOGIN_ATTEMPTS', '5', 'Account security limit', 'admin');
INSERT INTO application_settings (setting_key, setting_value, description, last_modified_by) VALUES ('ENCRYPTION_LEVEL', 'AES256', 'Data at rest standard', 'security_team');