DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_logs;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS application_settings;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER
);

CREATE TABLE department_employees (
    record_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_worked INTEGER
);

CREATE TABLE user_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_performed TEXT,
    timestamp TIMESTAMP
);

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    row_id INTEGER,
    change_description TEXT,
    executed_by VARCHAR(100)
);

CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(255),
    config_value VARCHAR(255),
    is_enabled BOOLEAN
);

CREATE TABLE application_settings (
    setting_id SERIAL PRIMARY KEY,
    setting_name VARCHAR(255),
    setting_value TEXT,
    last_updated TIMESTAMP
);

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON department_employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT ON audit_trail TO data_analyst_user;

GRANT ALL PRIVILEGES ON departments TO project_manager_user;
GRANT ALL PRIVILEGES ON employees TO project_manager_user;
GRANT ALL PRIVILEGES ON projects TO project_manager_user;
GRANT ALL PRIVILEGES ON project_members TO project_manager_user;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO project_manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN status VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE department_employees ADD COLUMN is_active BOOLEAN;
ALTER TABLE audit_trail ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE user_logs ADD COLUMN severity_level VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE application_settings ADD COLUMN category VARCHAR(100);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000);
INSERT INTO projects (title, priority_level) VALUES ('Cloud Migration', 1);
INSERT INTO projects (title, priority_level) VALUES ('Mobile App Redesign', 2);
INSERT INTO project_tasks (project_id, description, estimated_hours) VALUES (1, 'Database Schema Update', 40);
INSERT INTO project_tasks (project_id, description, estimated_hours) VALUES (1, 'API Documentation', 20);
INSERT INTO project_tasks (project_id, description, estimated_hours) VALUES (2, 'UI Prototyping', 60);
INSERT INTO system_configurations (config_key, config_value, is_enabled) VALUES ('maintenance_mode', 'false', false);
INSERT INTO system_configurations (config_key, config_value, is_enabled) VALUES ('max_connections', '100', true);
INSERT INTO application_settings (setting_name, setting_value) VALUES ('theme', 'dark');
INSERT INTO application_settings (setting_name, setting_value) VALUES ('timezone', 'UTC');