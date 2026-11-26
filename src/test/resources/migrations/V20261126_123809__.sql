DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_user;
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'pending'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_theme VARCHAR(20) DEFAULT 'light'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role_name VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(20) DEFAULT 'open',
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES app_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_by INTEGER NOT NULL REFERENCES app_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(50),
    performed_by VARCHAR(50),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_svc;
GRANT SELECT ON app_users TO reporting_user;
GRANT SELECT ON user_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN raw_data TEXT;
INSERT INTO app_users (username, email, account_status) VALUES ('admin_user', 'admin@corp.com', 'active');
INSERT INTO app_users (username, email, account_status) VALUES ('guest_user', 'guest@corp.com', 'pending');
INSERT INTO projects (owner_id, project_name, description, category) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers', 'Infrastructure');
INSERT INTO projects (owner_id, project_name, description, category) VALUES (1, 'Database Refactor', 'Normalize legacy schemas', 'Database');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'manager');
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Initial Audit', 'in-progress', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Started the audit phase.');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('CREATE', 'PROJECT', 'admin_user');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('CREATE', 'TASK', 'admin_user');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('UPDATE', 'USER', 'admin_user');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('INSERT', 'COMMENT', 'admin_user');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('DELETE', 'TASK', 'admin_user');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('INSERT', 'PROJECT', 'admin_user');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('UPDATE', 'PROJECT', 'admin_user');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('INSERT', 'MEMBER', 'admin_user');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('SELECT', 'USERS', 'admin_user');
INSERT INTO audit_logs (event_type, entity_name, performed_by) VALUES ('LOGIN', 'SESSION', 'admin_user');