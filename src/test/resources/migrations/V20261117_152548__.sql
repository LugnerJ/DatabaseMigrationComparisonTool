DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT manager_role TO dev_user_01;
GRANT analyst_role TO dev_user_02;
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (1, 'IT', 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (2, 'HR', 'Building B');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (3, 'Finance', 'Building C');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (4, 'Operations', 'Building D');
INSERT INTO departments (dept_id, dept_name, dept_location) VALUES (5, 'Marketing', 'Building E');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (101, 'Alice', 'Smith', 1, 'alice@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (102, 'Bob', 'Jones', 2, 'bob@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (103, 'Charlie', 'Brown', 1, 'charlie@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (104, 'David', 'Wilson', 3, 'david@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (105, 'Eve', 'Davis', 4, 'eve@corp.com');
INSERT INTO projects (project_id, project_name, manager_id) VALUES (10, 'Migration v1', 101);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (11, 'Security Audit', 103);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (12, 'Cloud Transition', 105);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1001, 10, 'Database Schema Redesign', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1002, 10, 'Data Validation', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1003, 11, 'Log Inspection', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority) VALUES (1004, 12, 'Network Config', 3);
INSERT INTO project_assignments (assignment_id, task_id, emp_id, role_description) VALUES (5001, 1001, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, role_description) VALUES (5002, 1002, 103, 'QA');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, role_description) VALUES (5003, 1003, 101, 'Reviewer');
INSERT INTO project_assignments (assignment_id, task_id, emp_id, role_description) VALUES (5004, 1004, 105, 'Lead');
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_year INTEGER DEFAULT 2024;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 10;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 11;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 12;
UPDATE employees SET salary = 75000 WHERE emp_id = 101;
UPDATE employees SET salary = 65000 WHERE emp_id = 102;
UPDATE employees SET salary = 80000 WHERE emp_id = 103;
UPDATE employees SET salary = 90000 WHERE emp_id = 104;
UPDATE employees SET salary = 70000 WHERE emp_id = 105;
UPDATE departments SET budget_limit = 500000 WHERE dept_id = 1;
UPDATE departments SET budget_limit = 300000 WHERE dept_id = 2;
UPDATE departments SET budget_limit = 700000 WHERE dept_id = 3;
UPDATE departments SET budget_limit = 400000 WHERE dept_id = 4;
UPDATE departments SET budget_limit = 250000 WHERE dept_id = 5;
DELETE FROM project_assignments WHERE assignment_id = 5004;
DELETE FROM project_tasks WHERE task_id = 1004;
DELETE FROM projects WHERE project_id = 12;
DELETE FROM employees WHERE emp_id = 105;
DELETE FROM departments WHERE dept_id = 5;
UPDATE project_tasks SET due_date = '2024-12-31' WHERE task_id = 1001;
UPDATE project_tasks SET due_date = '2024-11-30' WHERE task_id = 1002;
UPDATE project_tasks SET due_date = '2024-10-31' WHERE task_id = 1003;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN dept_name TO label;
ALTER TABLE staff RENAME COLUMN first_name TO given_name;
ALTER TABLE staff RENAME COLUMN last_name TO family_name;
ALTER TABLE project_tasks RENAME COLUMN task_description TO details;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO time_budget;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_function;
ALTER TABLE staff RENAME COLUMN salary TO compensation;
ALTER TABLE departments RENAME COLUMN budget_limit TO spending_cap;
ALTER TABLE staff RENAME COLUMN hire_date TO start_day;
ALTER TABLE projects RENAME COLUMN start_date TO beginning;
ALTER TABLE projects RENAME COLUMN end_date TO completion;
ALTER TABLE project_tasks RENAME COLUMN priority TO urgency;
ALTER TABLE projects RENAME COLUMN manager_id TO lead_id;
ALTER TABLE staff RENAME COLUMN dept_id TO section_id;
ALTER TABLE staff RENAME COLUMN active TO is_employed;
ALTER TABLE project_tasks RENAME COLUMN project_id TO parent_id;
ALTER TABLE project_assignments RENAME COLUMN task_id TO job_id;
ALTER TABLE project_assignments RENAME COLUMN emp_id TO worker_id;
ALTER TABLE staff ALTER COLUMN given_name SET NOT NULL;
ALTER TABLE staff ALTER COLUMN family_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN label SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN details SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN job_function SET NOT NULL;
ALTER TABLE staff ADD COLUMN office_number INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN code VARCHAR(10) DEFAULT 'UNK';
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;