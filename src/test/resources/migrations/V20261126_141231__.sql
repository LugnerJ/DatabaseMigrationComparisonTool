DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    role_name VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT, UPDATE ON project_tasks TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT employee_role TO app_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'HR', 'San Francisco', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'Sales', 'Chicago', 350000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 1, 'Senior Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000.00, 1, 'Lead Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (3, 'Alice', 'Brown', 'abrown@corp.com', '2019-11-05', 70000.00, 2, 'HR Specialist');
INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level) VALUES (101, 'Migration V2', '2023-01-01', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level) VALUES (102, 'Cloud Sync', '2023-02-15', 1, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, status) VALUES (1, 101, 'Database Schema Setup', 1, '2023-06-01', 'Done');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, status) VALUES (2, 101, 'API Integration', 2, '2023-07-01', 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_employee_id, due_date, status) VALUES (3, 102, 'Cloud Auth Module', 2, '2023-08-01', 'Open');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated, role_name) VALUES (1, 101, 1, 120, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated, role_name) VALUES (2, 101, 2, 80, 'Support');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated, role_name) VALUES (3, 102, 2, 150, 'Architect');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE departments SET internal_code = 'ENG-01', head_manager_id = 2 WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01', head_manager_id = 3 WHERE department_id = 2;
UPDATE departments SET internal_code = 'SLS-01', head_manager_id = NULL WHERE department_id = 3;
UPDATE employees SET phone_number = '555-0101', emergency_contact = 'Jane Doe' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', emergency_contact = 'Bob Smith' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', emergency_contact = 'Charlie Brown' WHERE employee_id = 3;
UPDATE projects SET client_name = 'Acme Corp', estimated_cost = 50000.00 WHERE project_id = 101;
UPDATE projects SET client_name = 'Globex', estimated_cost = 75000.00 WHERE project_id = 102;
UPDATE project_tasks SET priority = 'High', estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET priority = 'Medium', estimated_hours = 60 WHERE task_id = 2;
UPDATE project_tasks SET priority = 'Low', estimated_hours = 20 WHERE task_id = 3;
UPDATE project_assignments SET start_date = '2023-01-01', end_date = '2023-06-30' WHERE assignment_id = 1;
UPDATE project_assignments SET start_date = '2023-02-01', end_date = '2023-07-31' WHERE assignment_id = 2;
UPDATE project_assignments SET start_date = '2023-03-01', end_date = '2023-09-30' WHERE assignment_id = 3;