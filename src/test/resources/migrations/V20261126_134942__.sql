DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_level INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Marketing', 'US-CA');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Human Resources', 'US-TX');

INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, salary_level, hire_date) VALUES (101, 'Alice', 'Smith', 1, 5, '2020-01-15');
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, salary_level, hire_date) VALUES (102, 'Bob', 'Jones', 1, 4, '2021-03-22');
INSERT INTO employee_details (emp_id, first_name, last_name, dept_id, salary_level, hire_date) VALUES (103, 'Charlie', 'Davis', 2, 3, '2019-11-05');

INSERT INTO projects (project_id, project_name, budget, start_date, end_date) VALUES (5001, 'Migration Alpha', 150000.00, '2023-01-01', '2023-12-31');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date) VALUES (5002, 'Cloud Transition', 250000.00, '2024-01-01', '2024-06-30');

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level) VALUES (9001, 5001, 'Database Schema Setup', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level) VALUES (9002, 5001, 'Data Validation', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level) VALUES (9003, 5002, 'Infrastructure Audit', 1);

INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (10001, 101, 9001, 40);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (10002, 102, 9002, 20);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, hours_allocated) VALUES (10003, 103, 9003, 100);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN email_address VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN recorded_by VARCHAR(50);

INSERT INTO departments (dept_id, dept_name, location_code, internal_code, active_status) VALUES (4, 'Sales', 'US-WA', 'SAL-04', TRUE);
INSERT INTO departments (dept_id, dept_name, location_code, internal_code, active_status) VALUES (5, 'Finance', 'US-NY', 'FIN-05', TRUE);
INSERT INTO departments (dept_id, dept_name, location_code, internal_code, active_status) VALUES (6, 'Legal', 'US-DC', 'LEG-06', TRUE);

UPDATE employee_details SET email_address = 'alice.smith@corp.com' WHERE emp_id = 101;
UPDATE employee_details SET email_address = 'bob.jones@corp.com' WHERE emp_id = 102;
UPDATE employee_details SET email_address = 'charlie.davis@corp.com' WHERE emp_id = 103;

UPDATE projects SET client_name = 'Alpha Corp' WHERE project_id = 5001;
UPDATE projects SET client_name = 'Beta Industries' WHERE project_id = 5002;

UPDATE project_tasks SET due_date = '2023-12-01', completion_percentage = 100 WHERE task_id = 9001;
UPDATE project_tasks SET due_date = '2023-12-15', completion_percentage = 80 WHERE task_id = 9002;
UPDATE project_tasks SET due_date = '2024-05-01', completion_percentage = 50 WHERE task_id = 9003;

UPDATE project_assignments SET status_tag = 'Active', recorded_by = 'System' WHERE assignment_id = 10001;
UPDATE project_assignments SET status_tag = 'Pending', recorded_by = 'Manager' WHERE assignment_id = 10002;
UPDATE project_assignments SET status_tag = 'Active', recorded_by = 'System' WHERE assignment_id = 10003;

ALTER TABLE employee_details ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_manager VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hourly_cost NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;

UPDATE projects SET is_confidential = TRUE, estimated_hours = 500 WHERE project_id = 5001;
UPDATE projects SET is_confidential = FALSE, estimated_hours = 1200 WHERE project_id = 5002;

UPDATE project_tasks SET severity_level = 'High', assigned_manager = 'Sarah Connor' WHERE task_id = 9001;
UPDATE project_tasks SET severity_level = 'Medium', assigned_manager = 'Kyle Reese' WHERE task_id = 9002;
UPDATE project_tasks SET severity_level = 'Low', assigned_manager = 'John Doe' WHERE task_id = 9003;

UPDATE project_assignments SET hourly_cost = 150.00, bonus_tier = 1 WHERE assignment_id = 10001;
UPDATE project_assignments SET hourly_cost = 120.00, bonus_tier = 2 WHERE assignment_id = 10002;
UPDATE project_assignments SET hourly_cost = 200.00, bonus_tier = 1 WHERE assignment_id = 10003;

ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_ref VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN feedback_note TEXT;

UPDATE departments SET division_name = 'Operations', cost_center = 'CC-100' WHERE dept_id = 1;
UPDATE departments SET division_name = 'Growth', cost_center = 'CC-200' WHERE dept_id = 2;
UPDATE departments SET division_name = 'Admin', cost_center = 'CC-300' WHERE dept_id = 3;

UPDATE employee_details SET emergency_contact = 'Jane Smith', emergency_phone = '555-0101' WHERE emp_id = 101;
UPDATE employee_details SET emergency_contact = 'Betty Jones', emergency_phone = '555-0102' WHERE emp_id = 102;
UPDATE employee_details SET emergency_contact = 'Diane Davis', emergency_phone = '555-0103' WHERE emp_id = 103;

UPDATE projects SET region_code = 'NA', project_category = 'Technical' WHERE project_id = 5001;
UPDATE projects SET region_code = 'EU', project_category = 'Operational' WHERE project_id = 5002;

UPDATE project_tasks SET dependency_id = NULL, external_ref = 'REF-001' WHERE task_id = 9001;
UPDATE project_tasks SET dependency_id = 9001, external_ref = 'REF-002' WHERE task_id = 9002;
UPDATE project_tasks SET dependency_id = NULL, external_ref = 'REF-003' WHERE task_id = 9003;

UPDATE project_assignments SET approval_date = '2023-01-02', feedback_note = 'Good performance' WHERE assignment_id = 10001;
UPDATE project_assignments SET approval_date = '2023-03-25', feedback_note = 'Needs improvement' WHERE assignment_id = 10002;
UPDATE project_assignments SET approval_date = '2024-01-05', feedback_note = 'Excellent' WHERE assignment_id = 10003;