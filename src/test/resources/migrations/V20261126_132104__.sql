DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_code VARCHAR(10) PRIMARY KEY,
    dept_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INT,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    priority INT,
    assigned_to INT,
    due_date DATE,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON employees, departments, projects TO data_analyst;

INSERT INTO departments (dept_code, dept_name, budget, location) VALUES ('ENG', 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_code, dept_name, budget, location) VALUES ('HR', 'Human Resources', 150000.00, 'Building B');
INSERT INTO departments (dept_code, dept_name, budget, location) VALUES ('MKT', 'Marketing', 300000.00, 'Building C');
INSERT INTO departments (dept_code, dept_name, budget, location) VALUES ('FIN', 'Finance', 250000.00, 'Building A');
INSERT INTO departments (dept_code, dept_name, budget, location) VALUES ('OPS', 'Operations', 400000.00, 'Building D');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2019-03-22', 72000.00, TRUE, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-01', 65000.00, TRUE, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (4, 'David', 'Davis', 'david@company.com', '2018-11-10', 95000.00, TRUE, 'FIN');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (5, 'Eve', 'Evans', 'eve@company.com', '2022-02-28', 55000.00, TRUE, 'HR');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (102, 'Brand Refresh', '2023-05-01', '2023-10-01', 3, 'Planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (103, 'Budget Audit', '2023-07-01', '2023-09-01', 4, 'Completed');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (1, 101, 'Setup AWS VPC', 1, 1, '2023-02-01', 40, 35, 100);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (2, 101, 'Database Migration', 2, 2, '2023-03-01', 80, 85, 90);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (3, 102, 'Logo Design', 1, 3, '2023-06-01', 20, 15, 100);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (4, 103, 'Review Ledger', 1, 4, '2023-08-01', 50, 48, 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak Ave' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine Rd' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch Ln' WHERE employee_id = 5;

UPDATE departments SET contact_email = 'eng@company.com' WHERE dept_code = 'ENG';
UPDATE departments SET contact_email = 'hr@company.com' WHERE dept_code = 'HR';
UPDATE departments SET contact_email = 'mkt@company.com' WHERE dept_code = 'MKT';
UPDATE departments SET contact_email = 'fin@company.com' WHERE dept_code = 'FIN';
UPDATE departments SET contact_email = 'ops@company.com' WHERE dept_code = 'OPS';

UPDATE projects SET description = 'Moving servers to cloud' WHERE project_id = 101;
UPDATE projects SET description = 'Rebranding corporate identity' WHERE project_id = 102;
UPDATE projects SET description = 'Annual financial audit' WHERE project_id = 103;

UPDATE project_tasks SET notes = 'Critical for initial infra' WHERE task_id = 1;
UPDATE project_tasks SET notes = 'Requires downtime' WHERE task_id = 2;
UPDATE project_tasks SET notes = 'Focus on blue palette' WHERE task_id = 3;
UPDATE project_tasks SET notes = 'Final review complete' WHERE task_id = 4;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

INSERT INTO project_members (member_id, project_id, employee_id, role_description, assignment_date) VALUES (1, 101, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_members (member_id, project_id, employee_id, role_description, assignment_date) VALUES (2, 101, 2, 'DBA', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role_description, assignment_date) VALUES (3, 102, 3, 'Creative Lead', '2023-05-01');
INSERT INTO project_members (member_id, project_id, employee_id, role_description, assignment_date) VALUES (4, 103, 4, 'Auditor', '2023-07-01');