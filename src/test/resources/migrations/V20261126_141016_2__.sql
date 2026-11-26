DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organization_units;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS project_user_01;
DROP ROLE IF EXISTS project_user_02;

CREATE TABLE organization_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    unit_id INTEGER REFERENCES organization_units(unit_id)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(150),
    dept_head_id INTEGER REFERENCES employees(emp_id),
    operating_cost NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    documentation_url VARCHAR(500),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_role VARCHAR(50),
    joined_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    progress_percentage INTEGER,
    priority_order INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER project_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organization_units TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON organization_units TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_details TO analyst_role;

GRANT manager_role TO project_user_01;
GRANT analyst_role TO project_user_02;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE organization_units ADD COLUMN regional_manager VARCHAR(255);
ALTER TABLE organization_units ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN founding_year INTEGER;
ALTER TABLE project_details ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_details ADD COLUMN sensitivity_level INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_allotted INTEGER;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;

INSERT INTO organization_units (unit_id, unit_name, location_code, budget_limit) VALUES (1, 'Development', 'HQ', 500000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, unit_id) VALUES (101, 'John', 'Doe', 'jdoe@org.com', 85000.00, 1);
INSERT INTO projects (project_id, project_name, status_code, priority_level) VALUES (1001, 'Alpha Migration', 'ACTIVE', 1);
INSERT INTO project_details (detail_id, project_id, description, is_public) VALUES (1, 1001, 'Cloud infrastructure migration.', TRUE);
INSERT INTO project_members (member_id, project_id, emp_id, assignment_role) VALUES (1, 1001, 101, 'Lead Engineer');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage) VALUES (501, 1001, 'Database Schema Setup', 101, 100);

UPDATE employees SET salary = salary * 1.05 WHERE salary < 90000.00;
UPDATE project_tasks SET progress_percentage = 100 WHERE task_id = 501;
UPDATE projects SET status_code = 'COMPLETED' WHERE project_id = 1001;
UPDATE project_details SET description = 'Migration finished.' WHERE detail_id = 1;

INSERT INTO organization_units (unit_id, unit_name, location_code, budget_limit) VALUES (2, 'Quality Assurance', 'REM', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, unit_id) VALUES (102, 'Jane', 'Smith', 'jsmith@org.com', 75000.00, 2);
INSERT INTO projects (project_id, project_name, status_code, priority_level) VALUES (1002, 'Beta Testing', 'PENDING', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, progress_percentage) VALUES (502, 1002, 'Test Plan Creation', 102, 50);

ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE project_tasks RENAME COLUMN task_name TO title;
ALTER TABLE organization_units RENAME COLUMN unit_name TO full_name;
ALTER TABLE projects RENAME COLUMN project_name TO label;

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_members ALTER COLUMN joined_date SET DEFAULT CURRENT_TIMESTAMP;

UPDATE project_tasks SET actual_hours = 40 WHERE task_id = 501;
UPDATE employees SET middle_initial = 'A' WHERE emp_id = 101;
UPDATE projects SET region_code = 'US-E' WHERE project_id = 1001;
UPDATE organization_units SET regional_manager = 'Robert Brown' WHERE unit_id = 1;

DELETE FROM project_tasks WHERE progress_percentage < 0;
DELETE FROM project_members WHERE member_id = 9999;
DELETE FROM project_details WHERE detail_id = 9999;
DELETE FROM projects WHERE project_id = 9999;
DELETE FROM employees WHERE emp_id = 9999;
DELETE FROM departments WHERE dept_id = 9999;
DELETE FROM organization_units WHERE unit_id = 9999;

-- Final cleanup of empty records if necessary
DELETE FROM projects WHERE status_code = 'ARCHIVED';
DELETE FROM employees WHERE active_status = FALSE;
DELETE FROM organization_units WHERE budget_limit < 0;