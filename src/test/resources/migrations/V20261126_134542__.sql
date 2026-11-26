DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS user_preferences;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS application_config;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_editor;
DROP ROLE IF EXISTS app_viewer;

CREATE TABLE application_config (
    config_id INT PRIMARY KEY,
    config_key VARCHAR(255) NOT NULL,
    config_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE system_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_preferences (
    preference_id INT PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    theme_name VARCHAR(50),
    language_code VARCHAR(10),
    notifications_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE system_audit_logs (
    log_id BIGINT PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    action_type VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    details TEXT
);

CREATE TABLE company_employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    manager_id INT REFERENCES company_employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INT REFERENCES company_departments(dept_id)
);

CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    deadline DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INT,
    assigned_to INT REFERENCES company_employees(employee_id)
);

CREATE TABLE project_memberships (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES company_employees(employee_id),
    role_name VARCHAR(50)
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_editor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_editor;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;

ALTER TABLE system_users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE system_users ADD COLUMN login_count INT DEFAULT 0;
ALTER TABLE company_employees ADD COLUMN email_address VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE user_preferences ADD COLUMN font_size INT;
ALTER TABLE user_preferences ADD COLUMN auto_save BOOLEAN DEFAULT TRUE;
ALTER TABLE application_config ADD COLUMN environment VARCHAR(20);
ALTER TABLE application_config ADD COLUMN version_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE company_departments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN completion_percentage INT;
ALTER TABLE project_milestones ADD COLUMN dependency_id INT;
ALTER TABLE project_memberships ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_memberships ADD COLUMN start_date DATE;
ALTER TABLE system_audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN mobile_number VARCHAR(20);
ALTER TABLE company_employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE user_preferences ADD COLUMN custom_css TEXT;
ALTER TABLE user_preferences ADD COLUMN dashboard_layout TEXT;
ALTER TABLE application_config ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE application_config ADD COLUMN read_only_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN parent_dept_id INT;
ALTER TABLE company_departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN note TEXT;
ALTER TABLE project_milestones ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_memberships ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_memberships ADD COLUMN manager_id INT;
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_audit_logs ADD COLUMN session_id VARCHAR(100);