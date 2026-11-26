DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS external_integrations;
DROP TABLE IF EXISTS api_keys;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS report_viewer;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name TEXT NOT NULL,
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_type TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    task_status TEXT DEFAULT 'pending',
    assigned_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name TEXT,
    executed_by TEXT,
    log_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_settings (
    setting_id SERIAL PRIMARY KEY,
    key_name TEXT UNIQUE,
    setting_value TEXT
);
CREATE TABLE department_hierarchy (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT,
    parent_dept_id INTEGER
);
CREATE TABLE external_integrations (
    integration_id SERIAL PRIMARY KEY,
    service_name TEXT,
    api_endpoint TEXT,
    is_enabled BOOLEAN DEFAULT TRUE
);
CREATE TABLE api_keys (
    key_id SERIAL PRIMARY KEY,
    key_hash TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    expires_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO application_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_svc;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;
INSERT INTO system_settings (key_name, setting_value) VALUES ('MAX_PROJECTS', '50');
INSERT INTO system_settings (key_name, setting_value) VALUES ('MAINTENANCE_MODE', 'FALSE');
INSERT INTO system_settings (key_name, setting_value) VALUES ('DEFAULT_LOCALE', 'en_US');
INSERT INTO system_settings (key_name, setting_value) VALUES ('LOGGING_LEVEL', 'INFO');
INSERT INTO system_settings (key_name, setting_value) VALUES ('VERSION_TAG', 'v1.0.0');
INSERT INTO department_hierarchy (dept_name, parent_dept_id) VALUES ('Executive', NULL);
INSERT INTO department_hierarchy (dept_name, parent_dept_id) VALUES ('Engineering', 1);
INSERT INTO department_hierarchy (dept_name, parent_dept_id) VALUES ('Marketing', 1);
INSERT INTO department_hierarchy (dept_name, parent_dept_id) VALUES ('Operations', 1);
INSERT INTO department_hierarchy (dept_name, parent_dept_id) VALUES ('DevOps', 2);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Development', 1);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Research', 3);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Maintenance', 2);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Marketing Campaign', 4);
INSERT INTO project_categories (category_name, priority_level) VALUES ('Internal', 5);
ALTER TABLE users ADD COLUMN preferred_theme TEXT DEFAULT 'light';
ALTER TABLE users ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN timezone TEXT DEFAULT 'UTC';
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN custom_metadata TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_ip TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE audit_logs ADD COLUMN resource_affected TEXT;
ALTER TABLE api_keys ADD COLUMN description TEXT;
ALTER TABLE api_keys ADD COLUMN last_used TIMESTAMP WITH TIME ZONE;
ALTER TABLE api_keys ADD COLUMN scopes TEXT;
ALTER TABLE api_keys ADD COLUMN rate_limit INTEGER;
ALTER TABLE api_keys ADD COLUMN is_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_temporary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN expiry_date TIMESTAMP WITH TIME ZONE;