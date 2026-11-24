DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS metadata_tags;
DROP TABLE IF EXISTS document_versions;
DROP TABLE IF EXISTS documents;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    capacity INTEGER DEFAULT 100,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    user_performed VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    updated_by VARCHAR(100)
);

CREATE TABLE documents (
    doc_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    content TEXT,
    created_by INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE document_versions (
    version_id SERIAL PRIMARY KEY,
    doc_id INTEGER REFERENCES documents(doc_id),
    version_number INTEGER,
    summary TEXT
);

CREATE TABLE metadata_tags (
    tag_id SERIAL PRIMARY KEY,
    tag_name VARCHAR(100),
    doc_id INTEGER REFERENCES documents(doc_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON office_locations TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_settings TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON documents TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON document_versions TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON metadata_tags TO project_manager_user;

GRANT SELECT ON office_locations TO viewer_user;
GRANT SELECT ON departments TO viewer_user;
GRANT SELECT ON employees TO viewer_user;
GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON project_members TO viewer_user;
GRANT SELECT ON project_tasks TO viewer_user;
GRANT SELECT ON documents TO viewer_user;
GRANT SELECT ON document_versions TO viewer_user;
GRANT SELECT ON metadata_tags TO viewer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE documents ADD COLUMN last_modified_date TIMESTAMP;
ALTER TABLE documents ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE office_locations ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);

INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('max_connections', '100', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('timeout_seconds', '300', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('region', 'US-EAST', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('theme', 'dark', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('language', 'en_US', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('retention_days', '365', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('backup_enabled', 'true', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('max_retry', '3', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('api_enabled', 'true', 'admin')