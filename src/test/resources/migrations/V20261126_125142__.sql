DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    project_id INTEGER,
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Legal', 'Building E', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000, '2019-07-10');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 3, 70000, '2022-05-05');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (105, 'Evan', 'Wright', 'evan@company.com', 4, 80000, '2023-01-12');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-06-30', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (2, 'Q1 Campaign', '2024-02-01', '2024-04-01', 2, 'Planning');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (3, 'Staff Audit', '2024-03-01', '2024-05-01', 3, 'Not Started');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (4, 'Expansion', '2024-04-01', '2024-12-31', 4, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (5, 'Compliance', '2024-05-01', '2024-08-01', 5, 'Review');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, deadline) VALUES (1001, 1, 'Setup Servers', 101, 1, '2024-02-01 09:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, deadline) VALUES (1002, 1, 'Database Migration', 102, 1, '2024-03-01 12:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, deadline) VALUES (1003, 2, 'Ad Creative', 103, 2, '2024-02-15 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, deadline) VALUES (1004, 3, 'Payroll Review', 104, 3, '2024-03-15 10:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, deadline) VALUES (1005, 4, 'Sales Outreach', 105, 1, '2024-05-01 08:00:00');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (1, 101, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (2, 102, 1, 'Backend Dev', 120);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (3, 103, 2, 'Designer', 80);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (4, 104, 3, 'HR Specialist', 40);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description, hours_allocated) VALUES (5, 105, 4, 'Sales Lead', 200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET middle_name = 'Ann' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'Ray' WHERE employee_id = 102;
UPDATE employees SET middle_name = 'Jo' WHERE employee_id = 103;
UPDATE employees SET middle_name = 'Lee' WHERE employee_id = 104;
UPDATE employees SET middle_name = 'Kai' WHERE employee_id = 105;

UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE projects SET priority_level = 3 WHERE project_id = 3;
UPDATE projects SET priority_level = 1 WHERE project_id = 4;
UPDATE projects SET priority_level = 2 WHERE project_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'SAL-04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'LEG-05' WHERE department_id = 5;

UPDATE project_tasks SET notes = 'Critical path' WHERE task_id = 1001;
UPDATE project_tasks SET notes = 'Data integrity focus' WHERE task_id = 1002;
UPDATE project_tasks SET notes = 'Targeting social' WHERE task_id = 1003;
UPDATE project_tasks SET notes = 'Strict deadline' WHERE task_id = 1004;
UPDATE project_tasks SET notes = 'Cold calling' WHERE task_id = 1005;

UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET is_active = FALSE WHERE assignment_id = 4;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 5;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 20000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 5000.00 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 4;
UPDATE projects SET budget_estimate = 15000.00 WHERE project_id = 5;

UPDATE departments SET head_of_department = 101 WHERE department_id = 1;
UPDATE departments SET head_of_department = 103 WHERE department_id = 2;
UPDATE departments SET head_of_department = 104 WHERE department_id = 3;
UPDATE departments SET head_of_department = 105 WHERE department_id = 4;
UPDATE departments SET head_of_department = 101 WHERE department_id = 5;

UPDATE project_tasks SET complexity_score = 10 WHERE task_id = 1001;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 1002;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1003;
UPDATE project_tasks SET complexity_score = 4 WHERE task_id = 1004;
UPDATE project_tasks SET complexity_score = 7 WHERE task_id = 1005;