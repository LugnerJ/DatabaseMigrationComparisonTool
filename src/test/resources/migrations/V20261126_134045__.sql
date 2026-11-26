DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours DECIMAL(10, 2),
    actual_hours DECIMAL(10, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(50),
    hours_worked DECIMAL(10, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN region VARCHAR(50);

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG001');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (2, 'Marketing', 'Building B', 200000.00, 'MKT001');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 90000.00, 1, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, manager_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-20', 60000.00, 1, 'Developer', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, priority_level, client_name) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 150000.00, 1, 'Global Corp');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, severity_level, completion_percentage) VALUES (500, 1, 'Set up AWS environment', 102, '2023-02-01', 40.00, 35.00, 'High', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_in_project, hours_worked, cost_center, region) VALUES (900, 1, 102, 'Lead Developer', 35.00, 'CC-100', 'North America');

UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE employees SET salary = 95000.00 WHERE emp_id = 101;
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE tasks SET completion_percentage = 100 WHERE task_id = 500;
UPDATE project_assignments SET hours_worked = 40.00 WHERE assignment_id = 900;

ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'Human Resources', 'Building C', 150000.00, 'HR001');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 55000.00, 3, 'HR Specialist');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, priority_level, client_name) VALUES (2, 'Internal Audit', '2023-06-01', '2023-09-01', 'Planning', 50000.00, 2, 'Internal');
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, severity_level, completion_percentage) VALUES (501, 2, 'Gather documents', 103, '2023-07-01', 20.00, 5.00, 'Low', 25);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_in_project, hours_worked, cost_center, region) VALUES (901, 2, 103, 'Auditor', 5.00, 'CC-300', 'Europe');