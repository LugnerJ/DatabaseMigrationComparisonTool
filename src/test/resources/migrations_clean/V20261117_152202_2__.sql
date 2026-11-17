DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS notification_settings;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS security_tokens;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE department_staff (
    assignment_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    start_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identifier VARCHAR(100),
    action_performed TEXT,
    table_affected VARCHAR(100)
);

CREATE TABLE system_configurations (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    is_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE notification_settings (
    setting_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    email_enabled BOOLEAN,
    sms_enabled BOOLEAN,
    preference_level INTEGER
);

CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    login_time TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE security_tokens (
    token_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    token_string VARCHAR(512),
    expiry_date TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_staff TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_configurations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON notification_settings TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON security_tokens TO app_admin;

GRANT SELECT ON employees TO app_user;
GRANT SELECT ON departments TO app_user;
GRANT SELECT ON department_staff TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_members TO app_user;
GRANT SELECT ON project_tasks TO app_user;
GRANT SELECT ON audit_logs TO app_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN administrative_floor INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN device_info VARCHAR(255);
ALTER TABLE user_sessions ADD COLUMN browser_version VARCHAR(100);