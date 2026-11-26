DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(20),
    changed_at TIMESTAMP,
    user_identity VARCHAR(100)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT ON audit_logs TO manager_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Building E', 150000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (101, 'Cloud Migration', '2023-01-01', '2024-01-01', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (102, 'Data Warehouse', '2023-06-01', '2024-06-01', 'Active', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (103, 'Branding', '2023-02-01', '2023-12-01', 'Planned', 3);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000.00);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (1, 1, 101, 'Lead Developer', '2023-01-02');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (2, 2, 101, 'Systems Architect', '2023-01-02');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (3, 3, 103, 'Marketing Lead', '2023-02-15');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN extra_info VARCHAR(255);

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 1;
UPDATE employees SET middle_name = 'J' WHERE emp_id = 2;
UPDATE employees SET middle_name = 'O' WHERE emp_id = 3;

UPDATE projects SET cost_estimate = 150000.00 WHERE project_id = 101;
UPDATE projects SET cost_estimate = 200000.00 WHERE project_id = 102;
UPDATE projects SET cost_estimate = 50000.00 WHERE project_id = 103;

UPDATE departments SET contact_email = 'eng@company.com' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'mkt@company.com' WHERE dept_id = 2;
UPDATE departments SET contact_email = 'hr@company.com' WHERE dept_id = 3;
UPDATE departments SET contact_email = 'sales@company.com' WHERE dept_id = 4;
UPDATE departments SET contact_email = 'legal@company.com' WHERE dept_id = 5;

INSERT INTO audit_logs (log_id, table_name, operation_type, changed_at, user_identity, extra_info) VALUES (1, 'employees', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 'Added middle name column');
INSERT INTO audit_logs (log_id, table_name, operation_type, changed_at, user_identity, extra_info) VALUES (2, 'projects', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 'Added cost estimation');
INSERT INTO audit_logs (log_id, table_name, operation_type, changed_at, user_identity, extra_info) VALUES (3, 'departments', 'UPDATE', CURRENT_TIMESTAMP, 'admin', 'Added contact email');
INSERT INTO audit_logs (log_id, table_name, operation_type, changed_at, user_identity, extra_info) VALUES (4, 'employees', 'INSERT', CURRENT_TIMESTAMP, 'system', 'Initial employee migration');
INSERT INTO audit_logs (log_id, table_name, operation_type, changed_at, user_identity, extra_info) VALUES (5, 'projects', 'INSERT', CURRENT_TIMESTAMP, 'system', 'Initial project migration');