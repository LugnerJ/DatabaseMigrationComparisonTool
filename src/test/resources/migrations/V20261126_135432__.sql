DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assignment_date DATE
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'London');

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-06-15', 72000);

INSERT INTO projects (title, start_date, end_date, status, priority) 
VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In-Progress', 1);

INSERT INTO tasks (project_id, title, description, due_date, assigned_to)
VALUES (1, 'Setup VPC', 'Configure private subnet and firewall rules', '2023-02-01', 1);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN time_estimate_hours NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN user_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(12,2);

-- Extended dummy data for length requirement
INSERT INTO audit_logs (event_type, performed_by, details, severity_level) VALUES ('LOGIN', 'admin', 'System initialized', 1);
INSERT INTO audit_logs (event_type, performed_by, details, severity_level) VALUES ('UPDATE', 'manager', 'Budget adjusted', 2);
INSERT INTO audit_logs (event_type, performed_by, details, severity_level) VALUES ('INSERT', 'system', 'New user added', 1);
INSERT INTO audit_logs (event_type, performed_by, details, severity_level) VALUES ('DELETE', 'admin', 'Old records purged', 3);
INSERT INTO audit_logs (event_type, performed_by, details, severity_level) VALUES ('QUERY', 'analyst', 'Revenue report run', 1);

INSERT INTO project_assignments (project_id, employee_id, role_name, assignment_date, hourly_rate) VALUES (1, 1, 'Lead', '2023-01-10', 150.00);

-- Finalizing structural integrity
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body_content;