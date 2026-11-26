DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES application_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_name VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON application_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON application_users TO lead_developer;
GRANT SELECT ON users_profiles TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON task_comments TO lead_developer;
GRANT SELECT ON project_assignments TO lead_developer;

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN address TEXT;
ALTER TABLE application_users ADD COLUMN city VARCHAR(100);
ALTER TABLE application_users ADD COLUMN country VARCHAR(100);
ALTER TABLE application_users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN device_info TEXT;
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN manager_user_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN skills_list TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@company.local');
INSERT INTO projects (project_name, status) VALUES ('Migration Project', 'Active');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Initialize Database');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial schema design complete');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

CREATE TABLE system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    config_group VARCHAR(50)
);

CREATE TABLE backup_records (
    backup_id SERIAL PRIMARY KEY,
    backup_date TIMESTAMP,
    file_path TEXT,
    status VARCHAR(50)
);

CREATE TABLE access_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    token_string VARCHAR(255),
    expires_at TIMESTAMP
);

CREATE TABLE email_queue (
    email_id SERIAL PRIMARY KEY,
    recipient VARCHAR(255),
    subject VARCHAR(255),
    body TEXT,
    sent_status BOOLEAN
);

CREATE TABLE error_logs (
    error_id SERIAL PRIMARY KEY,
    error_message TEXT,
    error_code INTEGER,
    severity_level VARCHAR(20)
);

CREATE TABLE session_data (
    session_id VARCHAR(100) PRIMARY KEY,
    user_id INTEGER,
    last_activity TIMESTAMP
);

CREATE TABLE notifications (
    notification_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    message_content TEXT,
    is_read BOOLEAN
);

CREATE TABLE activity_stream (
    activity_id SERIAL PRIMARY KEY,
    actor_id INTEGER,
    target_object VARCHAR(100),
    operation VARCHAR(50),
    details TEXT
);