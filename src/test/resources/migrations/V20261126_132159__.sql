DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_bot;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    billing_email VARCHAR(255),
    tax_id VARCHAR(50),
    headquarters_city VARCHAR(100),
    max_users INT DEFAULT 100
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    preferences JSON,
    login_count INT DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    organization_id INT REFERENCES organizations(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    budget NUMERIC(15, 2),
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_user_id INT REFERENCES user_profiles(id),
    task_name VARCHAR(255),
    task_details TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INT,
    performed_by VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_bot WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO service_app;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT INSERT ON audit_logs TO service_app;

GRANT SELECT ON organizations TO auditor_bot;
GRANT SELECT ON user_profiles TO auditor_bot;
GRANT SELECT ON projects TO auditor_bot;
GRANT SELECT ON project_members TO auditor_bot;
GRANT SELECT ON project_tasks TO auditor_bot;
GRANT SELECT ON audit_logs TO auditor_bot;

INSERT INTO organizations (name, billing_email, headquarters_city) VALUES ('Global Tech', 'billing@globaltech.com', 'Berlin');
INSERT INTO organizations (name, billing_email, headquarters_city) VALUES ('Creative Solutions', 'admin@creative.co', 'London');
INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@tech.com', 'System Administrator');
INSERT INTO user_profiles (username, email, bio) VALUES ('dev_one', 'dev1@tech.com', 'Senior Developer');
INSERT INTO projects (organization_id, title, budget) VALUES (1, 'Cloud Migration', 50000.00);
INSERT INTO projects (organization_id, title, budget) VALUES (2, 'Design System', 12000.50);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 2, 'Setup Infrastructure', 40);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (1, 2, 'Migrate Databases', 80);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, estimated_hours) VALUES (2, 1, 'Initial Wireframes', 20);
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin_user');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 2, 'admin_user');

ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE audit_logs ADD COLUMN severity_level INT DEFAULT 1;
ALTER TABLE organizations ADD COLUMN metadata_data TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE organizations ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN profile_pic_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_members ADD COLUMN clearance_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE organizations ADD COLUMN founded_year INT;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN sprint_duration_days INT DEFAULT 14;
ALTER TABLE project_members ADD COLUMN last_activity_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE organizations ADD COLUMN industry_sector VARCHAR(100);