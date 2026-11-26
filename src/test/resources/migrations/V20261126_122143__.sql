DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS session_data;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    location VARCHAR(200),
    updated_at TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_history (
    history_id INTEGER PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    change_description TEXT,
    changed_by INTEGER NOT NULL REFERENCES users(user_id),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE
);

CREATE TABLE application_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    category VARCHAR(100),
    is_editable BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
    permission_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    permission_name VARCHAR(100),
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE session_data (
    session_token VARCHAR(512) PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    expires_at TIMESTAMP NOT NULL,
    client_ip VARCHAR(45)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type VARCHAR(100),
    target_table VARCHAR(100),
    executed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(150);
ALTER TABLE profiles ALTER COLUMN bio SET DATA TYPE VARCHAR(2000);
ALTER TABLE projects ALTER COLUMN budget SET DATA TYPE NUMERIC(20, 4);
ALTER TABLE project_tasks ALTER COLUMN status SET DATA TYPE VARCHAR(60);
ALTER TABLE session_data ALTER COLUMN client_ip SET DATA TYPE VARCHAR(100);
ALTER TABLE application_settings ALTER COLUMN setting_value SET DATA TYPE VARCHAR(1000);
ALTER TABLE audit_logs ALTER COLUMN action_type SET DATA TYPE VARCHAR(150);
ALTER TABLE user_permissions ALTER COLUMN permission_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_members ALTER COLUMN role_name SET DATA TYPE VARCHAR(150);
ALTER TABLE task_history ALTER COLUMN change_description SET DATA TYPE VARCHAR(3000);

INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('max_users', '1000', 'limits', TRUE);
INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('system_mode', 'production', 'config', FALSE);
INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('theme', 'dark', 'ui', TRUE);
INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('api_timeout', '300', 'network', TRUE);
INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('retention_days', '90', 'storage', FALSE);
INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('maintenance_window', 'sunday-02:00', 'schedule', TRUE);
INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('log_level', 'info', 'debug', TRUE);
INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('enable_notifications', 'true', 'ui', TRUE);
INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('default_language', 'en', 'i18n', TRUE);
INSERT INTO application_settings (setting_key, setting_value, category, is_editable) VALUES ('max_upload_size', '50MB', 'limits', FALSE);