DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS application_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier TEXT UNIQUE
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    dept_code VARCHAR(10)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    password_hash TEXT DEFAULT 'iAmAHighlySecure!Password!1',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_assignment TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE application_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_performed TEXT,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(10)
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO organizations (org_name, tax_identifier) VALUES ('Acme Corp', 'TAX-12345');
INSERT INTO organizations (org_name, tax_identifier) VALUES ('Globex', 'TAX-67890');

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');

INSERT INTO projects (org_id, project_name, budget) VALUES (1, 'Internal Portal', 50000.00);
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 1, 'Manager');

INSERT INTO project_tasks (project_id, task_title, status_code) VALUES (1, 'Setup DB', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_title, status_code) VALUES (1, 'Migrate Data', 'IN_PROGRESS');

INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (1, 'Login', 'INFO');
INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (2, 'Write Task', 'INFO');

ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE organization_departments ADD COLUMN location TEXT;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;

UPDATE users SET is_verified = TRUE WHERE username = 'admin_user';
UPDATE projects SET description = 'Main project for Acme Corp' WHERE project_name = 'Internal Portal';

INSERT INTO organization_departments (org_id, dept_name, dept_code, location) VALUES (1, 'Engineering', 'ENG', 'Building A');
INSERT INTO organization_departments (org_id, dept_name, dept_code, location) VALUES (1, 'Marketing', 'MKT', 'Building B');

INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (1, 'Update Metadata', 'WARNING');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code) 
SELECT project_id, 'Audit logs', 2, 'TODO' FROM projects WHERE project_name = 'Internal Portal';

INSERT INTO application_logs (action_performed, severity_level) VALUES ('System initialization', 'NOTICE');

INSERT INTO project_members (project_id, user_id, role_assignment)
VALUES (1, 2, 'Contributor');

INSERT INTO projects (org_id, project_name, budget) VALUES (2, 'Global Outreach', 120000.00);

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (2, 'Initial Planning', 1, 'TODO');

UPDATE projects SET budget = budget + 10000.00 WHERE org_id = 1;

INSERT INTO application_logs (user_id, action_performed, severity_level) 
VALUES (1, 'Adjusted project budget', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (1, 'Cleanup', 3, 'PENDING');

INSERT INTO organization_departments (org_id, dept_name, dept_code, location)
VALUES (2, 'Operations', 'OPS', 'Global HQ');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('Migration complete', 'INFO');

INSERT INTO users (username, email, is_verified) VALUES ('guest_user', 'guest@example.com', FALSE);

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Guest', 'Account');

INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (3, 'Self Registration', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (2, 'Resource Allocation', 2, 'TODO');

UPDATE projects SET description = 'Expanded initiative' WHERE project_name = 'Global Outreach';

INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (1, 'Edit Project Description', 'INFO');

INSERT INTO organization_departments (org_id, dept_name, dept_code, location)
VALUES (1, 'HR', 'HRM', 'Building C');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (1, 'HR Policy Review', 2, 'TODO');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('Routine maintenance', 'INFO');

INSERT INTO projects (org_id, project_name, budget) VALUES (1, 'Archiving', 5000.00);

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (3, 'File indexing', 1, 'IN_PROGRESS');

INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (2, 'Index files', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (3, 'Verify Hash', 2, 'TODO');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('System Health Check', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (2, 'Meeting Scheduling', 1, 'TODO');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('System Shutdown', 'NOTICE');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('System Restart', 'NOTICE');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (3, 'Final Validation', 3, 'PENDING');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('Maintenance completed', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (1, 'Deployment Prep', 1, 'TODO');

INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (1, 'Deployment Check', 'INFO');

INSERT INTO projects (org_id, project_name, budget) VALUES (2, 'Market Analysis', 25000.00);

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (4, 'Survey Data', 1, 'TODO');

INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (2, 'Data Collection', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (4, 'Report Generation', 2, 'TODO');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('End of cycle', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (1, 'Post-deployment cleanup', 3, 'TODO');

INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (1, 'Archive Logs', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (2, 'Risk Assessment', 1, 'TODO');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('Security scan', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (4, 'Client Briefing', 2, 'TODO');

INSERT INTO application_logs (user_id, action_performed, severity_level) VALUES (2, 'Email Client', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (3, 'Archiving Complete', 1, 'COMPLETED');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('Daily batch job', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, status_code)
VALUES (1, 'Cleanup Temp Files', 2, 'COMPLETED');

INSERT INTO application_logs (action_performed, severity_level) VALUES ('Batch Job End', 'INFO');