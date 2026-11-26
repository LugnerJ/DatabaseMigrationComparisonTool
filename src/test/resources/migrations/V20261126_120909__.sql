DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_config;
DROP ROLE IF EXISTS app_user_read;
DROP ROLE IF EXISTS app_user_write;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INT,
    status VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_name VARCHAR(50),
    join_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_by VARCHAR(100),
    event_time TIMESTAMP,
    details TEXT
);

CREATE TABLE system_config (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    description VARCHAR(500),
    updated_at TIMESTAMP
);

CREATE ROLE app_user_read WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON employees TO app_user_read;
GRANT SELECT ON departments TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON audit_logs TO app_user_read;
GRANT SELECT ON system_config TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_config TO app_user_write;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-15', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'bob.j@corp.com', '2019-11-20', 68000.00);

INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (10, 'Engineering', 'Building A', 500000.00, 2);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (20, 'Sales', 'Building B', 300000.00, 1);

INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status) VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 10, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status) VALUES (101, 'Market Expansion', '2023-06-01', '2024-06-01', 20, 'Planning');

INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (100, 'Setup Environment', 'Prepare AWS infrastructure', 1, '2023-02-01 09:00:00');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (100, 'Database Schema', 'Design migration schema', 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (101, 'Market Analysis', 'Survey local competitors', 1, '2023-07-01 12:00:00');

INSERT INTO system_config (config_key, config_value, description, updated_at) VALUES ('MAINTENANCE_MODE', 'FALSE', 'Global switch for maintenance', CURRENT_TIMESTAMP);
INSERT INTO system_config (config_key, config_value, description, updated_at) VALUES ('API_TIMEOUT', '300', 'Maximum response time in seconds', CURRENT_TIMESTAMP);
INSERT INTO system_config (config_key, config_value, description, updated_at) VALUES ('LOG_LEVEL', 'INFO', 'Severity of logged events', CURRENT_TIMESTAMP);

INSERT INTO audit_logs (event_type, table_name, performed_by, event_time, details) VALUES ('INSERT', 'employees', 'admin', CURRENT_TIMESTAMP, 'Added John Doe');
INSERT INTO audit_logs (event_type, table_name, performed_by, event_time, details) VALUES ('INSERT', 'employees', 'admin', CURRENT_TIMESTAMP, 'Added Jane Smith');
INSERT INTO audit_logs (event_type, table_name, performed_by, event_time, details) VALUES ('UPDATE', 'system_config', 'admin', CURRENT_TIMESTAMP, 'Changed log level to INFO');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_config ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN event_type SET NOT NULL;
ALTER TABLE system_config ALTER COLUMN config_value SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role_name SET NOT NULL;