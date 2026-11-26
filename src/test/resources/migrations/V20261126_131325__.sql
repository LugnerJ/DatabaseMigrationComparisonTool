DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_records;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS application_configs;
DROP TABLE IF EXISTS resource_usage;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    managed_by_id INT,
    description TEXT,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(50),
    is_full_time BOOLEAN DEFAULT TRUE,
    salary_grade INT,
    office_location VARCHAR(100)
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT REFERENCES employees(id),
    status VARCHAR(50),
    tags TEXT[],
    documentation_url VARCHAR(2048)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES project_metadata(project_id),
    employee_id INT REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INT,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    role_description VARCHAR(255)
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES project_metadata(project_id),
    assigned_to INT REFERENCES employees(id),
    task_name VARCHAR(255),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT,
    severity_level INT
);

CREATE TABLE audit_records (
    record_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    action_type VARCHAR(50),
    table_affected VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    ip_address VARCHAR(45)
);

CREATE TABLE system_parameters (
    param_key VARCHAR(100) PRIMARY KEY,
    param_value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_by VARCHAR(100),
    is_encrypted BOOLEAN DEFAULT FALSE
);

CREATE TABLE application_configs (
    config_id SERIAL PRIMARY KEY,
    module_name VARCHAR(100),
    config_data TEXT,
    version_number INT,
    is_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INT,
    log_message TEXT,
    log_level VARCHAR(20),
    event_time TIMESTAMP
);

CREATE TABLE resource_usage (
    usage_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100),
    usage_amount FLOAT,
    usage_date TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employee_tasks ADD COLUMN priority_rank INT;
ALTER TABLE audit_records ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_parameters ADD COLUMN validation_regex VARCHAR(500);
ALTER TABLE application_configs ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE resource_usage ADD COLUMN server_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_records TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_parameters TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON application_configs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON resource_usage TO app_admin;

GRANT SELECT ON departments TO app_user;
GRANT SELECT ON employees TO app_user;
GRANT SELECT ON project_metadata TO app_user;
GRANT SELECT ON project_assignments TO app_user;
GRANT SELECT ON employee_tasks TO app_user;

INSERT INTO system_parameters (param_key, param_value, updated_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_parameters (param_key, param_value, updated_by) VALUES ('max_connections', '100', 'admin');
INSERT INTO system_parameters (param_key, param_value, updated_by) VALUES ('timezone', 'UTC', 'admin');
INSERT INTO system_parameters (param_key, param_value, updated_by) VALUES ('retention_policy', '365', 'admin');
INSERT INTO system_parameters (param_key, param_value, updated_by) VALUES ('encryption_key_rotation', '90', 'admin');

INSERT INTO application_configs (module_name, config_data, version_number) VALUES ('AuthModule', 'oauth_enabled', 1);
INSERT INTO application_configs (module_name, config_data, version_number) VALUES ('Logger', 'log_level_debug', 2);
INSERT INTO application_configs (module_name, config_data, version_number) VALUES ('UI', 'theme_dark', 1);
INSERT INTO application_configs (module_name, config_data, version_number) VALUES ('Cache', 'redis_host_local', 3);
INSERT INTO application_configs (module_name, config_data, version_number) VALUES ('Mail', 'smtp_relay_enabled', 1);

INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Core Software Development');
INSERT INTO departments (name, code, description) VALUES ('Human Resources', 'HR', 'Staffing and Operations');
INSERT INTO departments (name, code, description) VALUES ('Marketing', 'MKT', 'Public Relations and Ads');
INSERT INTO departments (name, code, description) VALUES ('Finance', 'FIN', 'Accounting and Budget');
INSERT INTO departments (name, code, description) VALUES ('Support', 'SUP', 'Customer Success');

INSERT INTO employees (first_name, last_name, email, department_id, role) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, role) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, role) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 'Coordinator');
INSERT INTO employees (first_name, last_name, email, department_id, role) VALUES ('Bob', 'White', 'bob.white@example.com', 4, 'Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, role) VALUES ('Charlie', 'Black', 'charlie.black@example.com', 5, 'Specialist');

INSERT INTO project_metadata (title, status, priority) VALUES ('Cloud Migration', 'Active', 1);
INSERT INTO project_metadata (title, status, priority) VALUES ('Security Audit', 'Pending', 2);
INSERT INTO project_metadata (title, status, priority) VALUES ('Mobile App Redesign', 'Active', 1);
INSERT INTO project_metadata (title, status, priority) VALUES ('Legacy Cleanup', 'Completed', 3);
INSERT INTO project_metadata (title, status, priority) VALUES ('New Product Launch', 'Active', 1);