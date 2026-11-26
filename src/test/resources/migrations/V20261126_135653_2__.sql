DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS guest_reader;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    full_name TEXT,
    bio TEXT,
    timezone TEXT DEFAULT 'UTC'
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    manager_id INTEGER REFERENCES system_users(user_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    status TEXT,
    assigned_user_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type TEXT,
    table_name TEXT,
    record_id INTEGER,
    performed_by TEXT,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO guest_reader;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@enterprise.local');
INSERT INTO company_departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('HR', 100000.00);
INSERT INTO projects (project_name, dept_id, priority) VALUES ('Cloud Migration', 1, 1);
INSERT INTO projects (project_name, dept_id, priority) VALUES ('New Website', 2, 2);
INSERT INTO projects (project_name, dept_id, priority) VALUES ('Onboarding Portal', 3, 3);
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Initialize Database', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Migrate Schemas', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (2, 'Design Mockups', 'PENDING');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (3, 'Employee Database Integration', 'PENDING');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial migration completed.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Starting schema migration tomorrow.');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'system_users', 1, 'system');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 2, 'admin_user');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 3, 'admin_user');

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN phone_number TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN head_office_location TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level TEXT;

UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE projects SET progress_percentage = 100 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 0 WHERE project_id = 3;
UPDATE company_departments SET floor_number = 5, head_office_location = 'Building A' WHERE dept_id = 1;
UPDATE company_departments SET floor_number = 2, head_office_location = 'Building B' WHERE dept_id = 2;
UPDATE company_departments SET floor_number = 1, head_office_location = 'Building C' WHERE dept_id = 3;

INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, severity_level) VALUES ('UPDATE', 'projects', 1, 'admin_user', 'INFO');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, severity_level) VALUES ('UPDATE', 'projects', 2, 'admin_user', 'INFO');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, severity_level) VALUES ('UPDATE', 'projects', 3, 'admin_user', 'INFO');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, severity_level) VALUES ('UPDATE', 'company_departments', 1, 'admin_user', 'DEBUG');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, severity_level) VALUES ('UPDATE', 'company_departments', 2, 'admin_user', 'DEBUG');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, severity_level) VALUES ('UPDATE', 'company_departments', 3, 'admin_user', 'DEBUG');