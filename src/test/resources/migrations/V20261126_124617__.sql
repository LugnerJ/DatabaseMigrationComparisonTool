DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_credentials;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS error_reports;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS auth_tokens;
DROP TABLE IF EXISTS data_exports;
DROP TABLE IF EXISTS file_attachments;
DROP TABLE IF EXISTS notification_history;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    rank_level INTEGER DEFAULT 1,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(20),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE user_credentials (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    status_flag CHAR(1) DEFAULT 'A'
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    owner_user_id INTEGER REFERENCES user_credentials(user_id),
    bio_text TEXT,
    phone_contact VARCHAR(30),
    social_handle VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    estimated_end_date DATE,
    manager_id INTEGER REFERENCES user_credentials(user_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    deadline_date DATE,
    completion_percentage INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_order INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_by INTEGER REFERENCES user_credentials(user_id),
    time_posted TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_user_id INTEGER REFERENCES user_credentials(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    performed_by VARCHAR(50),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_entity VARCHAR(100)
);
CREATE TABLE error_reports (
    report_id SERIAL PRIMARY KEY,
    error_message TEXT,
    severity_level VARCHAR(20),
    resolved_state BOOLEAN DEFAULT FALSE,
    reported_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE application_settings (
    setting_id SERIAL PRIMARY KEY,
    setting_key VARCHAR(100) UNIQUE,
    setting_value VARCHAR(500),
    last_updated TIMESTAMP WITH TIME ZONE
);
CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    parent_category_id INTEGER,
    display_order INTEGER
);
CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_credentials(user_id),
    session_token VARCHAR(255),
    ip_address VARCHAR(45),
    login_time TIMESTAMP WITH TIME ZONE
);
CREATE TABLE auth_tokens (
    token_id SERIAL PRIMARY KEY,
    token_string VARCHAR(255),
    expiry_time TIMESTAMP WITH TIME ZONE,
    is_revoked BOOLEAN DEFAULT FALSE
);
CREATE TABLE data_exports (
    export_id SERIAL PRIMARY KEY,
    format_type VARCHAR(10),
    requested_by INTEGER,
    export_path VARCHAR(500)
);
CREATE TABLE file_attachments (
    file_id SERIAL PRIMARY KEY,
    file_name VARCHAR(255),
    file_size_kb INTEGER,
    upload_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE notification_history (
    notify_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_credentials(user_id),
    message_content TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    sent_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON department_staff TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON user_credentials TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON system_audit_logs TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON error_reports TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON application_settings TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON category_metadata TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON auth_tokens TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON data_exports TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON file_attachments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON notification_history TO migration_app_user;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_name VARCHAR(255);
ALTER TABLE notification_history ADD COLUMN IF NOT EXISTS delivery_status VARCHAR(20);
ALTER TABLE error_reports ADD COLUMN IF NOT EXISTS stack_trace TEXT;
ALTER TABLE auth_tokens ADD COLUMN IF NOT EXISTS client_platform VARCHAR(50);
ALTER TABLE file_attachments ADD COLUMN IF NOT EXISTS mime_type VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS device_fingerprint VARCHAR(255);
ALTER TABLE category_metadata ADD COLUMN IF NOT EXISTS description_text TEXT;
ALTER TABLE system_audit_logs ADD COLUMN IF NOT EXISTS original_data_snapshot TEXT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS status_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(1024);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS role_in_task VARCHAR(50);
ALTER TABLE application_settings ADD COLUMN IF NOT EXISTS environment_context VARCHAR(50);
ALTER TABLE data_exports ADD COLUMN IF NOT EXISTS status_state VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);