DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    hours_allocated NUMERIC(5, 2)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000.00, '2019-11-10');

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('System Migration', '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Adoption', '2024-02-01', '2024-08-01', 'planned');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Database Schema Design', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'User Authentication Module', 2, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Security Audit', 1, 1);

INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 40.00);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Backend Developer', 40.00);
INSERT INTO project_assignments (emp_id, project_id, role_description, hours_allocated) VALUES (1, 2, 'Project Manager', 20.00);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE employees RENAME COLUMN hire_date TO joined_date;
ALTER TABLE projects RENAME COLUMN status TO project_status;
ALTER TABLE project_tasks RENAME COLUMN priority TO task_priority;
ALTER TABLE departments RENAME COLUMN office_location TO location;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_role;

SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM projects WHERE project_status = 'active';
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM project_tasks WHERE task_priority = 1;
SELECT * FROM project_assignments WHERE hours_allocated > 30;
SELECT * FROM employees E JOIN departments D ON E.dept_id = D.dept_id;
SELECT COUNT(*) FROM employees;
SELECT SUM(budget) FROM departments;
SELECT AVG(salary) FROM employees;
SELECT MAX(salary) FROM employees;
SELECT MIN(salary) FROM employees;
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects OFFSET 5;
SELECT * FROM departments WHERE dept_name LIKE 'Eng%';
SELECT * FROM employees WHERE email IS NOT NULL;
SELECT * FROM project_tasks WHERE estimated_hours IS NULL;
SELECT * FROM projects WHERE start_date > '2023-01-01';
SELECT * FROM employees WHERE joined_date BETWEEN '2020-01-01' AND '2022-12-31';
SELECT * FROM projects WHERE project_status IN ('active', 'planned');
SELECT DISTINCT dept_id FROM employees;
SELECT first_name || ' ' || last_name AS full_name FROM employees;
SELECT dept_id, COUNT(*) FROM employees GROUP BY dept_id;
SELECT dept_id, SUM(salary) FROM employees GROUP BY dept_id HAVING SUM(salary) > 100000;
SELECT * FROM project_tasks ORDER BY task_priority ASC;
SELECT * FROM employees ORDER BY salary DESC;
SELECT * FROM projects ORDER BY start_date DESC;
SELECT * FROM departments ORDER BY dept_name ASC;
SELECT * FROM project_assignments ORDER BY assignment_id ASC;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET project_status = 'completed' WHERE end_date < CURRENT_DATE;
UPDATE departments SET budget = budget * 1.10 WHERE dept_name = 'Engineering';
DELETE FROM project_tasks WHERE task_priority = 3;
DELETE FROM project_assignments WHERE hours_allocated = 0;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM project_assignments;