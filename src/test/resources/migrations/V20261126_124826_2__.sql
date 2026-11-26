DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id),
    budget_allocated NUMERIC(15, 2),
    description TEXT,
    created_by VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    priority_level VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    percentage_allocation INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_time TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45)
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE,
    description TEXT,
    permissions_mask INTEGER,
    is_system_role BOOLEAN
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    category VARCHAR(50),
    is_editable BOOLEAN
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE system_settings ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN version_number VARCHAR(20);
ALTER TABLE system_settings ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN min_value INTEGER;
ALTER TABLE system_settings ADD COLUMN max_value INTEGER;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Human Resources', 'Building B', 1000000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Marketing', 'Building C', 2500000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22');
INSERT INTO user_roles (role_name, description, permissions_mask) VALUES ('ADMIN', 'Full system access', 65535);
INSERT INTO user_roles (role_name, description, permissions_mask) VALUES ('VIEWER', 'Read only access', 1);
INSERT INTO system_settings (setting_key, setting_value, category) VALUES ('APP_NAME', 'EnterpriseManager', 'CORE');
INSERT INTO system_settings (setting_key, setting_value, category) VALUES ('TIMEOUT_MINS', '30', 'SECURITY');
INSERT INTO system_settings (setting_key, setting_value, category) VALUES ('MAX_LOGIN_ATTEMPTS', '5', 'SECURITY');