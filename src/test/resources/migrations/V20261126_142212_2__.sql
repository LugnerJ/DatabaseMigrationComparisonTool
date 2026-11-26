DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS account_settings;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    contact_email VARCHAR(255)
);
CREATE TABLE account_settings (
    user_id INTEGER PRIMARY KEY,
    theme_preference VARCHAR(50) DEFAULT 'light',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    last_login_date TIMESTAMP WITH TIME ZONE,
    api_key_expiry DATE
);
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER,
    description TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(id),
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    role_level INTEGER,
    department VARCHAR(100),
    joined_date DATE
);
CREATE TABLE project_members (
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES user_profiles(id),
    assignment_role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES user_profiles(id)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    source_module VARCHAR(100)
);
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON system_logs TO data_analyst;
ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE account_settings ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE categories ADD COLUMN slug VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE organizations ALTER COLUMN name SET DEFAULT 'New Organization';
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE user_profiles ALTER COLUMN role_level SET DEFAULT 1;
ALTER TABLE account_settings ALTER COLUMN theme_preference SET DEFAULT 'dark';
ALTER TABLE categories ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE system_logs ALTER COLUMN log_level SET NOT NULL;
INSERT INTO organizations (name, region_code, contact_email) VALUES ('Global Tech', 'US', 'admin@globaltech.com');
INSERT INTO categories (name, description) VALUES ('Development', 'Software engineering tasks');
INSERT INTO categories (name, description) VALUES ('Design', 'UI/UX related tasks');
INSERT INTO user_profiles (full_name, role_level, department) VALUES ('John Doe', 5, 'Engineering');
INSERT INTO user_profiles (full_name, role_level, department) VALUES ('Jane Smith', 4, 'Operations');
INSERT INTO projects (org_id, title, status, budget) VALUES (1, 'Cloud Migration', 'IN_PROGRESS', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Server Setup', 1, 20);
INSERT INTO system_logs (log_level, message, source_module) VALUES ('INFO', 'System initialized', 'CORE');
INSERT INTO account_settings (user_id, theme_preference) VALUES (1, 'dark');
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (1, 2, 'Contributor');