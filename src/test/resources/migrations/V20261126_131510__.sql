DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_code VARCHAR(50),
    manager_id INTEGER,
    office_location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    task_category VARCHAR(50),
    complexity_score INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    entity_type VARCHAR(50),
    entity_id INTEGER,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    notes TEXT
);

CREATE TABLE system_settings (
    key_name VARCHAR(100) PRIMARY KEY,
    value_data VARCHAR(255),
    last_modified_by VARCHAR(100),
    last_modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE departments ADD COLUMN secondary_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE departments ADD COLUMN compliance_level INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN country_of_origin VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(512);
ALTER TABLE projects ADD COLUMN contingency_fund INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN server_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_frequency_days INTEGER;

INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('app_version', '2.4.1', 'admin');
INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('max_connections', '100', 'admin');
INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('data_retention_days', '365', 'admin');
INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('enable_telemetry', 'true', 'admin');
INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('default_currency', 'USD', 'admin');
INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('api_timeout_ms', '5000', 'admin');
INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('log_level', 'INFO', 'admin');
INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('site_name', 'EnterpriseCore', 'admin');
INSERT INTO system_settings (key_name, value_data, last_modified_by) VALUES ('theme_mode', 'dark', 'admin');