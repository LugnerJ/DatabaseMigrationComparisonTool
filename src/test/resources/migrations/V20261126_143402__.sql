DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_roles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS auditor_user;
DROP ROLE IF EXISTS data_entry_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key VARCHAR(100),
    value VARCHAR(1000),
    version_tag VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_user VARCHAR(100),
    action_type VARCHAR(50),
    target_table VARCHAR(100),
    details TEXT
);

CREATE TABLE configuration_settings (
    config_id SERIAL PRIMARY KEY,
    setting_name VARCHAR(255),
    setting_value VARCHAR(255),
    last_updated TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    bio TEXT,
    theme_preference VARCHAR(50),
    login_count INTEGER DEFAULT 0
);

CREATE TABLE system_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100),
    permission_level INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON audit_logs TO auditor_user;
GRANT SELECT, INSERT ON project_tasks TO data_entry_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE system_roles ADD COLUMN description TEXT;

INSERT INTO departments (name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (name, office_location) VALUES ('Human Resources', 'Building B');
INSERT INTO departments (name, office_location) VALUES ('Finance', 'Building C');
INSERT INTO system_roles (role_name, permission_level) VALUES ('Admin', 10);
INSERT INTO system_roles (role_name, permission_level) VALUES ('User', 1);
INSERT INTO configuration_settings (setting_name, setting_value) VALUES ('MAX_LOGIN_ATTEMPTS', '5');
INSERT INTO configuration_settings (setting_name, setting_value) VALUES ('MAINTENANCE_MODE', 'OFF');

ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN action_type SET NOT NULL;

INSERT INTO company_metadata (key, value, category) VALUES ('Company_Name', 'Global Corp', 'Global');
INSERT INTO company_metadata (key, value, category) VALUES ('Region', 'North America', 'Regional');
INSERT INTO company_metadata (key, value, category) VALUES ('Currency', 'USD', 'Finance');

INSERT INTO audit_logs (actor_user, action_type, target_table) VALUES ('admin', 'CREATE', 'projects');
INSERT INTO audit_logs (actor_user, action_type, target_table) VALUES ('admin', 'CREATE', 'employees');
INSERT INTO audit_logs (actor_user, action_type, target_table) VALUES ('admin', 'CREATE', 'departments');

INSERT INTO user_profiles (username, bio, theme_preference) VALUES ('jdoe', 'System Administrator', 'Dark');
INSERT INTO user_profiles (username, bio, theme_preference) VALUES ('asmith', 'Data Analyst', 'Light');

GRANT manager_role TO auditor_user;
GRANT analyst_role TO data_entry_user;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_log_time ON audit_logs(log_time);
CREATE INDEX idx_user_name ON user_profiles(username);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_proj_title ON projects(title);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_task_assign ON project_tasks(assigned_to);
CREATE INDEX idx_member_emp ON project_members(employee_id);