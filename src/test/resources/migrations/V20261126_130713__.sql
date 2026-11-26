DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS department_config;
DROP TABLE IF EXISTS system_audit_logs;
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_read_role;
DROP ROLE IF EXISTS app_user_account;
CREATE ROLE app_admin_role;
CREATE ROLE app_read_role;
CREATE ROLE app_user_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_config (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    max_budget NUMERIC(15, 2)
);
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_ref INTEGER REFERENCES department_config(dept_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_metadata (
    meta_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    preferred_theme VARCHAR(50) DEFAULT 'dark'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES app_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    assigned_role VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES app_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    target_table VARCHAR(100)
);
INSERT INTO department_config (dept_id, dept_name, max_budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO department_config (dept_id, dept_name, max_budget) VALUES (2, 'Design', 250000.00);
INSERT INTO app_users (username, email, dept_ref) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO app_users (username, email, dept_ref) VALUES ('dev_one', 'dev1@corp.com', 1);
INSERT INTO app_users (username, email, dept_ref) VALUES ('designer_one', 'design1@corp.com', 2);
INSERT INTO users_metadata (user_id, login_count) VALUES (1, 50);
INSERT INTO users_metadata (user_id, login_count) VALUES (2, 12);
INSERT INTO users_metadata (user_id, login_count) VALUES (3, 8);
INSERT INTO projects (project_name, owner_id) VALUES ('Alpha migration', 1);
INSERT INTO projects (project_name, owner_id) VALUES ('Beta interface', 3);
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (2, 3, 'Lead');
INSERT INTO project_tasks (project_id, task_description, assigned_to) VALUES (1, 'Refactor DB schema', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to) VALUES (1, 'Cleanup indexes', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to) VALUES (2, 'Design wireframes', 3);
INSERT INTO system_audit_logs (action_type, executed_by, target_table) VALUES ('CREATE', 'admin_user', 'projects');
INSERT INTO system_audit_logs (action_type, executed_by, target_table) VALUES ('INSERT', 'admin_user', 'app_users');
INSERT INTO system_audit_logs (action_type, executed_by, target_table) VALUES ('UPDATE', 'dev_one', 'project_tasks');
INSERT INTO system_audit_logs (action_type, executed_by, target_table) VALUES ('INSERT', 'designer_one', 'project_members');
INSERT INTO system_audit_logs (action_type, executed_by, target_table) VALUES ('SELECT', 'admin_user', 'department_config');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_role;
GRANT app_read_role TO app_user_account;
ALTER TABLE department_config ADD COLUMN created_by VARCHAR(100) DEFAULT 'system';
ALTER TABLE department_config ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE app_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE users_metadata ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_metadata ADD COLUMN auth_token_version INTEGER DEFAULT 1;
ALTER TABLE system_audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE system_audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE department_config ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE app_users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN assigned_role SET DEFAULT 'member';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE system_audit_logs ALTER COLUMN action_type SET NOT NULL;
ALTER TABLE department_config ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE users_metadata ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;
ALTER TABLE system_audit_logs ADD COLUMN remote_host VARCHAR(100);
ALTER TABLE department_config ADD COLUMN region_code VARCHAR(10);
ALTER TABLE app_users ADD COLUMN language_code VARCHAR(5) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(15) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE users_metadata ADD COLUMN security_question VARCHAR(255);
ALTER TABLE system_audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE department_config ADD COLUMN manager_id INTEGER;
ALTER TABLE app_users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users_metadata ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_audit_logs ADD COLUMN client_app_version VARCHAR(20)