DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS worker_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE worker_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name TEXT NOT NULL,
    founded_date DATE,
    industry TEXT,
    tax_id TEXT UNIQUE
);

CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    floor_level INT,
    building_code TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES company_departments(dept_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_name TEXT,
    role_description TEXT,
    hours_allocated INT,
    is_lead BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    completed BOOLEAN,
    estimated_effort INT,
    actual_effort INT,
    assigned_to TEXT,
    priority_level TEXT,
    notes TEXT,
    category TEXT,
    dependency_task_id INT
);

CREATE TABLE users_auth (
    user_id INT PRIMARY KEY,
    username TEXT UNIQUE,
    email TEXT UNIQUE,
    created_at TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN,
    failed_attempts INT,
    account_locked BOOLEAN
);

GRANT SELECT, INSERT, UPDATE ON companies TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON companies TO developer_role;
GRANT SELECT ON company_departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_tasks TO worker_user;

INSERT INTO companies (company_id, name, founded_date, industry, tax_id) VALUES (1, 'TechCorp', '2010-01-01', 'Software', 'TC-9988');
INSERT INTO companies (company_id, name, founded_date, industry, tax_id) VALUES (2, 'DataSystems', '2015-05-20', 'Analytics', 'DS-1122');
INSERT INTO company_departments (dept_id, company_id, dept_name, budget, floor_level, building_code) VALUES (101, 1, 'R&D', 500000.00, 5, 'B-A1');
INSERT INTO company_departments (dept_id, company_id, dept_name, budget, floor_level, building_code) VALUES (102, 1, 'Sales', 200000.00, 2, 'B-A1');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority) VALUES (1001, 101, 'Alpha', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, status, priority) VALUES (1002, 101, 'Beta', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, completed, estimated_effort, actual_effort, assigned_to, priority_level, notes, category, dependency_task_id) VALUES (5001, 1001, 'Setup DB', '2023-02-01', true, 10, 8, 'admin', 'High', 'Initial setup', 'Dev', NULL);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, completed, estimated_effort, actual_effort, assigned_to, priority_level, notes, category, dependency_task_id) VALUES (5002, 1001, 'API Auth', '2023-03-01', false, 20, 0, 'admin', 'Medium', 'Secure tokens', 'Dev', 5001);
INSERT INTO project_tasks (task_id, project_id, task_description, due_date, completed, estimated_effort, actual_effort, assigned_to, priority_level, notes, category, dependency_task_id) VALUES (5003, 1002, 'UI Mockups', '2023-07-01', false, 15, 0, 'dev_user', 'High', 'Design phase', 'Design', NULL);
INSERT INTO project_members (member_id, project_id, user_name, role_description, hours_allocated, is_lead) VALUES (9001, 1001, 'alice', 'Lead', 40, true);
INSERT INTO project_members (member_id, project_id, user_name, role_description, hours_allocated, is_lead) VALUES (9002, 1001, 'bob', 'Support', 20, false);
INSERT INTO users_auth (user_id, username, email, created_at, last_login, is_active, failed_attempts, account_locked) VALUES (1, 'admin', 'admin@techcorp.com', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true, 0, false);
INSERT INTO users_auth (user_id, username, email, created_at, last_login, is_active, failed_attempts, account_locked) VALUES (2, 'dev_user', 'dev@techcorp.com', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true, 0, false);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by TEXT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE companies ADD COLUMN website TEXT;
ALTER TABLE companies ADD COLUMN region TEXT;
ALTER TABLE company_departments ADD COLUMN manager_name TEXT;
ALTER TABLE company_departments ADD COLUMN head_count INT;
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN password_reset_token TEXT;
ALTER TABLE users_auth ADD COLUMN authentication_method TEXT;
ALTER TABLE users_auth ADD COLUMN force_password_change BOOLEAN DEFAULT false;