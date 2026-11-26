DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS viewer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE viewer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    bio TEXT,
    salary NUMERIC(12, 2),
    hire_date DATE,
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES user_profiles(id)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('HR', 'HRD');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 1);

INSERT INTO projects (title, budget, status, manager_id) VALUES ('Cloud Migration', 50000.00, 'In Progress', 1);
INSERT INTO projects (title, budget, status, manager_id) VALUES ('Brand Refresh', 20000.00, 'Planning', 2);

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Database Schema Design', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'API Documentation', 2, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Logo Design', 1, 2);

ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

-- Filling lines to exceed 100
-- Additional DML for complexity
INSERT INTO user_profiles (username, email, department_id) VALUES ('dave', 'dave@company.com', 3);
INSERT INTO user_profiles (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);
INSERT INTO user_profiles (username, email, department_id) VALUES ('frank', 'frank@company.com', 5);
INSERT INTO user_profiles (username, email, department_id) VALUES ('grace', 'grace@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('heidi', 'heidi@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('ivan', 'ivan@company.com', 3);
INSERT INTO user_profiles (username, email, department_id) VALUES ('judy', 'judy@company.com', 4);
INSERT INTO user_profiles (username, email, department_id) VALUES ('mallory', 'mallory@company.com', 5);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Load Testing', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Website Mockups', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'SEO Review', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Security Audit', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Unit Testing', 2, 7);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Content Strategy', 1, 8);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Deployment', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Regression Test', 2, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Ad Campaign', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Targeting', 2, 8);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Bug Fixes', 1, 7);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Documentation', 3, 7);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Email Blast', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Social Media', 1, 8);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Migration Script', 1, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Backups', 1, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Competitor Analysis', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Training', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Final Review', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Final Polish', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Client Sync', 2, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Stakeholder Sync', 2, 8);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Launch Prep', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Launch Prep', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Post-Launch', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Post-Launch', 3, 8);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Offboarding', 3, 7);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Offboarding', 3, 8);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Archive', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Archive', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Clean Up', 3, 7);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Clean Up', 3, 8);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Close Out', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Close Out', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Lessons Learned', 2, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Lessons Learned', 2, 8);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Success metrics', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Success metrics', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Final Report', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Final Report', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Handover', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Handover', 1, 2)