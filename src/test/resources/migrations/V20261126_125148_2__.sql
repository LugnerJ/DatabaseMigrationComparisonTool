DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    hired_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
GRANT developer_role TO intern_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Analytics', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building A', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building D', 750000.00);

INSERT INTO users (username, email, department_id, role_name, hired_date) VALUES ('alice_dev', 'alice@company.com', 1, 'Developer', '2022-01-15');
INSERT INTO users (username, email, department_id, role_name, hired_date) VALUES ('bob_analyst', 'bob@company.com', 2, 'Analyst', '2021-06-01');
INSERT INTO users (username, email, department_id, role_name, hired_date) VALUES ('charlie_ops', 'charlie@company.com', 3, 'Manager', '2020-11-20');
INSERT INTO users (username, email, department_id, role_name, hired_date) VALUES ('dave_intern', 'dave@company.com', 1, 'Intern', '2023-05-10');
INSERT INTO users (username, email, department_id, role_name, hired_date) VALUES ('eve_research', 'eve@company.com', 5, 'Scientist', '2019-03-12');

INSERT INTO projects (project_name, manager_id, start_date, end_date, status) VALUES ('Cloud Migration', 3, '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_name, manager_id, start_date, end_date, status) VALUES ('Data Pipeline', 3, '2023-02-01', '2023-08-30', 'Planning');
INSERT INTO projects (project_name, manager_id, start_date, end_date, status) VALUES ('AI Research', 3, '2023-03-01', '2024-03-01', 'Active');
INSERT INTO projects (project_name, manager_id, start_date, end_date, status) VALUES ('Security Audit', 3, '2023-04-01', '2023-06-01', 'Completed');
INSERT INTO projects (project_name, manager_id, start_date, end_date, status) VALUES ('Web Redesign', 3, '2023-05-01', '2023-11-01', 'Active');

INSERT INTO tasks (project_id, assigned_to, title, description, priority, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 'Define tables and relations', 1, 20);
INSERT INTO tasks (project_id, assigned_to, title, description, priority, estimated_hours) VALUES (1, 4, 'Write Documentation', 'Write user manual for migration', 2, 40);
INSERT INTO tasks (project_id, assigned_to, title, description, priority, estimated_hours) VALUES (2, 2, 'Data Cleaning', 'Format raw logs', 1, 30);
INSERT INTO tasks (project_id, assigned_to, title, description, priority, estimated_hours) VALUES (3, 5, 'Literature Review', 'Research recent papers', 3, 100);
INSERT INTO tasks (project_id, assigned_to, title, description, priority, estimated_hours) VALUES (5, 1, 'Fix UI bugs', 'Resolve rendering issues on mobile', 2, 15);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting schema work.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 4, 'Ready to assist.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Need more samples.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 5, 'Review completed.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 1, 'Fixed most of them.');

INSERT INTO project_assignments (project_id, user_id, role_description, assignment_date) VALUES (1, 1, 'Lead Developer', '2023-01-01');
INSERT INTO project_assignments (project_id, user_id, role_description, assignment_date) VALUES (1, 4, 'Junior Assistant', '2023-01-01');
INSERT INTO project_assignments (project_id, user_id, role_description, assignment_date) VALUES (2, 2, 'Lead Analyst', '2023-02-01');
INSERT INTO project_assignments (project_id, user_id, role_description, assignment_date) VALUES (3, 5, 'Researcher', '2023-03-01');
INSERT INTO project_assignments (project_id, user_id, role_description, assignment_date) VALUES (5, 1, 'Frontend Dev', '2023-05-01');

INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('users', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('task_comments', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, changed_by) VALUES ('project_assignments', 'INSERT', 'admin');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);