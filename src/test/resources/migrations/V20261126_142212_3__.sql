DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    cost_center VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255),
    internal_ref_id VARCHAR(100)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE work_logs (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    hours_worked NUMERIC(5, 2),
    task_description TEXT,
    log_date TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, cost_center, budget) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO departments (name, cost_center, budget) VALUES ('HR', 'HR-01', 150000.00);
INSERT INTO departments (name, cost_center, budget) VALUES ('Marketing', 'MKT-01', 250000.00);
INSERT INTO departments (name, cost_center, budget) VALUES ('Finance', 'FIN-01', 300000.00);
INSERT INTO departments (name, cost_center, budget) VALUES ('Operations', 'OPS-01', 400000.00);

INSERT INTO projects (title, description, start_date, end_date, status, priority) VALUES ('Alpha', 'Core infrastructure', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (title, description, start_date, end_date, status, priority) VALUES ('Beta', 'UI migration', '2023-06-01', '2024-06-01', 'Planning', 2);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 95000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Robert', 'Brown', 'rbrown@corp.com', 2, 70000, 'HR Manager');

INSERT INTO work_logs (employee_id, project_id, hours_worked, task_description, log_date) VALUES (1, 1, 8.0, 'Backend Setup', CURRENT_TIMESTAMP);
INSERT INTO work_logs (employee_id, project_id, hours_worked, task_description, log_date) VALUES (2, 1, 7.5, 'API Docs', CURRENT_TIMESTAMP);

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Tech Lead');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Contributor');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);

INSERT INTO audit_logs (action_type, table_name, record_id, changed_by, details) VALUES ('INSERT', 'employees', 1, 'admin', 'Created record for John Doe');
INSERT INTO audit_logs (action_type, table_name, record_id, changed_by, details) VALUES ('INSERT', 'projects', 1, 'admin', 'Created project Alpha');

SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM departments;
SELECT * FROM work_logs;
SELECT * FROM project_assignments;
SELECT * FROM audit_logs;