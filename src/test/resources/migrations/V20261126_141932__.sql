DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT analyst_role TO analyst_user;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('HR', 'HRM');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Dev');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000, 'Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 75000, 'Manager');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'David', 'Wilson', 'david@company.com', '2022-05-05', 70000, 'Rep');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Eve', 'Davis', 'eve@company.com', '2018-08-12', 65000, 'Coordinator');

INSERT INTO projects (dept_id, project_name, start_date, budget, status) VALUES (1, 'Cloud Migration', '2023-01-01', 500000, 'active');
INSERT INTO projects (dept_id, project_name, start_date, budget, status) VALUES (2, 'Brand Redesign', '2023-02-01', 150000, 'active');
INSERT INTO projects (dept_id, project_name, start_date, budget, status) VALUES (3, 'Q4 Sales Drive', '2023-10-01', 250000, 'planned');

INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 1, 'Setup AWS', 'Infrastructure setup', 1, '2023-06-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 2, 'Migrate DB', 'Database migration', 2, '2023-07-01');
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (2, 3, 'Design Logo', 'Rebranding process', 1, '2023-08-01');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started working on VPC');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Need more access');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Backup prepared');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Approved initial draft');

INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 'Architect', 160);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (1, 2, 'Engineer', 120);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated) VALUES (2, 3, 'Coordinator', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(10) DEFAULT 'public';
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN emp_id TO id;
ALTER TABLE departments RENAME COLUMN dept_id TO id;
ALTER TABLE projects RENAME COLUMN project_id TO id;
ALTER TABLE tasks RENAME COLUMN task_id TO id;
ALTER TABLE task_comments RENAME COLUMN comment_id TO id;
ALTER TABLE project_assignments RENAME COLUMN assignment_id TO id;