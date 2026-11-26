DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10),
    dept_code VARCHAR(20) UNIQUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(100),
    city VARCHAR(50),
    zip_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(20),
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    client_name VARCHAR(100),
    contract_ref VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(100) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    start_date DATE,
    end_date DATE,
    hourly_rate NUMERIC(10, 2),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    ip_address VARCHAR(45)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON audit_logs TO auditor_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;

INSERT INTO departments (dept_id, name, location, budget, dept_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG-01');
INSERT INTO departments (dept_id, name, location, budget, dept_code) VALUES (2, 'HR', 'Building B', 100000.00, 'HR-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, 75000.00);
INSERT INTO projects (project_id, project_name, status, dept_id) VALUES (500, 'Migration X', 'Active', 1);
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1001, 500, 'Setup Database', 101);

INSERT INTO audit_logs (log_id, event_type, table_name, record_id, performed_by, description) VALUES (1, 'INSERT', 'departments', 1, 'admin', 'Created initial Engineering dept');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, performed_by, description) VALUES (2, 'INSERT', 'departments', 2, 'admin', 'Created initial HR dept');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, performed_by, description) VALUES (3, 'INSERT', 'employees', 101, 'admin', 'Added John Doe');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, performed_by, description) VALUES (4, 'INSERT', 'employees', 102, 'admin', 'Added Jane Smith');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, performed_by, description) VALUES (5, 'INSERT', 'projects', 500, 'admin', 'Added Migration X');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, performed_by, description) VALUES (6, 'INSERT', 'tasks', 1001, 'admin', 'Added Setup DB task');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_email_alias VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);