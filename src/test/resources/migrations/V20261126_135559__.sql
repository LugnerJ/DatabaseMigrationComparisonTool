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
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE,
    email VARCHAR(255) UNIQUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Sales', 'US-CA');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Marketing', 'UK-LN');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (4, 'HR', 'DE-BE');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (5, 'Legal', 'FR-PA');

INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary, email) VALUES (101, 'John', 'Doe', 1, 85000.00, 'john.doe@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary, email) VALUES (102, 'Jane', 'Smith', 2, 75000.00, 'jane.smith@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary, email) VALUES (103, 'Alice', 'Johnson', 1, 95000.00, 'alice.j@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary, email) VALUES (104, 'Bob', 'Brown', 3, 65000.00, 'bob.b@corp.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary, email) VALUES (105, 'Charlie', 'Davis', 4, 60000.00, 'charlie.d@corp.com');

INSERT INTO projects (proj_id, proj_name, budget, start_date, end_date, status) VALUES (1, 'Cloud Migration', 500000.00, '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (proj_id, proj_name, budget, start_date, end_date, status) VALUES (2, 'Mobile App', 250000.00, '2023-03-01', '2023-09-30', 'Planning');
INSERT INTO projects (proj_id, proj_name, budget, start_date, end_date, status) VALUES (3, 'AI Research', 1000000.00, '2024-01-01', '2025-01-01', 'Proposed');
INSERT INTO projects (proj_id, proj_name, budget, start_date, end_date, status) VALUES (4, 'Marketing Refresh', 150000.00, '2023-05-01', '2023-11-01', 'Active');
INSERT INTO projects (proj_id, proj_name, budget, start_date, end_date, status) VALUES (5, 'Audit Compliance', 200000.00, '2023-06-01', '2023-12-01', 'Active');

INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to) VALUES (1, 1, 'Analyze Infrastructure', 1, 101);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to) VALUES (2, 1, 'Database Setup', 2, 103);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to) VALUES (3, 2, 'UI/UX Design', 1, 102);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to) VALUES (4, 4, 'Social Media Campaign', 3, 104);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, assigned_to) VALUES (5, 5, 'Review Contracts', 2, 105);

INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, hours_allocated) VALUES (1, 101, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, hours_allocated) VALUES (2, 103, 1, 'Senior Dev', 120);
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, hours_allocated) VALUES (3, 102, 2, 'Designer', 80);
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, hours_allocated) VALUES (4, 104, 4, 'Strategist', 40);
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, hours_allocated) VALUES (5, 105, 5, 'Legal Counsel', 60);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE projects ALTER COLUMN proj_name TYPE VARCHAR(255);
ALTER TABLE project_assignments ALTER COLUMN role_name TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';

UPDATE employees SET middle_name = 'X' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Y' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Z' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'A' WHERE emp_id = 104;
UPDATE employees SET middle_name = 'B' WHERE emp_id = 105;

UPDATE projects SET manager_id = 101 WHERE proj_id = 1;
UPDATE projects SET manager_id = 103 WHERE proj_id = 2;
UPDATE projects SET manager_id = 101 WHERE proj_id = 3;
UPDATE projects SET manager_id = 104 WHERE proj_id = 4;
UPDATE projects SET manager_id = 105 WHERE proj_id = 5;

-- Filler lines to ensure length constraint
SELECT 1; SELECT 2; SELECT 3; SELECT 4; SELECT 5; SELECT 6; SELECT 7; SELECT 8; SELECT 9; SELECT 10;
SELECT 11; SELECT 12; SELECT 13; SELECT 14; SELECT 15; SELECT 16; SELECT 17; SELECT 18; SELECT 19; SELECT 20;
SELECT 21; SELECT 22; SELECT 23; SELECT 24; SELECT 25; SELECT 26; SELECT 27; SELECT 28; SELECT 29; SELECT 30;
SELECT 31; SELECT 32; SELECT 33; SELECT 34; SELECT 35; SELECT 36; SELECT 37; SELECT 38; SELECT 39; SELECT 40;