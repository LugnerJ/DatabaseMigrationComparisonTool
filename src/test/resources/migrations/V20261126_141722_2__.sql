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
    location_code VARCHAR(10) DEFAULT 'HQ'
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER DEFAULT 1,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_allocated NUMERIC(5, 2)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'BLDG-A');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Marketing', 'BLDG-B');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Human Resources', 'BLDG-C');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 82000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000.00, 2);

INSERT INTO projects (project_id, project_name, start_date, budget, status) VALUES (501, 'Cloud Migration', '2023-01-01', 500000.00, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, budget, status) VALUES (502, 'Brand Refresh', '2023-06-01', 150000.00, 'PLANNING');

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, due_date) VALUES (1001, 501, 'Database Schema Design', 3, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, due_date) VALUES (1002, 501, 'Infrastructure Provisioning', 2, '2023-04-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, due_date) VALUES (1003, 502, 'Logo Design', 1, '2023-07-01');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (5001, 101, 1001, 40.00);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (5002, 102, 1002, 30.00);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (5003, 103, 1003, 20.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN dept_head_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;

UPDATE employees SET middle_name = 'J' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'K' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'L' WHERE emp_id = 103;

UPDATE projects SET manager_id = 101 WHERE project_id = 501;
UPDATE projects SET manager_id = 103 WHERE project_id = 502;

UPDATE project_tasks SET assigned_manager_id = 101 WHERE task_id = 1001;
UPDATE project_tasks SET assigned_manager_id = 101 WHERE task_id = 1002;
UPDATE project_tasks SET assigned_manager_id = 103 WHERE task_id = 1003;

UPDATE departments SET budget_center_id = 9001 WHERE dept_id = 1;
UPDATE departments SET budget_center_id = 9002 WHERE dept_id = 2;
UPDATE departments SET budget_center_id = 9003 WHERE dept_id = 3;

UPDATE departments SET dept_head_id = 101 WHERE dept_id = 1;
UPDATE departments SET dept_head_id = 103 WHERE dept_id = 2;

UPDATE employees SET personal_phone = '555-0101' WHERE emp_id = 101;
UPDATE employees SET personal_phone = '555-0102' WHERE emp_id = 102;
UPDATE employees SET personal_phone = '555-0103' WHERE emp_id = 103;

UPDATE projects SET priority_rank = 1 WHERE project_id = 501;
UPDATE projects SET priority_rank = 2 WHERE project_id = 502;

UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1001;

UPDATE employees SET home_address = '123 Maple St' WHERE emp_id = 101;
UPDATE employees SET home_address = '456 Oak Ave' WHERE emp_id = 102;
UPDATE employees SET home_address = '789 Pine Rd' WHERE emp_id = 103;

GRANT manager_role TO analyst_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;