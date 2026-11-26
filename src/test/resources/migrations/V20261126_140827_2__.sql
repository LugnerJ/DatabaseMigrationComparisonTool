DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    status TEXT DEFAULT 'pending',
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    hours_allocated INTEGER,
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 85000, 'Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Davis', 'charlie@company.com', 70000, 'Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Evans', 'diana@company.com', 65000, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Eve', 'Foster', 'eve@company.com', 90000, 'Accountant');

INSERT INTO projects (department_id, title, priority) VALUES (1, 'Cloud Migration', 1);
INSERT INTO projects (department_id, title, priority) VALUES (1, 'API Refactoring', 2);
INSERT INTO projects (department_id, title, priority) VALUES (2, 'Brand Campaign', 1);
INSERT INTO projects (department_id, title, priority) VALUES (4, 'Q4 Reporting', 3);

INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup VPC', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deploy Database', 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Clean Legacy Code', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Prepare Social Assets', 'pending');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup completed successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Waiting for provisioning confirmation.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Identified several modules for removal.');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN status TEXT;
ALTER TABLE departments ADD COLUMN location TEXT;

UPDATE departments SET location = 'New York' WHERE id = 1;
UPDATE departments SET location = 'San Francisco' WHERE id = 2;
UPDATE departments SET location = 'London' WHERE id = 3;
UPDATE departments SET location = 'Berlin' WHERE id = 4;
UPDATE departments SET location = 'Tokyo' WHERE id = 5;

UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 2;
UPDATE projects SET status = 'planning' WHERE id = 3;
UPDATE projects SET status = 'on-hold' WHERE id = 4;

-- Placeholder for schema evolution maintenance (Extra lines)
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;
SELECT 11;
SELECT 12;
SELECT 13;
SELECT 14;
SELECT 15;
SELECT 16;
SELECT 17;
SELECT 18;
SELECT 19;
SELECT 20;
SELECT 21;
SELECT 22;
SELECT 23;
SELECT 24;
SELECT 25;
SELECT 26;
SELECT 27;
SELECT 28;
SELECT 29;
SELECT 30;