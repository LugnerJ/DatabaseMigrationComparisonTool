DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    role_name TEXT
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    first_name TEXT,
    last_name TEXT,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON departments TO service_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);

INSERT INTO users (username, email, role_name) VALUES ('alice', 'alice@company.com', 'admin');
INSERT INTO users (username, email, role_name) VALUES ('bob', 'bob@company.com', 'user');
INSERT INTO users (username, email, role_name) VALUES ('charlie', 'charlie@company.com', 'user');
INSERT INTO users (username, email, role_name) VALUES ('david', 'david@company.com', 'analyst');
INSERT INTO users (username, email, role_name) VALUES ('eve', 'eve@company.com', 'manager');

INSERT INTO employee_profiles (user_id, first_name, last_name, department_id) VALUES (1, 'Alice', 'Smith', 1);
INSERT INTO employee_profiles (user_id, first_name, last_name, department_id) VALUES (2, 'Bob', 'Jones', 2);
INSERT INTO employee_profiles (user_id, first_name, last_name, department_id) VALUES (3, 'Charlie', 'Brown', 3);
INSERT INTO employee_profiles (user_id, first_name, last_name, department_id) VALUES (4, 'David', 'Wilson', 4);
INSERT INTO employee_profiles (user_id, first_name, last_name, department_id) VALUES (5, 'Eve', 'Davis', 5);

INSERT INTO projects (title, status) VALUES ('Cloud Migration', 'IN_PROGRESS');
INSERT INTO projects (title, status) VALUES ('Q4 Marketing', 'PLANNED');
INSERT INTO projects (title, status) VALUES ('Sales Automation', 'COMPLETED');
INSERT INTO projects (title, status) VALUES ('HR Portal', 'IN_PROGRESS');
INSERT INTO projects (title, status) VALUES ('Budget Review', 'PLANNED');

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Migration', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Ad Campaign', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'CRM Setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Auth integration', 2);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup complete', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Data validation pending', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Reviewing assets', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Need more time', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'OAuth setup done', 5);

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 4);
INSERT INTO project_assignments (project_id, user_id) VALUES (4, 5);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE departments ADD COLUMN location TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employee_profiles ADD COLUMN internal_id TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept TEXT;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;