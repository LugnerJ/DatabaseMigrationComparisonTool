DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS department_config;
DROP TABLE IF EXISTS system_metadata;
DROP TABLE IF EXISTS resource_usage;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS auditor_read;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_status SMALLINT DEFAULT 1,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    priority_level INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    managed_by INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500),
    task_description TEXT,
    deadline TIMESTAMP WITHOUT TIME ZONE,
    completion_percentage SMALLINT DEFAULT 0,
    created_by INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE user_project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(50),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_type VARCHAR(50),
    user_reference INTEGER,
    payload_data TEXT
);
CREATE TABLE department_config (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    head_of_department VARCHAR(100),
    office_location VARCHAR(200),
    is_operational BOOLEAN DEFAULT TRUE
);
CREATE TABLE system_metadata (
    meta_key VARCHAR(100) PRIMARY KEY,
    meta_value VARCHAR(1000),
    last_updated TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE resource_usage (
    usage_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100),
    usage_count BIGINT DEFAULT 0,
    peak_usage_timestamp TIMESTAMP WITHOUT TIME ZONE,
    is_throttled BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE ON user_project_assignments TO application_svc;
GRANT SELECT, INSERT ON audit_logs TO application_svc;
GRANT SELECT ON system_users TO auditor_read;
GRANT SELECT ON projects TO auditor_read;
GRANT SELECT ON project_tasks TO auditor_read;
GRANT SELECT ON user_project_assignments TO auditor_read;
GRANT SELECT ON audit_logs TO auditor_read;
GRANT SELECT ON department_config TO auditor_read;
GRANT SELECT ON system_metadata TO auditor_read;
GRANT SELECT ON resource_usage TO auditor_read;
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE department_config ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE resource_usage ADD COLUMN server_id VARCHAR(50);
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('version', '1.0.0');
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('environment', 'production');
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('max_connections', '500');
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('data_retention_days', '365');
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('region', 'eu-central-1');
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('timeout_seconds', '30');
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('app_name', 'EnterpriseCore');
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('log_level', 'info');
INSERT INTO system_metadata (meta_key, meta_value) VALUES ('encryption_key_id', 'kms-998877');