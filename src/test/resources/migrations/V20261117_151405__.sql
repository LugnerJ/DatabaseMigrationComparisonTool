DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS vendor_data;
DROP TABLE IF EXISTS system_metrics;
DROP TABLE IF EXISTS temporary_session_data;
DROP TABLE IF EXISTS lookup_codes;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS notification_queue;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE application_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE vendor_data (
    vendor_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_email VARCHAR(255),
    contract_start DATE,
    rating INTEGER
);

CREATE TABLE system_metrics (
    metric_id SERIAL PRIMARY KEY,
    metric_name VARCHAR(100),
    metric_value DOUBLE PRECISION,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE temporary_session_data (
    session_key VARCHAR(255) PRIMARY KEY,
    payload TEXT,
    expires_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE lookup_codes (
    code_type VARCHAR(50),
    code_value VARCHAR(50),
    description VARCHAR(255),
    PRIMARY KEY (code_type, code_value)
);

CREATE TABLE access_logs (
    access_id SERIAL PRIMARY KEY,
    ip_address VARCHAR(45),
    user_id INTEGER,
    requested_url TEXT,
    http_status INTEGER
);

CREATE TABLE notification_queue (
    notification_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    message TEXT,
    is_sent BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO application_settings (setting_key, setting_value) VALUES ('app_name', 'Enterprise Manager');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('version', '1.0.0');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('environment', 'production');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('retention_days', '30');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('timeout_seconds', '60');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('enable_cache', 'true');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('log_level', 'info');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('theme', 'dark');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('region', 'us-east-1');

INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('TASK_STATUS', 'PENDING', 'Task awaiting start');
INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('TASK_STATUS', 'IN_PROGRESS', 'Task currently being worked on');
INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('TASK_STATUS', 'COMPLETED', 'Task finished');
INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('PRIORITY', '1', 'Low');
INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('PRIORITY', '2', 'Medium');
INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('PRIORITY', '3', 'High');
INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('USER_ROLE', 'MANAGER', 'Project Manager');
INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('USER_ROLE', 'DEVELOPER', 'Lead Developer');
INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('USER_ROLE', 'TESTER', 'QA Engineer');
INSERT INTO lookup_codes (code_type, code_value, description) VALUES ('USER_ROLE', 'DESIGNER', 'UI/UX Designer');

ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE vendor_data ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE access_logs ADD COLUMN device_info VARCHAR(255);
ALTER TABLE notification_queue ADD COLUMN priority_level INTEGER;
ALTER TABLE system_metrics ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);