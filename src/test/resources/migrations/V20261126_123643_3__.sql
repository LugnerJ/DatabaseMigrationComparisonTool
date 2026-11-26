DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configurations;
DROP TABLE IF EXISTS system_metadata;
DROP TABLE IF EXISTS access_records;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS session_data;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_service;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER,
    table_affected VARCHAR(100),
    old_value TEXT,
    new_value TEXT
);

CREATE TABLE configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE,
    category VARCHAR(50)
);

CREATE TABLE system_metadata (
    meta_id SERIAL PRIMARY KEY,
    key_name VARCHAR(255),
    key_value TEXT,
    version_number INTEGER,
    updated_by VARCHAR(100)
);

CREATE TABLE access_records (
    record_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    ip_address VARCHAR(45),
    access_time TIMESTAMP,
    is_granted BOOLEAN
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    bio TEXT,
    theme_preference VARCHAR(50),
    language_code VARCHAR(10)
);

CREATE TABLE session_data (
    session_token VARCHAR(256) PRIMARY KEY,
    user_id INTEGER,
    last_login TIMESTAMP,
    device_info VARCHAR(500)
);

INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (1, 'Engineering', 'NYC', 500000);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (2, 'HR', 'LON', 200000);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (3, 'Marketing', 'SF', 350000);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (4, 'Sales', 'CHI', 400000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'John', 'Doe', 'john@corp.com', 1, '2020-01-01', 95000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane@corp.com', 1, '2021-02-15', 105000, 'Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Bob', 'Brown', 'bob@corp.com', 2, '2019-05-10', 70000, 'HR Manager');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 'Active', 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (502, 'Cloud Transition', '2023-06-01', '2024-06-01', 'Pending', 102);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_service;
GRANT SELECT, INSERT ON audit_logs TO app_service;
GRANT SELECT, INSERT, UPDATE ON configurations TO app_service;
GRANT SELECT ON system_metadata TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON access_records TO app_service;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON session_data TO app_service;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE configurations ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE configurations ADD COLUMN description TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(256);
ALTER TABLE access_records ADD COLUMN device_type VARCHAR(50);
ALTER TABLE access_records ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE access_records ADD COLUMN geo_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN timezone_offset INTEGER;
ALTER TABLE session_data ADD COLUMN expires_at TIMESTAMP;
ALTER TABLE session_data ADD COLUMN is_remember_me BOOLEAN;
ALTER TABLE session_data ADD COLUMN refresh_token VARCHAR(256);