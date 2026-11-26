DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Chicago', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'San Francisco', 300000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Austin', 150000);
INSERT INTO departments (name, location, budget) VALUES ('IT', 'Seattle', 400000);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 72000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('David', 'Wilson', 'david@company.com', 3, '2022-07-19', 65000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 5, '2023-01-10', 80000);

INSERT INTO projects (title, status, priority, start_date, manager_id) VALUES ('Cloud Migration', 'In Progress', 1, '2024-01-01', 1);
INSERT INTO projects (title, status, priority, start_date, manager_id) VALUES ('Global Launch', 'Planned', 2, '2024-05-01', 3);
INSERT INTO projects (title, status, priority, start_date, manager_id) VALUES ('Security Audit', 'Completed', 3, '2023-06-01', 1);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Refactor Auth', 'Move to OAuth2', 2, '2024-02-15');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Load Balancer', 'Set up HA proxy', 5, '2024-03-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (2, 'Campaign Setup', 'Facebook ads', 3, '2024-06-01');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Make sure to test edge cases.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Will do, working on it now.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 5, 'Blocked by infrastructure team.');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 5, 'DevOps');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);