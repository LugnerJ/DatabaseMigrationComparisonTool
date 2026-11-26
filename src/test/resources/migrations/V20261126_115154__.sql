DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS dev_user;
CREATE ROLE admin_role;
CREATE ROLE analyst_role;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT admin_role TO dev_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20),
    owner_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    progress_percentage INTEGER
);
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 200000, 'London');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'Human Resources', 100000, 'Paris');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 1, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 65000, 2, 'Designer');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, owner_id) VALUES (5001, 'Alpha', '2023-01-01', '2023-12-31', 1, 'In Progress', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status, owner_id) VALUES (5002, 'Beta', '2023-06-01', '2024-06-01', 2, 'Planning', 103);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, progress_percentage) VALUES (9001, 5001, 'Setup Env', 'Initialize servers', 102, '2023-02-01', 100);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, progress_percentage) VALUES (9002, 5001, 'Develop API', 'Build REST endpoints', 102, '2023-05-01', 50);
GRANT SELECT, INSERT, UPDATE ON departments TO admin_role;
GRANT SELECT, INSERT, UPDATE ON employees TO admin_role;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments RENAME COLUMN internal_code TO code_name;
ALTER TABLE employees RENAME COLUMN middle_name TO legal_name;
ALTER TABLE projects RENAME COLUMN budget_limit TO spending_cap;
ALTER TABLE project_tasks RENAME COLUMN progress_percentage TO completion_rate;
ALTER TABLE project_members RENAME COLUMN role_description TO task_responsibility;
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(300);
ALTER TABLE project_members ALTER COLUMN task_responsibility TYPE TEXT;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN due_date SET DEFAULT '2025-01-01';
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO admin_role;
GRANT ALL PRIVILEGES ON TABLE departments TO admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_role;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_role;
GRANT ALL PRIVILEGES ON TABLE project_members TO admin_role;
REVOKE ALL PRIVILEGES ON TABLE employees FROM analyst_role;
GRANT SELECT ON TABLE employees TO analyst_role;
GRANT SELECT ON TABLE projects TO analyst_role;
GRANT SELECT ON TABLE project_tasks TO analyst_role;