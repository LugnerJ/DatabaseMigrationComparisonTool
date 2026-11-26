DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    account_status VARCHAR(50),
    last_login TIMESTAMP,
    preferences_data TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users_profiles(user_id),
    role VARCHAR(100),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON organizations TO service_app;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON organizations TO reporting_user;
GRANT SELECT ON users_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
ALTER TABLE organizations ADD COLUMN metadata_info TEXT;
ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE organizations ADD COLUMN created_by INTEGER;
ALTER TABLE organizations ADD COLUMN version_number INTEGER;
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE organizations ADD COLUMN security_level INTEGER;
ALTER TABLE organizations ADD COLUMN last_audit TIMESTAMP;
ALTER TABLE organizations ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE users_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE users_profiles ADD COLUMN password_hash TEXT;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN visibility_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN custom_theme_color VARCHAR(10);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
INSERT INTO organizations (org_id, org_name, created_at, is_active) VALUES (1, 'Acme Corp', CURRENT_TIMESTAMP, TRUE);
INSERT INTO users_profiles (user_id, org_id, username, email) VALUES (1, 1, 'admin', 'admin@acme.com');
INSERT INTO projects (project_id, org_id, project_name) VALUES (1, 1, 'Migration Project');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1, 1, 'Prepare Database');