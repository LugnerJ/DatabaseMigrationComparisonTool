DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS system_configuration;
DROP TABLE IF EXISTS user_account_meta;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INT DEFAULT 1
);
CREATE TABLE user_account_meta (
    meta_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES application_users(user_id),
    theme_preference VARCHAR(50),
    language_code VARCHAR(10),
    last_login_attempt TIMESTAMP WITH TIME ZONE
);
CREATE TABLE system_configuration (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_payload VARCHAR(2000),
    executed_by VARCHAR(255),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    hire_date DATE,
    department_code VARCHAR(20),
    salary_grade INT
);
CREATE TABLE company_departments (
    dept_code VARCHAR(20) PRIMARY KEY,
    dept_name VARCHAR(255),
    manager_id INT,
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES application_users(user_id),
    role_description VARCHAR(100)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    assigned_to INT REFERENCES application_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text VARCHAR(4000),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employee_profiles(employee_id),
    assigned_date DATE DEFAULT CURRENT_DATE
);
ALTER TABLE application_users ADD COLUMN bio VARCHAR(1000);
ALTER TABLE application_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN project_description VARCHAR(2000);
ALTER TABLE projects ADD COLUMN priority_score INT DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN location VARCHAR(255);
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
INSERT INTO application_users (username, email, access_level) VALUES ('admin_root', 'admin@internal.com', 99);
INSERT INTO system_configuration (config_key, config_value, updated_at) VALUES ('MAX_RETRIES', '5', CURRENT_TIMESTAMP);
INSERT INTO system_configuration (config_key, config_value, updated_at) VALUES ('ENCRYPTION_MODE', 'AES_256', CURRENT_TIMESTAMP);
INSERT INTO system_configuration (config_key, config_value, updated_at) VALUES ('TIMEOUT_SECONDS', '30', CURRENT_TIMESTAMP);
INSERT INTO projects (project_name, status, budget) VALUES ('ALPHA_INIT', 'PLANNED', 50000.00);
INSERT INTO projects (project_name, status, budget) VALUES ('BETA_STAGING', 'IN_PROGRESS', 120000.50);
INSERT INTO projects (project_name, status, budget) VALUES ('GAMMA_PROD', 'COMPLETED', 250000.00);
INSERT INTO company_departments (dept_code, dept_name, budget_limit) VALUES ('HR', 'Human Resources', 100000.00);
INSERT INTO company_departments (dept_code, dept_name, budget_limit) VALUES ('IT', 'Information Technology', 500000.00);
INSERT INTO company_departments (dept_code, dept_name, budget_limit) VALUES ('FIN', 'Finance', 300000.00);
INSERT INTO employee_profiles (full_name, hire_date, department_code) VALUES ('Alice Smith', '2020-01-15', 'IT');
INSERT INTO employee_profiles (full_name, hire_date, department_code) VALUES ('Bob Jones', '2021-03-22', 'HR');
INSERT INTO employee_profiles (full_name, hire_date, department_code) VALUES ('Charlie Davis', '2019-11-05', 'FIN');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Setup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Configuration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Database Migration', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'API Integration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Final Audit', 1);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Task started by user');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Dependencies checked');
INSERT INTO task_comments (task_id, comment_text) VALUES (2, 'Waiting for production access');
INSERT INTO task_comments (task_id, comment_text) VALUES (3, 'Migration script ready');
INSERT INTO task_comments (task_id, comment_text) VALUES (4, 'Need more documentation');
INSERT INTO task_comments (task_id, comment_text) VALUES (5, 'Verified by supervisor');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('LOGIN_ATTEMPT', 'User admin_root');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('PROJECT_CREATION', 'Project ALPHA_INIT created');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('CONFIG_CHANGE', 'MAX_RETRIES updated to 5');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('TASK_COMMENT', 'Task 1 comment added');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('USER_UPDATE', 'Access level updated');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('DEPT_CREATION', 'Department IT initialized');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('DEPT_CREATION', 'Department HR initialized');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('DEPT_CREATION', 'Department FIN initialized');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('DB_READY', 'System tables migrated');
INSERT INTO system_audit_logs (event_type, event_payload) VALUES ('MAINTENANCE', 'Routine housekeeping');