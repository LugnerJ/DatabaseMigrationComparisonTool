DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS login_attempts;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_admin;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    last_login_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    session_token VARCHAR(512),
    ip_address VARCHAR(45),
    expires_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE login_attempts (
    attempt_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    attempt_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_successful BOOLEAN
);
CREATE TABLE system_parameters (
    parameter_key VARCHAR(100) PRIMARY KEY,
    parameter_value VARCHAR(500),
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_performed VARCHAR(255),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER
);
CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_name VARCHAR(100)
);
CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(200),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    assigned_role VARCHAR(100),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON application_users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO app_admin;
GRANT SELECT ON login_attempts TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
GRANT SELECT ON project_metadata TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employee_records TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO application_users (username, email) VALUES ('admin_root', 'admin@internal.corp');
INSERT INTO system_parameters (parameter_key, parameter_value, updated_at) VALUES ('MAINTENANCE_MODE', 'FALSE', CURRENT_TIMESTAMP);
INSERT INTO system_parameters (parameter_key, parameter_value, updated_at) VALUES ('MAX_LOGIN_RETRIES', '5', CURRENT_TIMESTAMP);
INSERT INTO system_parameters (parameter_key, parameter_value, updated_at) VALUES ('ENCRYPTION_ENABLED', 'TRUE', CURRENT_TIMESTAMP);
INSERT INTO departments (dept_name, location, manager_name) VALUES ('Engineering', 'Building A', 'Sarah Connor');
INSERT INTO departments (dept_name, location, manager_name) VALUES ('Human Resources', 'Building B', 'John Doe');
INSERT INTO project_metadata (project_code, description, budget, start_date, end_date) VALUES ('PRJ-001', 'Cloud Migration', 50000.00, '2023-01-01', '2024-01-01');
INSERT INTO project_metadata (project_code, description, budget, start_date, end_date) VALUES ('PRJ-002', 'Data Warehouse', 75000.00, '2023-06-01', '2024-06-01');
INSERT INTO audit_logs (action_performed, performed_by, severity_level) VALUES ('System initialization', 'system_proc', 1);
ALTER TABLE application_users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_metadata ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_records ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE login_attempts ADD COLUMN remote_host VARCHAR(50);
ALTER TABLE system_parameters ADD COLUMN description_text TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE user_sessions ADD COLUMN device_type VARCHAR(50);