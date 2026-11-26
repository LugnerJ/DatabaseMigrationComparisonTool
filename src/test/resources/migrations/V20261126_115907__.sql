DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    internal_ref_code VARCHAR(20),
    manager_id INTEGER,
    department_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    office_phone VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE,
    assignment_type VARCHAR(30)
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    performed_by VARCHAR(50),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    query_summary TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT ON audit_logs TO manager_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Sales', 'Building A', 300000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Finance', 'Building D', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-02-15', 72000, 1, 'Junior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-05-20', 65000, 2, 'Marketing Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (104, 'David', 'Davis', 'david@company.com', '2022-03-01', 95000, 5, 'Financial Analyst');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (105, 'Eve', 'White', 'eve@company.com', '2023-01-10', 55000, 3, 'HR Associate');

INSERT INTO projects (project_id, title, status, priority, department_id) VALUES (1, 'Cloud Migration', 'In Progress', 1, 1);
INSERT INTO projects (project_id, title, status, priority, department_id) VALUES (2, 'Q1 Campaign', 'Completed', 2, 2);
INSERT INTO projects (project_id, title, status, priority, department_id) VALUES (3, 'Budget Review', 'Planning', 3, 5);
INSERT INTO projects (project_id, title, status, priority, department_id) VALUES (4, 'New Hire Portal', 'In Progress', 2, 3);
INSERT INTO projects (project_id, title, status, priority, department_id) VALUES (5, 'Expansion Strategy', 'Pending', 1, 4);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (1, 101, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (2, 102, 1, 'Developer', 120);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (3, 103, 2, 'Strategy', 80);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (4, 104, 3, 'Auditor', 40);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated) VALUES (5, 105, 4, 'HR Liaison', 60);

INSERT INTO audit_logs (log_id, table_name, operation_type, performed_by, query_summary) VALUES (1, 'departments', 'INSERT', 'admin', 'Inserted initial records');
INSERT INTO audit_logs (log_id, table_name, operation_type, performed_by, query_summary) VALUES (2, 'employees', 'INSERT', 'admin', 'Bulk insert employees');
INSERT INTO audit_logs (log_id, table_name, operation_type, performed_by, query_summary) VALUES (3, 'projects', 'INSERT', 'admin', 'Bulk insert projects');
INSERT INTO audit_logs (log_id, table_name, operation_type, performed_by, query_summary) VALUES (4, 'project_assignments', 'INSERT', 'admin', 'Bulk insert assignments');
INSERT INTO audit_logs (log_id, table_name, operation_type, performed_by, query_summary) VALUES (5, 'audit_logs', 'INSERT', 'admin', 'Initialized audit tracking');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);

UPDATE employees SET middle_name = 'X' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Y' WHERE emp_id = 102;
UPDATE employees SET middle_name = 'Z' WHERE emp_id = 103;
UPDATE employees SET middle_name = 'A' WHERE emp_id = 104;
UPDATE employees SET middle_name = 'B' WHERE emp_id = 105;

UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 100 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 3;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 4;
UPDATE projects SET progress_percentage = 0 WHERE project_id = 5;

UPDATE departments SET phone_number = '555-0101' WHERE dept_id = 1;
UPDATE departments SET phone_number = '555-0102' WHERE dept_id = 2;
UPDATE departments SET phone_number = '555-0103' WHERE dept_id = 3;
UPDATE departments SET phone_number = '555-0104' WHERE dept_id = 4;
UPDATE departments SET phone_number = '555-0105' WHERE dept_id = 5;

INSERT INTO audit_logs (log_id, table_name, operation_type, performed_by, query_summary) VALUES (6, 'employees', 'UPDATE', 'admin', 'Updated middle names');
INSERT INTO audit_logs (log_id, table_name, operation_type, performed_by, query_summary) VALUES (7, 'projects', 'UPDATE', 'admin', 'Updated progress metrics');
INSERT INTO audit_logs (log_id, table_name, operation_type, performed_by, query_summary) VALUES (8, 'departments', 'UPDATE', 'admin', 'Updated contact info');

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN internal_ref_code TYPE VARCHAR(50);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(255);
ALTER TABLE audit_logs ALTER COLUMN query_summary TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(150);