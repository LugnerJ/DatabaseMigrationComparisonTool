DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS vendor_contracts;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS report_viewer;
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(100),
    floor_count INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id)
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    user_identity VARCHAR(100),
    timestamp_val TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE configuration_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE client_contacts (
    contact_id INTEGER PRIMARY KEY,
    client_name VARCHAR(150),
    contact_email VARCHAR(150),
    phone_number VARCHAR(20),
    last_contact_date DATE
);
CREATE TABLE vendor_contracts (
    contract_id INTEGER PRIMARY KEY,
    vendor_name VARCHAR(150),
    start_date DATE,
    expiry_date DATE,
    contract_value NUMERIC(15, 2),
    is_renewable BOOLEAN
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT, UPDATE ON project_tasks TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN office_building_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN is_remote_worker BOOLEAN;
ALTER TABLE employee_details ADD COLUMN home_city VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN certification_count INTEGER;
ALTER TABLE employee_details ADD COLUMN last_review_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack_secondary VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN delivery_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN requires_travel BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN affected_table VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN is_critical BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN reference_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN primary_function VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN last_renovation_year INTEGER;
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('app_mode', 'production');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('timeout_ms', '5000');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('retry_attempts', '3');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('cache_enabled', 'true');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('log_level', 'info');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('timezone', 'UTC');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('encoding', 'UTF-8');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');
INSERT INTO configuration_settings (setting_key, setting_value) VALUES ('schema_version', '2.0.1');