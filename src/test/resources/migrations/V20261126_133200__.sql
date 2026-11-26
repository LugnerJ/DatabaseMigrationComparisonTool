DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS backup_history;
DROP TABLE IF EXISTS connection_pool_stats;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_metadata (
    meta_id INTEGER PRIMARY KEY,
    project_code VARCHAR(50),
    description TEXT,
    priority_level INTEGER,
    deadline DATE,
    manager_id INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    meta_id INTEGER REFERENCES project_metadata(meta_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    status VARCHAR(50),
    start_date DATE
);

CREATE TABLE employee_projects (
    emp_id INTEGER REFERENCES employees(emp_id),
    meta_id INTEGER REFERENCES project_metadata(meta_id),
    role_description TEXT,
    assignment_date DATE,
    PRIMARY KEY (emp_id, meta_id)
);

CREATE TABLE logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    action_performed TEXT,
    target_table VARCHAR(100),
    row_identifier INTEGER
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_at TIMESTAMP
);

CREATE TABLE backup_history (
    backup_id SERIAL PRIMARY KEY,
    file_name VARCHAR(255),
    file_size_bytes BIGINT,
    success_status BOOLEAN,
    run_date TIMESTAMP
);

CREATE TABLE connection_pool_stats (
    pool_id SERIAL PRIMARY KEY,
    active_connections INTEGER,
    idle_connections INTEGER,
    max_connections INTEGER,
    last_reset TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN permanent_address TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO manager_user;
GRANT SELECT ON logs TO analyst_user;
GRANT SELECT ON audit_trails TO analyst_user;
GRANT SELECT ON backup_history TO analyst_user;
GRANT SELECT ON connection_pool_stats TO analyst_user;
GRANT SELECT ON configuration_settings TO manager_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'London', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Tokyo', 300000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (101, 1, 'John', 'Doe', 'john@example.com', 90000, '2020-01-15', 'Lead Dev');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jane@example.com', 95000, '2019-03-20', 'Architect');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (103, 2, 'Alice', 'Brown', 'alice@example.com', 75000, '2021-06-10', 'Manager');

INSERT INTO project_metadata (meta_id, project_code, description, priority_level, deadline, manager_id) VALUES (500, 'ALPHA', 'Alpha Project', 1, '2025-12-31', 102);
INSERT INTO project_metadata (meta_id, project_code, description, priority_level, deadline, manager_id) VALUES (501, 'BETA', 'Beta Project', 2, '2026-06-30', 101);

INSERT INTO project_tasks (task_id, meta_id, task_name, assigned_to, estimated_hours, status, start_date) VALUES (1001, 500, 'Refactor DB', 101, 40, 'In Progress', '2024-01-01');
INSERT INTO project_tasks (task_id, meta_id, task_name, assigned_to, estimated_hours, status, start_date) VALUES (1002, 500, 'Code Review', 102, 20, 'Pending', '2024-02-01');
INSERT INTO project_tasks (task_id, meta_id, task_name, assigned_to, estimated_hours, status, start_date) VALUES (1003, 501, 'Integration', 101, 80, 'Not Started', '2024-03-01');

INSERT INTO configuration_settings (config_key, config_value, updated_at) VALUES ('MAX_RETRIES', '5', CURRENT_TIMESTAMP);
INSERT INTO configuration_settings (config_key, config_value, updated_at) VALUES ('SESSION_TIMEOUT', '3600', CURRENT_TIMESTAMP);
INSERT INTO configuration_settings (config_key, config_value, updated_at) VALUES ('ENABLE_LOGGING', 'true', CURRENT_TIMESTAMP);