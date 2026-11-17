DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_reader;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_flag INTEGER DEFAULT 0,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    priority VARCHAR(20),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_reader;

INSERT INTO users_profiles (username, email, role_name, department_code) VALUES ('admin_root', 'admin@sys.local', 'superuser', 'HR');
INSERT INTO projects (project_name, budget, start_date, status_flag) VALUES ('Infrastructure Upgrade', 50000.00, '2023-01-01', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Initial Setup', 'Initialize server environment', 'HIGH');

INSERT INTO users_profiles (username, email, role_name, department_code) VALUES ('dev_one', 'dev1@sys.local', 'developer', 'ENG');
INSERT INTO users_profiles (username, email, role_name, department_code) VALUES ('dev_two', 'dev2@sys.local', 'developer', 'ENG');
INSERT INTO users_profiles (username, email, role_name, department_code) VALUES ('qa_one', 'qa1@sys.local', 'tester', 'QA');
INSERT INTO users_profiles (username, email, role_name, department_code) VALUES ('pm_one', 'pm1@sys.local', 'manager', 'MGMT');

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'DB Schema Migration', 'Execute initial DDL', 'CRITICAL');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'User Management', 'Implement CRUD logic', 'MEDIUM');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Performance Tuning', 'Optimize indices', 'LOW');

INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (1, 2, 80);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Starting phase one.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Migration started successfully.');

ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(10) DEFAULT '1.0';
ALTER TABLE tasks ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE tasks ADD COLUMN audit_log_ref UUID;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN employee_id SERIAL;
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN profile_summary TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;

INSERT INTO projects (project_name, budget, start_date, status_flag, client_name, region_code) VALUES ('Global Expansion', 999999.99, '2024-01-01', 1, 'Acme Corp', 'EU');
INSERT INTO projects (project_name, budget, start_date, status_flag, client_name, region_code) VALUES ('Cloud Migration', 150000.00, '2024-02-15', 0, 'Beta Inc', 'NA');
INSERT INTO projects (project_name, budget, start_date, status_flag, client_name, region_code) VALUES ('Security Audit', 75000.00, '2024-03-01', 0, 'Gamma Ltd', 'ASIA');
INSERT INTO projects (project_name, budget, start_date, status_flag, client_name, region_code) VALUES ('Legacy Cleanup', 25000.00, '2024-04-10', 0, 'Delta LLC', 'EU');

INSERT INTO tasks (project_id, title, description, priority, severity_score) VALUES (2, 'Networking', 'Configure VPC', 'HIGH', 8);
INSERT INTO tasks (project_id, title, description, priority, severity_score) VALUES (2, 'IAM Roles', 'Set up policies', 'HIGH', 9);
INSERT INTO tasks (project_id, title, description, priority, severity_score) VALUES (3, 'Penetration Test', 'Run automated scans', 'CRITICAL', 10);
INSERT INTO tasks (project_id, title, description, priority, severity_score) VALUES (3, 'Patch Management', 'Update OS libraries', 'HIGH', 7);
INSERT INTO tasks (project_id, title, description, priority, severity_score) VALUES (4, 'Code Refactor', 'Remove dead code', 'LOW', 2);
INSERT INTO tasks (project_id, title, description, priority, severity_score) VALUES (4, 'Unit Testing', 'Increase coverage', 'MEDIUM', 5);

INSERT INTO project_assignments (project_id, user_id, hours_allocated, role_description) VALUES (2, 3, 120, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, hours_allocated, role_description) VALUES (3, 4, 60, 'Security Lead');
INSERT INTO project_assignments (project_id, user_id, hours_allocated, role_description) VALUES (4, 1, 30, 'Technical Oversight');

INSERT INTO task_comments (task_id, user_id, comment_body, is_internal) VALUES (4, 3, 'Audit passed with minor warnings.', TRUE);
INSERT INTO task_comments (task_id, user_id, comment_body, is_internal) VALUES (5, 4, 'Refactoring progress is slow.', FALSE);
INSERT INTO task_comments (task_id, user_id, comment_body, is_internal) VALUES (6, 2, 'Need more test cases.', FALSE);