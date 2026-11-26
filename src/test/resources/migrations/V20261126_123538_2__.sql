DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS app_settings;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS system_configuration;
DROP TABLE IF EXISTS notification_templates;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS viewer_role;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS content_editor;
DROP USER IF EXISTS guest_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    avatar_url TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    performed_by INTEGER REFERENCES system_users(user_id),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(500),
    description TEXT
);

CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    parent_id INTEGER,
    depth_level INTEGER
);

CREATE TABLE notification_templates (
    template_id SERIAL PRIMARY KEY,
    template_name VARCHAR(100),
    subject_line VARCHAR(255),
    body_content TEXT
);

CREATE TABLE system_configuration (
    config_id SERIAL PRIMARY KEY,
    param_name VARCHAR(100),
    param_value VARCHAR(255),
    is_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_user_id INTEGER REFERENCES system_users(user_id)
);

CREATE ROLE viewer_role;
CREATE ROLE editor_role;
CREATE ROLE analyst_role;

CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER content_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments TO editor_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO analyst_role;

GRANT viewer_role TO guest_user;
GRANT editor_role TO content_editor;
GRANT analyst_role TO data_analyst;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS address_line1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE notification_templates ADD COLUMN IF NOT EXISTS trigger_event VARCHAR(100);
ALTER TABLE app_settings ADD COLUMN IF NOT EXISTS last_updated TIMESTAMP WITH TIME ZONE;

INSERT INTO app_settings (setting_key, setting_value, description) VALUES ('MAINTENANCE_MODE', 'FALSE', 'Global site maintenance flag');
INSERT INTO app_settings (setting_key, setting_value, description) VALUES ('SESSION_TIMEOUT', '3600', 'Seconds before user logout');
INSERT INTO app_settings (setting_key, setting_value, description) VALUES ('MAX_UPLOAD_SIZE', '10MB', 'Limit for file uploads');

INSERT INTO category_metadata (category_name, parent_id, depth_level) VALUES ('Root', NULL, 0);
INSERT INTO category_metadata (category_name, parent_id, depth_level) VALUES ('Finance', 1, 1);
INSERT INTO category_metadata (category_name, parent_id, depth_level) VALUES ('Marketing', 1, 1);

INSERT INTO system_configuration (param_name, param_value) VALUES ('LOG_LEVEL', 'INFO');
INSERT INTO system_configuration (param_name, param_value) VALUES ('RETRY_LIMIT', '3');

INSERT INTO notification_templates (template_name, subject_line, body_content, trigger_event) 
VALUES ('WELCOME_EMAIL', 'Welcome to our platform', 'Hello {user}, welcome aboard!', 'USER_REGISTRATION');

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');

INSERT INTO projects (project_name, budget) VALUES ('Q4 Refactor', 50000.00);

INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Database Schema Migration', 20);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration setup complete.');

INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'Lead Developer');

INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('CREATE', 'PROJECT', 1, 1);

UPDATE app_settings SET setting_value = 'TRUE' WHERE setting_key = 'MAINTENANCE_MODE';
UPDATE projects SET status = 'in-progress' WHERE project_name = 'Q4 Refactor';
UPDATE system_users SET login_count = 1 WHERE username = 'admin_user';

-- End of migration script
;