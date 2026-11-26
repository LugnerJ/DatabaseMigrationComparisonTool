DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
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
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    budget NUMERIC(15, 2),
    start_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (2, 'Sales', 'US-CA');
INSERT INTO departments (dept_id, dept_name, location_code) VALUES (3, 'Human Resources', 'US-TX');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary, hire_date) VALUES (101, 'John', 'Doe', 1, 85000.00, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary, hire_date) VALUES (102, 'Jane', 'Smith', 1, 92000.00, '2019-05-22');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, salary, hire_date) VALUES (103, 'Alice', 'Johnson', 2, 75000.00, '2021-03-10');
INSERT INTO projects (project_id, project_name, budget, start_date) VALUES (5001, 'Infrastructure Upgrade', 500000.00, '2023-06-01');
INSERT INTO projects (project_id, project_name, budget, start_date) VALUES (5002, 'Market Expansion', 300000.00, '2023-08-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level) VALUES (9001, 5001, 'Server migration', 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level) VALUES (9002, 5001, 'Network security audit', 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level) VALUES (9003, 5002, 'Regional data collection', 3);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (7001, 101, 9001, '2023-06-05');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (7002, 102, 9002, '2023-06-10');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (7003, 103, 9003, '2023-08-20');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_expenses NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20)