DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS user_roles;
DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    hours_allocated INTEGER
);
CREATE TABLE company_metadata (
    key VARCHAR(50) PRIMARY KEY,
    val VARCHAR(255),
    updated_at TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    executed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE application_settings (
    setting_id INTEGER PRIMARY KEY,
    setting_key VARCHAR(100),
    setting_value VARCHAR(100),
    env_name VARCHAR(50)
);
CREATE TABLE user_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50),
    permissions_mask INTEGER
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE application_settings ADD COLUMN description TEXT;
ALTER TABLE application_settings ADD COLUMN is_readonly BOOLEAN;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_metadata TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON application_settings TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_roles TO migration_admin;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'London', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-05-15', 85000);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', '2024-01-01', 1);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, priority_level) VALUES (502, 'Security Audit', '2023-06-01', '2023-12-31', 2);
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, status) VALUES (1001, 501, 'Setup Database', 101, '2023-02-01', 'Completed');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, status) VALUES (1002, 501, 'Configure Networking', 101, '2023-03-01', 'In Progress');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, status) VALUES (1003, 502, 'Penetration Testing', 102, '2023-07-01', 'Pending');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, due_date, status) VALUES (1004, 502, 'Patch Servers', 102, '2023-08-01', 'Pending');
INSERT INTO company_metadata (key, val, updated_at) VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (key, val, updated_at) VALUES ('region', 'us-east-1', CURRENT_TIMESTAMP);
INSERT INTO application_settings (setting_id, setting_key, setting_value, env_name) VALUES (1, 'timeout', '30', 'prod');
INSERT INTO application_settings (setting_id, setting_key, setting_value, env_name) VALUES (2, 'retry_limit', '3', 'prod');
INSERT INTO user_roles (role_id, role_name, permissions_mask) VALUES (1, 'Admin', 65535);
INSERT INTO user_roles (role_id, role_name, permissions_mask) VALUES (2, 'User', 1024);
INSERT INTO audit_logs (event_type, executed_by, details) VALUES ('MIGRATION', 'migration_admin', 'Tables created and initialized.');
INSERT INTO audit_logs (event_type, executed_by, details) VALUES ('MIGRATION', 'migration_admin', 'Data population completed successfully.');
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE user_roles ALTER COLUMN role_name SET NOT NULL;