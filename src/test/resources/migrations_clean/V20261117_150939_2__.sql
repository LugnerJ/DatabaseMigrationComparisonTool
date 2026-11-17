DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS system_roles;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    contact_email VARCHAR(255),
    metadata_info TEXT
);
CREATE TABLE system_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) UNIQUE NOT NULL,
    permissions_mask INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    role_id INTEGER REFERENCES system_roles(role_id),
    username VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    email_address VARCHAR(255) UNIQUE,
    last_login TIMESTAMP WITH TIME ZONE,
    is_locked BOOLEAN DEFAULT FALSE,
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20) DEFAULT 'PLANNING',
    description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline_ts TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    performed_by INTEGER REFERENCES users_profiles(user_id),
    log_details TEXT,
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    duration_minutes INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE ON system_roles TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON task_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_admin;
GRANT SELECT ON organizations TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
GRANT SELECT ON task_logs TO app_reporter;
INSERT INTO system_roles (role_name, permissions_mask) VALUES ('SUPER_ADMIN', 65535);
INSERT INTO system_roles (role_name, permissions_mask) VALUES ('PROJECT_LEAD', 1024);
INSERT INTO system_roles (role_name, permissions_mask) VALUES ('GUEST', 1);
INSERT INTO organizations (org_name, tax_identifier, contact_email) VALUES ('Global Tech Solutions', 'TX-998877', 'contact@globaltech.example');
INSERT INTO users_profiles (org_id, role_id, username, full_name, email_address) VALUES (1, 1, 'admin_user', 'Administrator', 'admin@globaltech.example');
INSERT INTO projects (org_id, project_code, project_name, budget_limit, status_code) VALUES (1, 'PRJ-001', 'Core Infrastructure Refactor', 50000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title, priority_level, estimated_hours) VALUES (1, 1, 'Initial Setup', 3, 20);
INSERT INTO task_logs (task_id, performed_by, log_details, duration_minutes) VALUES (1, 1, 'Completed initial repository migration', 120);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Architect');
ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE organizations ALTER COLUMN internal_code SET DEFAULT 'ORG';
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ALTER COLUMN priority_rank SET DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE task_logs ADD COLUMN reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_assignments ALTER COLUMN active_status SET DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN bio_text TEXT;
ALTER TABLE organizations ADD COLUMN physical_address TEXT;
ALTER TABLE system_roles ADD COLUMN can_delete_data BOOLEAN;
ALTER TABLE system_roles ALTER COLUMN can_delete_data SET DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN current_milestone VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN audit_level VARCHAR(20);
ALTER TABLE task_logs ALTER COLUMN audit_level SET DEFAULT 'INFO';
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_profiles ALTER COLUMN theme_preference SET DEFAULT 'LIGHT';
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notification_preference VARCHAR(10);
ALTER TABLE project_assignments ALTER COLUMN notification_preference SET DEFAULT 'EMAIL';
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ALTER COLUMN risk_score SET DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE task_logs ADD COLUMN device_info VARCHAR(255);
ALTER TABLE organizations ADD COLUMN contact_phone VARCHAR(30);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE users_profiles ALTER COLUMN timezone_offset SET DEFAULT 'UTC';
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN exit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;