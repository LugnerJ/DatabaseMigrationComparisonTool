DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS reporting_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    deadline TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE ROLE analyst_role;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO reporting_user;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON employee_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

INSERT INTO departments (department_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (2, 'Sales', 'Building B', 300000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (3, 'HR', 'Building C', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 2, '2021-03-22', 75000, 'Sales Rep');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Davis', 'charlie@example.com', 1, '2022-05-10', 92000, 'DevOps');

INSERT INTO employee_tasks (task_id, employee_id, task_name, priority_level, deadline, status) VALUES (1, 101, 'Refactor Auth', 1, '2023-12-01 17:00:00', 'In Progress');
INSERT INTO employee_tasks (task_id, employee_id, task_name, priority_level, deadline, status) VALUES (2, 103, 'CI/CD Setup', 2, '2023-12-15 17:00:00', 'Pending');

INSERT INTO project_assignments (assignment_id, employee_id, project_name, hours_allocated, start_date) VALUES (501, 101, 'Cloud Migration', 120, '2023-11-01');
INSERT INTO project_assignments (assignment_id, employee_id, project_name, hours_allocated, start_date) VALUES (502, 102, 'Regional Outreach', 80, '2023-11-05');

INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Created initial departments');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Imported initial staff');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;

INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('departments', 'ALTER', 'admin', 'Added internal_code');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employees', 'ALTER', 'admin', 'Added phone_number');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employee_tasks', 'ALTER', 'admin', 'Added description');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('project_assignments', 'ALTER', 'admin', 'Added milestone_count');

INSERT INTO departments (department_id, name, office_location, budget, internal_code) VALUES (4, 'Marketing', 'Building D', 200000.00, 'MKT-01');
INSERT INTO departments (department_id, name, office_location, budget, internal_code) VALUES (5, 'Legal', 'Building E', 100000.00, 'LEG-01');
INSERT INTO departments (department_id, name, office_location, budget, internal_code) VALUES (6, 'R&D', 'Building F', 600000.00, 'RND-01');

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, phone_number) VALUES (104, 'Diana', 'Prince', 'diana@example.com', 4, '2023-01-01', 85000, 'Manager', '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, phone_number) VALUES (105, 'Edward', 'Norton', 'ed@example.com', 5, '2023-02-15', 110000, 'Counsel', '555-0102');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title, phone_number) VALUES (106, 'Fiona', 'Gallagher', 'fiona@example.com', 6, '2023-03-20', 98000, 'Lead Researcher', '555-0103');

INSERT INTO employee_tasks (task_id, employee_id, task_name, priority_level, deadline, status, description) VALUES (3, 104, 'Q1 Strategy', 1, '2024-01-01 09:00:00', 'Open', 'Create market analysis');
INSERT INTO employee_tasks (task_id, employee_id, task_name, priority_level, deadline, status, description) VALUES (4, 105, 'Contract Review', 1, '2024-01-05 09:00:00', 'Open', 'Review NDA for vendor');

INSERT INTO project_assignments (assignment_id, employee_id, project_name, hours_allocated, start_date, milestone_count) VALUES (503, 106, 'New Tech Research', 200, '2023-06-01', 5);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, hours_allocated, start_date, milestone_count) VALUES (504, 104, 'Ad Campaign', 150, '2023-07-01', 3);

INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Added new departments 4,5,6');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Added new employees 104,105,106');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employee_tasks', 'INSERT', 'admin', 'Added new tasks 3,4');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('project_assignments', 'INSERT', 'admin', 'Added new assignments 503,504');

INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('system', 'CONFIG', 'admin', 'Completed all schema and data migrations successfully')