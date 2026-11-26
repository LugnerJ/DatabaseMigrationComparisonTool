DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES application_users(user_id),
    full_name VARCHAR(100),
    biography TEXT,
    date_of_birth DATE,
    preferred_language VARCHAR(10)
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(100) NOT NULL,
    org_code VARCHAR(10) UNIQUE NOT NULL,
    established_date DATE,
    industry_type VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    project_name VARCHAR(150) NOT NULL,
    budget_estimate NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role_description VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES application_users(user_id),
    task_name VARCHAR(200) NOT NULL,
    priority_level INTEGER,
    estimated_hours INTEGER,
    task_description TEXT
);

INSERT INTO application_users (username, email_address) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO organizations (org_name, org_code) VALUES ('Global Tech Solutions', 'GTS001');
INSERT INTO projects (org_id, project_name) VALUES (1, 'Legacy Migration Project');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

ALTER TABLE application_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);

CREATE INDEX idx_user_email ON application_users(email_address);
CREATE INDEX idx_project_org ON projects(org_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_user ON project_tasks(assigned_user_id);
CREATE INDEX idx_org_code ON organizations(org_code);
CREATE INDEX idx_member_user ON project_members(user_id);

GRANT USAGE ON SCHEMA public TO app_read_only;

COMMENT ON TABLE application_users IS 'Core table for user authentication and identification';
COMMENT ON TABLE projects IS 'Stores project management metadata';
COMMENT ON COLUMN projects.budget_estimate IS 'Estimated budget in USD';

INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Initial Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'User Migration Script', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Permission Review', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Performance Tuning', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Documentation Sync', 4);

ALTER TABLE application_users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_priority ON project_tasks(priority_level);

GRANT SELECT, INSERT, UPDATE ON TABLE application_users TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE user_profiles TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO migration_admin;

INSERT INTO organizations (org_name, org_code) VALUES ('Secondary Corp', 'SEC002');
INSERT INTO projects (org_id, project_name) VALUES (2, 'Secondary Expansion');
INSERT INTO application_users (username, email_address) VALUES ('tester_one', 'test1@example.com');
INSERT INTO application_users (username, email_address) VALUES ('tester_two', 'test2@example.com');

ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE organizations ADD COLUMN revenue_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN address_line_one VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_status ON application_users(account_status);
CREATE INDEX idx_org_active ON organizations(is_active);
CREATE INDEX idx_task_due ON project_tasks(due_date);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Clean up old temp files');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Setup development environment');

ALTER TABLE projects ADD COLUMN owner_user_id INTEGER REFERENCES application_users(user_id);
ALTER TABLE projects ADD COLUMN project_tags TEXT;

CREATE INDEX idx_projects_owner ON projects(owner_user_id);

INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Final production deploy');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Internal stakeholder meeting');

ALTER TABLE organizations ADD COLUMN billing_cycle_days INTEGER DEFAULT 30;
ALTER TABLE application_users ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN zip_code VARCHAR(20);

CREATE INDEX idx_user_verified ON application_users(is_verified);
CREATE INDEX idx_org_industry ON organizations(industry_type);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Security compliance audit');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'QA sign-off');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Backup database verification');

ALTER TABLE project_members ADD COLUMN access_level VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);

CREATE INDEX idx_task_blocker ON project_tasks(blocker_task_id);

INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Client feedback loop');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Release notes preparation');

ALTER TABLE organizations ADD COLUMN head_of_org_id INTEGER REFERENCES application_users(user_id);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(20);

CREATE INDEX idx_org_head ON organizations(head_of_org_id);
CREATE INDEX idx_project_dept ON projects(department_code);

INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Final maintenance check');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Launch event planning');

ALTER TABLE application_users ADD COLUMN recovery_code VARCHAR(100);
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_mfa ON application_users(mfa_enabled);

INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Cleanup legacy code paths');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Update user manuals');

ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER REFERENCES application_users(user_id);
CREATE INDEX idx_task_created_by ON project_tasks(created_by_user_id);

INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Refactor database interface');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Final performance benchmark');

ALTER TABLE organizations ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;

CREATE INDEX idx_org_fiscal ON organizations(fiscal_year_end);

INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Archive migration logs');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Final system integration test');

ALTER TABLE user_profiles ADD COLUMN profile_picture_id INTEGER;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;