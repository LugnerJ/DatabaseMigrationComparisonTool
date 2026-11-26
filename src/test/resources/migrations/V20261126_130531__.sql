DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS logs_audit;
DROP TABLE IF EXISTS notification_settings;
DROP USER IF EXISTS app_admin_user;
DROP USER IF EXISTS app_read_only_user;
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(100),
    contact_email VARCHAR(255)
);
CREATE TABLE users_auth (
    user_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    username VARCHAR(100) NOT NULL,
    password_hash VARCHAR(512) NOT NULL,
    email VARCHAR(255) UNIQUE,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data VARCHAR(2000)
);
CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    parent_dept_id INTEGER,
    dept_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description VARCHAR(4000),
    assigned_to INTEGER REFERENCES users_auth(user_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    comment_text VARCHAR(4000),
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_id INTEGER,
    allocated_hours INTEGER,
    assignment_type VARCHAR(50)
);
CREATE TABLE logs_audit (
    log_id INTEGER PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(255),
    action_performed VARCHAR(500),
    affected_table VARCHAR(100),
    severity_level VARCHAR(20)
);
CREATE TABLE notification_settings (
    setting_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users_auth(user_id),
    enable_email BOOLEAN,
    enable_sms BOOLEAN,
    frequency_minutes INTEGER
);
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;
ALTER TABLE organizations ADD COLUMN metadata_info VARCHAR(1000);
ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE organizations ADD COLUMN sector VARCHAR(100);
ALTER TABLE organizations ADD COLUMN foundation_year INTEGER;
ALTER TABLE organizations ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_expenditure NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE logs_audit ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE logs_audit ADD COLUMN session_id VARCHAR(100);
ALTER TABLE logs_audit ADD COLUMN request_method VARCHAR(10);
ALTER TABLE logs_audit ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE logs_audit ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE notification_settings ADD COLUMN push_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE notification_settings ADD COLUMN quiet_hours_start TIME;
ALTER TABLE notification_settings ADD COLUMN quiet_hours_end TIME;
ALTER TABLE notification_settings ADD COLUMN digest_mode VARCHAR(20);
ALTER TABLE notification_settings ADD COLUMN category_filter VARCHAR(255);
INSERT INTO organizations (org_id, org_name, region, contact_email) VALUES (1, 'Main Corp', 'Global', 'admin@main.com');
INSERT INTO projects (project_id, org_id, project_name) VALUES (1, 1, 'Migration Plan');
INSERT INTO users_auth (user_id, org_id, username, password_hash, email) VALUES (1, 1, 'admin', 'hash_here', 'admin@main.com');
INSERT INTO project_tasks (task_id, project_id, title, description, assigned_to) VALUES (1, 1, 'System Migration', 'Upgrade database schema', 1);
INSERT INTO logs_audit (log_id, user_name, action_performed) VALUES (1, 'admin', 'Initialize System')