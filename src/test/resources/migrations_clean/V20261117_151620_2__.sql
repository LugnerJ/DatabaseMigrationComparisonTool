DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_timestamp TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status_flag INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    description_text TEXT,
    priority_level INTEGER DEFAULT 1,
    due_date TIMESTAMP NOT NULL
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_name VARCHAR(500),
    file_path TEXT,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    completion_target DATE
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    affected_table VARCHAR(100),
    record_identifier INTEGER,
    performed_by_user VARCHAR(100),
    operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    description_note TEXT,
    is_editable BOOLEAN DEFAULT TRUE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_attachments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_audit_logs TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE configuration_settings TO service_app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_milestones_project ON project_milestones(project_id);

INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('MAX_LOGIN_ATTEMPTS', '5', 'Security threshold for account locking');
INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('SYSTEM_THEME', 'DARK', 'UI preference for system dashboard');
INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('SESSION_TIMEOUT', '3600', 'Seconds until automatic logout');
INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('ENABLE_NOTIFICATIONS', 'TRUE', 'Global toggle for email alerts');
INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('BACKUP_INTERVAL', '24H', 'Frequency of database backups');
INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('MIN_PASSWORD_LENGTH', '12', 'Enforced complexity requirement');
INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('DATA_RETENTION_DAYS', '90', 'Auto purge history older than this');
INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('API_VERSION', '2.1', 'Current active API versioning');
INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('MAINTENANCE_MODE', 'FALSE', 'Global state for system repairs');
INSERT INTO configuration_settings (config_key, config_value, description_note) VALUES ('CACHE_TTL', '300', 'Cache time-to-live in seconds');