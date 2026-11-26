DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_description TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Finance', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Operations', 'Building E', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (101, 'Alice', 'Smith', 1, 'alice.smith@corp.com', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (102, 'Bob', 'Jones', 1, 'bob.jones@corp.com', 90000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (103, 'Charlie', 'Brown', 2, 'charlie.brown@corp.com', 65000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (104, 'Diana', 'Prince', 3, 'diana.prince@corp.com', 70000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (105, 'Edward', 'Norton', 4, 'edward.norton@corp.com', 95000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (1, 'System Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (2, 'Marketing Campaign', '2023-03-01', '2023-06-01', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level) VALUES (3, 'HR Payroll Update', '2023-02-01', '2023-05-01', 3);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (10, 1, 'DB Setup', 40, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (11, 1, 'Backend API', 120, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (12, 2, 'Social Media Ads', 60, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (13, 3, 'Tax Calculation', 80, 'In Progress');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description) VALUES (1, 101, 10, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description) VALUES (2, 102, 11, 'Developer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description) VALUES (3, 103, 12, 'Designer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description) VALUES (4, 104, 13, 'Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;

UPDATE employees SET hire_date = '2020-01-01' WHERE emp_id = 101;
UPDATE employees SET hire_date = '2021-02-15' WHERE emp_id = 102;
UPDATE employees SET hire_date = '2022-03-10' WHERE emp_id = 103;
UPDATE employees SET hire_date = '2019-11-20' WHERE emp_id = 104;
UPDATE employees SET hire_date = '2018-05-05' WHERE emp_id = 105;

UPDATE projects SET total_budget = 100000.00 WHERE project_id = 1;
UPDATE projects SET total_budget = 50000.00 WHERE project_id = 2;
UPDATE projects SET total_budget = 75000.00 WHERE project_id = 3;

UPDATE project_tasks SET priority_label = 'High' WHERE status = 'Completed';
UPDATE project_tasks SET priority_label = 'Medium' WHERE status = 'In Progress';
UPDATE project_tasks SET priority_label = 'Low' WHERE status = 'Pending';

UPDATE project_assignments SET hours_worked = 40 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_worked = 20 WHERE assignment_id = 2;
UPDATE project_assignments SET hours_worked = 15 WHERE assignment_id = 3;
UPDATE project_assignments SET hours_worked = 30 WHERE assignment_id = 4;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'FIN-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'OPS-05' WHERE dept_id = 5;

UPDATE departments SET department_head_id = 101 WHERE dept_id = 1;
UPDATE departments SET department_head_id = 103 WHERE dept_id = 2;
UPDATE departments SET department_head_id = 104 WHERE dept_id = 3;
UPDATE departments SET department_head_id = 105 WHERE dept_id = 4;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE project_tasks SET deadline = CURRENT_DATE + INTERVAL '30 days' WHERE task_id = 10;
UPDATE project_tasks SET deadline = CURRENT_DATE + INTERVAL '60 days' WHERE task_id = 11;
UPDATE project_tasks SET deadline = CURRENT_DATE + INTERVAL '90 days' WHERE task_id = 12;
UPDATE project_tasks SET deadline = CURRENT_DATE + INTERVAL '120 days' WHERE task_id = 13;

UPDATE project_assignments SET assigned_date = CURRENT_DATE - INTERVAL '10 days' WHERE assignment_id = 1;
UPDATE project_assignments SET assigned_date = CURRENT_DATE - INTERVAL '5 days' WHERE assignment_id = 2;
UPDATE project_assignments SET assigned_date = CURRENT_DATE - INTERVAL '2 days' WHERE assignment_id = 3;
UPDATE project_assignments SET assigned_date = CURRENT_DATE - INTERVAL '1 days' WHERE assignment_id = 4;

UPDATE projects SET manager_id = 101 WHERE project_id = 1;
UPDATE projects SET manager_id = 103 WHERE project_id = 2;
UPDATE projects SET manager_id = 104 WHERE project_id = 3;