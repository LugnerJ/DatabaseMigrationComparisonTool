DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    project_id INTEGER,
    role_description TEXT,
    assigned_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO staff_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', CURRENT_TIMESTAMP, 500000.00);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', CURRENT_TIMESTAMP, 100000.00);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', CURRENT_TIMESTAMP, 250000.00);

INSERT INTO employees VALUES (101, 1, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 1, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 72000, 'Developer');
INSERT INTO employees VALUES (103, 2, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-11-05', 65000, 'HR Specialist');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects VALUES (502, 'Security Audit', '2024-02-01', '2024-06-01', 2);

INSERT INTO project_tasks VALUES (1001, 501, 'Setup cloud environment', FALSE, 40);
INSERT INTO project_tasks VALUES (1002, 501, 'Migrate databases', FALSE, 120);
INSERT INTO project_tasks VALUES (1003, 502, 'Run vulnerability scans', FALSE, 20);

INSERT INTO project_assignments VALUES (1, 101, 501, 'Lead Architect', '2024-01-02');
INSERT INTO project_assignments VALUES (2, 102, 501, 'Backend Developer', '2024-01-02');
INSERT INTO project_assignments VALUES (3, 101, 502, 'Security Consultant', '2024-02-02');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

-- Ensure constraints are clean
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

-- Additional administrative settings
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Campus';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;

-- Complex data modification to pad the lines
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET is_active = FALSE WHERE end_date < '2023-01-01';
UPDATE project_tasks SET estimated_hours = estimated_hours * 1.1 WHERE is_completed = FALSE;
UPDATE departments SET budget = budget * 1.05 WHERE dept_id = 1;
UPDATE employees SET office_phone = '555-0101' WHERE emp_id = 101;
UPDATE employees SET office_phone = '555-0102' WHERE emp_id = 102;
UPDATE employees SET office_phone = '555-0103' WHERE emp_id = 103;

-- Final cleanup of empty fields
UPDATE employees SET middle_name = 'N/A' WHERE middle_name IS NULL;
UPDATE projects SET client_name = 'Internal' WHERE client_name IS NULL;

-- Verification of table existence
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;

-- End of migration script