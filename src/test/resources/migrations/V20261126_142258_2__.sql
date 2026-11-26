DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS reporting_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_by VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details VARCHAR(500)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON audit_logs TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, UPDATE ON tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'New York');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'HR', 'London');
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'Finance', 'Tokyo');
INSERT INTO departments (dept_id, dept_name, location) VALUES (4, 'Marketing', 'Paris');
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Sales', 'Berlin');

INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (101, 'Alice', 'Smith', 1, 'alice@company.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (102, 'Bob', 'Jones', 2, 'bob@company.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (103, 'Charlie', 'Brown', 1, 'charlie@company.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (104, 'David', 'Davis', 3, 'david@company.com');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email) VALUES (105, 'Eve', 'White', 4, 'eve@company.com');

INSERT INTO projects (project_id, project_name, dept_id) VALUES (501, 'Cloud Migration', 1);
INSERT INTO projects (project_id, project_name, dept_id) VALUES (502, 'Payroll System', 3);
INSERT INTO projects (project_id, project_name, dept_id) VALUES (503, 'Social Media Campaign', 4);

INSERT INTO tasks (task_id, project_id, title, priority, status) VALUES (1001, 501, 'Design Architecture', 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, title, priority, status) VALUES (1002, 501, 'Database Schema Setup', 1, 'Open');
INSERT INTO tasks (task_id, project_id, title, priority, status) VALUES (1003, 502, 'Define Tax Rules', 2, 'Open');
INSERT INTO tasks (task_id, project_id, title, priority, status) VALUES (1004, 503, 'Content Creation', 3, 'Pending');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2001, 501, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2002, 501, 103, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2003, 502, 104, 'Analyst');

INSERT INTO audit_logs (table_name, operation_type, changed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Created Engineering Dept');
INSERT INTO audit_logs (table_name, operation_type, changed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Onboarded Alice Smith');
INSERT INTO audit_logs (table_name, operation_type, changed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Initiated Cloud Migration');
INSERT INTO audit_logs (table_name, operation_type, changed_by, details) VALUES ('tasks', 'INSERT', 'alice@company.com', 'Created task Design Architecture');
INSERT INTO audit_logs (table_name, operation_type, changed_by, details) VALUES ('tasks', 'INSERT', 'alice@company.com', 'Created task Database Schema Setup');
INSERT INTO audit_logs (table_name, operation_type, changed_by, details) VALUES ('project_assignments', 'INSERT', 'admin', 'Assigned Alice to Cloud Migration');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;