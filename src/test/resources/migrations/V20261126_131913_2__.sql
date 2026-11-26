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
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    role_name VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA');
INSERT INTO departments VALUES (3, 'Finance', 'UK-LON');
INSERT INTO departments VALUES (4, 'Human Resources', 'DE-BER');
INSERT INTO departments VALUES (5, 'Operations', 'JP-TOK');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 85000.00, 1, '2020-01-15', TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob.johnson@corp.com', 72000.00, 2, '2021-03-22', TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie.davis@corp.com', 95000.00, 1, '2019-06-10', TRUE);
INSERT INTO employees VALUES (104, 'Diana', 'Evans', 'diana.evans@corp.com', 68000.00, 3, '2022-09-05', TRUE);
INSERT INTO employees VALUES (105, 'Edward', 'Frank', 'edward.frank@corp.com', 75000.00, 5, '2023-01-12', TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', 500000.00, '2023-01-01', '2024-01-01', 'ACTIVE');
INSERT INTO projects VALUES (2, 'Brand Refresh', 150000.00, '2023-05-01', '2023-12-01', 'ONGOING');
INSERT INTO projects VALUES (3, 'Audit Automation', 200000.00, '2023-06-15', '2024-06-15', 'PLANNED');

INSERT INTO project_tasks VALUES (1001, 1, 'Database Schema Design', 1, 120);
INSERT INTO project_tasks VALUES (1002, 1, 'Server Provisioning', 2, 80);
INSERT INTO project_tasks VALUES (1003, 2, 'Logo Design', 3, 40);
INSERT INTO project_tasks VALUES (1004, 3, 'Ledger Integration', 1, 200);

INSERT INTO project_assignments VALUES (1, 101, 1001, '2023-01-10', 'Lead Engineer');
INSERT INTO project_assignments VALUES (2, 103, 1002, '2023-01-12', 'System Architect');
INSERT INTO project_assignments VALUES (3, 102, 1003, '2023-05-05', 'Designer');
INSERT INTO project_assignments VALUES (4, 104, 1004, '2023-06-20', 'Financial Analyst');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);

UPDATE employees SET middle_name = 'J' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'K' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'L' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'M' WHERE emp_id = 104;
UPDATE employees SET middle_name = 'N' WHERE emp_id = 105;

UPDATE projects SET priority_rank = 1 WHERE project_id = 1;
UPDATE projects SET priority_rank = 2 WHERE project_id = 2;
UPDATE projects SET priority_rank = 3 WHERE project_id = 3;

UPDATE project_tasks SET due_date = '2023-04-01' WHERE task_id = 1001;
UPDATE project_tasks SET due_date = '2023-05-01' WHERE task_id = 1002;
UPDATE project_tasks SET due_date = '2023-08-01' WHERE task_id = 1003;
UPDATE project_tasks SET due_date = '2024-01-01' WHERE task_id = 1004;

UPDATE departments SET budget_code = 'BUD-001' WHERE dept_id = 1;
UPDATE departments SET budget_code = 'BUD-002' WHERE dept_id = 2;
UPDATE departments SET budget_code = 'BUD-003' WHERE dept_id = 3;
UPDATE departments SET budget_code = 'BUD-004' WHERE dept_id = 4;
UPDATE departments SET budget_code = 'BUD-005' WHERE dept_id = 5;

ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT 'N/A';
ALTER TABLE projects ALTER COLUMN priority_rank SET DEFAULT 10;
ALTER TABLE departments ALTER COLUMN budget_code SET DEFAULT 'TBD';

GRANT manager_role TO analyst_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO manager_role;