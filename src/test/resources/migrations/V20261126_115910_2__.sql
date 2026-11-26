DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours NUMERIC(5, 2),
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO manager_role;
GRANT INSERT, UPDATE ON tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Austin', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Finance', 'Boston', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 92000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (3, 'Alice', 'Johnson', 'alice.j@corp.com', '2021-03-10', 75000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (4, 'Bob', 'Brown', 'bob.brown@corp.com', '2018-11-02', 68000.00, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (5, 'Charlie', 'Davis', 'c.davis@corp.com', '2022-07-22', 88000.00, 4);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (102, 'Brand Overhaul', '2023-02-01', '2023-08-01', 2, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (103, 'HR Portal', '2023-03-15', '2023-09-15', 3, 4);

INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1, 101, 'Refactor DB schema', 40.00, 'In Progress');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (2, 101, 'API Documentation', 20.00, 'Pending');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (3, 102, 'Graphic Assets', 30.00, 'Completed');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (4, 103, 'User Authentication', 50.00, 'In Progress');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (5, 103, 'Payroll Module', 60.00, 'Pending');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (1, 1, 101, 'Lead Dev', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (2, 2, 101, 'Systems Architect', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (3, 3, 102, 'Designer', '2023-02-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (4, 4, 103, 'HR Coordinator', '2023-03-20');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (5, 5, 103, 'Sales Liaison', '2023-04-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (6, 'R&D', 'Seattle', 900000.00, 'RD01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number) VALUES (6, 'Diana', 'Prince', 'd.prince@corp.com', '2023-08-01', 120000.00, 6, '555-0101');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id, status) VALUES (104, 'Quantum Computing', '2023-09-01', '2025-09-01', 1, 6, 'Active');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, priority_level) VALUES (6, 104, 'Research', 500.00, 'Not Started', 1);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date, is_active) VALUES (6, 6, 104, 'Researcher', '2023-09-01', TRUE);

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);
ALTER TABLE tasks ALTER COLUMN status TYPE VARCHAR(30);
ALTER TABLE project_assignments ALTER COLUMN role_name TYPE VARCHAR(60);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET status = 'Urgent' WHERE estimated_hours > 40 AND status = 'Pending';
UPDATE project_assignments SET is_active = FALSE WHERE assigned_date < '2023-06-01';
UPDATE departments SET budget = budget * 1.10 WHERE location = 'New York';

SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM projects WHERE priority = 1;
SELECT * FROM tasks WHERE status = 'In Progress';
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM project_assignments WHERE is_active = TRUE;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (7, 'Legal', 'Washington', 200000.00, 'LG01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, phone_number) VALUES (7, 'Edward', 'Norton', 'e.norton@corp.com', '2023-09-15', 95000.00, 7, '555-0102');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id, status) VALUES (105, 'Audit', '2023-10-01', '2023-12-01', 2, 7, 'Planning');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, status, priority_level) VALUES (7, 105, 'Compliance Check', 100.00, 'Pending', 2);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date, is_active) VALUES (7, 7, 105, 'Legal Counsel', '2023-10-01', TRUE);

DELETE FROM project_assignments WHERE emp_id = 3;
DELETE FROM tasks WHERE project_id = 102;
DELETE FROM projects WHERE project_id = 102;
DELETE FROM employees WHERE emp_id = 3;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_assignments;

ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(60);
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(60);
ALTER TABLE departments ALTER COLUMN location TYPE VARCHAR(120);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN task_description TYPE VARCHAR(500);

UPDATE employees SET phone_number = '555-0000' WHERE phone_number IS NULL;
UPDATE projects SET status = 'Active' WHERE status IS NULL;
UPDATE tasks SET priority_level = 3 WHERE priority_level IS NULL;
UPDATE project_assignments SET is_active = TRUE WHERE is_active IS NULL;
UPDATE departments SET internal_code = 'GEN' WHERE internal_code IS NULL;

SELECT 'Migration Complete' AS status;