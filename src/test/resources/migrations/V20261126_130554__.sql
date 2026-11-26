DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    role_in_task VARCHAR(100)
);

CREATE TABLE organization_metadata (
    meta_key VARCHAR(100) PRIMARY KEY,
    meta_value VARCHAR(500),
    last_updated TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'HR', 150000.00, 'Chicago');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (4, 'Finance', 300000.00, 'Boston');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (5, 'Sales', 400000.00, 'Seattle');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 'Lead Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000.00, 'DevOps Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 70000.00, 'Marketing Specialist');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (104, 4, 'Diana', 'Prince', 'diana@company.com', '2022-05-05', 92000.00, 'Financial Analyst');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (105, 5, 'Evan', 'Wright', 'evan@company.com', '2023-01-12', 75000.00, 'Sales Representative');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level) VALUES (501, 'Migration Alpha', '2023-06-01', '2023-12-31', 100000.00, 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level) VALUES (502, 'Brand Overhaul', '2024-01-01', '2024-06-01', 50000.00, 'Planned', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, priority_level) VALUES (503, 'Global Expansion', '2024-02-01', '2024-12-01', 200000.00, 'Planned', 1);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, task_status, due_date) VALUES (1001, 501, 'Database Schema Design', 40, 35, 'Completed', '2023-07-01');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, task_status, due_date) VALUES (1002, 501, 'Data Migration Scripting', 80, 0, 'In Progress', '2023-11-01');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, task_status, due_date) VALUES (1003, 502, 'Logo Design', 20, 0, 'Pending', '2024-02-15');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_in_task) VALUES (9001, 101, 1001, '2023-06-02', 'Architect');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_in_task) VALUES (9002, 102, 1002, '2023-08-01', 'Lead Scripting');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_in_task) VALUES (9003, 103, 1003, '2024-01-10', 'Consultant');

INSERT INTO organization_metadata (meta_key, meta_value, last_updated) VALUES ('company_name', 'Tech Solutions Inc', CURRENT_TIMESTAMP);
INSERT INTO organization_metadata (meta_key, meta_value, last_updated) VALUES ('fiscal_year_start', '01-01', CURRENT_TIMESTAMP);
INSERT INTO organization_metadata (meta_key, meta_value, last_updated) VALUES ('region', 'North America', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'J' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'K' WHERE emp_id = 103;

UPDATE projects SET project_manager_id = 101 WHERE project_id = 501;
UPDATE projects SET project_manager_id = 103 WHERE project_id = 502;
UPDATE projects SET project_manager_id = 105 WHERE project_id = 503;

UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'FIN' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'SAL' WHERE dept_id = 5;

UPDATE project_tasks SET priority_label = 'High' WHERE task_id = 1001;
UPDATE project_tasks SET priority_label = 'Medium' WHERE task_id = 1002;
UPDATE project_tasks SET priority_label = 'Low' WHERE task_id = 1003;