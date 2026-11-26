DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS activity_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS configuration_values;
DROP TABLE IF EXISTS audit_trail;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_count INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE activity_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    is_enabled BOOLEAN DEFAULT TRUE,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE configuration_values (
    config_id SERIAL PRIMARY KEY,
    category VARCHAR(50),
    param_name VARCHAR(100),
    param_value VARCHAR(255),
    version_number INTEGER DEFAULT 1
);

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    event_data TEXT,
    created_by VARCHAR(100),
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, employees, projects, project_tasks, project_members TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_members TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role, analyst_role;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');

INSERT INTO system_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('timeout_seconds', '30');

INSERT INTO configuration_values (category, param_name, param_value) VALUES ('UI', 'theme', 'dark');
INSERT INTO configuration_values (category, param_name, param_value) VALUES ('UI', 'font_size', '14');
INSERT INTO configuration_values (category, param_name, param_value) VALUES ('API', 'retries', '3');
INSERT INTO configuration_values (category, param_name, param_value) VALUES ('API', 'timeout', '5000');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE activity_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE configuration_values ADD COLUMN created_by VARCHAR(100) DEFAULT 'system';
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE audit_trail ADD COLUMN ip_address VARCHAR(45);

INSERT INTO activity_logs (action_type, target_table, performed_by) VALUES ('CREATE_TABLE', 'all', 'migration_script');
INSERT INTO activity_logs (action_type, target_table, performed_by) VALUES ('GRANT_PERMS', 'roles', 'migration_script');
INSERT INTO activity_logs (action_type, target_table, performed_by) VALUES ('SEED_DATA', 'departments', 'migration_script');
INSERT INTO activity_logs (action_type, target_table, performed_by) VALUES ('SEED_DATA', 'settings', 'migration_script');
INSERT INTO activity_logs (action_type, target_table, performed_by) VALUES ('ALTER_TABLE', 'employees', 'migration_script');
INSERT INTO activity_logs (action_type, target_table, performed_by) VALUES ('ALTER_TABLE', 'projects', 'migration_script');
INSERT INTO activity_logs (action_type, target_table, performed_by) VALUES ('ALTER_TABLE', 'audit', 'migration_script');

GRANT analyst_role TO app_user;
GRANT manager_role TO app_user;

CREATE VIEW active_projects AS SELECT * FROM projects WHERE is_archived = FALSE;
CREATE VIEW high_salary_employees AS SELECT * FROM employees WHERE salary > 100000;
CREATE VIEW department_stats AS SELECT dept_id, COUNT(*) as emp_count FROM employees GROUP BY dept_id;

INSERT INTO audit_trail (event_name, event_data, created_by) VALUES ('MIGRATION_COMPLETED', 'Database structure setup and permissions applied.', 'admin');
INSERT INTO audit_trail (event_name, event_data, created_by) VALUES ('USER_ROLE_ASSIGNED', 'Added app_user to manager_role', 'admin');
INSERT INTO audit_trail (event_name, event_data, created_by) VALUES ('SYSTEM_INIT', 'Default configuration values loaded', 'admin');
INSERT INTO audit_trail (event_name, event_data, created_by) VALUES ('CLEANUP_TASKS', 'Old tables dropped', 'admin');
INSERT INTO audit_trail (event_name, event_data, created_by) VALUES ('INDEXING_PHASE', 'Standard indexing sequence started', 'admin');
INSERT INTO audit_trail (event_name, event_data, created_by) VALUES ('VALIDATION', 'Schema constraints verified', 'admin');
INSERT INTO audit_trail (event_name, event_data, created_by) VALUES ('POST_SETUP', 'Ready for application access', 'admin')