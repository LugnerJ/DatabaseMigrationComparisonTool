DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_worked INTEGER,
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;

GRANT SELECT ON employees TO service_user;
GRANT SELECT ON projects TO service_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000);

INSERT INTO employees (dept_id, first_name, last_name, email, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000, 'active');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, 'active');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 65000, 'active');

INSERT INTO projects (title, description, start_date, deadline, budget_allocated) VALUES ('Database Migration', 'Migrate old data to Postgres', '2023-01-01', '2024-01-01', 50000);
INSERT INTO projects (title, description, start_date, deadline, budget_allocated) VALUES ('Web Redesign', 'Overhaul website UI', '2023-06-01', '2024-06-01', 75000);

INSERT INTO project_tasks (project_id, title, priority, is_completed) VALUES (1, 'Setup Schema', 1, TRUE);
INSERT INTO project_tasks (project_id, title, priority, is_completed) VALUES (1, 'Data Import', 2, FALSE);
INSERT INTO project_tasks (project_id, title, priority, is_completed) VALUES (2, 'Draft UI', 1, FALSE);

INSERT INTO project_assignments (emp_id, task_id, hours_worked, role_description) VALUES (1, 1, 40, 'Lead Architect');
INSERT INTO project_assignments (emp_id, task_id, hours_worked, role_description) VALUES (2, 2, 20, 'Developer');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN country TEXT;
ALTER TABLE employees ADD COLUMN city TEXT;
ALTER TABLE employees ADD COLUMN zip_code TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE employees ADD COLUMN gender TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN status TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN feedback TEXT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN department_owner INTEGER;
ALTER TABLE departments ADD COLUMN department_code TEXT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN internal_phone TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN;
ALTER TABLE departments ADD COLUMN accounting_code TEXT;
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN end_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;