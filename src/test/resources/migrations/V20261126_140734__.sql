DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS access_control_levels;
DROP TABLE IF EXISTS document_archives;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    head_office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_manager_id INTEGER REFERENCES employees(emp_id),
    status_code VARCHAR(20),
    budget_limit INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN,
    complexity_score INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE TABLE company_metadata (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value TEXT,
    last_updated TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    occurred_at TIMESTAMP,
    user_identity VARCHAR(100),
    description TEXT
);

CREATE TABLE access_control_levels (
    acl_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50),
    permission_mask INTEGER,
    description TEXT
);

CREATE TABLE document_archives (
    doc_id INTEGER PRIMARY KEY,
    file_name VARCHAR(255),
    upload_date TIMESTAMP,
    owner_id INTEGER REFERENCES employees(emp_id),
    classification_level VARCHAR(20)
);

CREATE TABLE system_settings (
    setting_id INTEGER PRIMARY KEY,
    setting_name VARCHAR(100),
    setting_value VARCHAR(255),
    is_locked BOOLEAN
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_metadata TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON access_control_levels TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON document_archives TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_settings TO service_admin;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE company_metadata ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE access_control_levels ADD COLUMN scope_group VARCHAR(50);
ALTER TABLE access_control_levels ADD COLUMN audit_required BOOLEAN;
ALTER TABLE document_archives ADD COLUMN storage_path TEXT;
ALTER TABLE document_archives ADD COLUMN is_encrypted BOOLEAN;
ALTER TABLE system_settings ADD COLUMN category VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN min_value INTEGER;
ALTER TABLE system_settings ADD COLUMN max_value INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(255);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE, 'ENG-01', 101);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 95000, 'Senior Engineer', NULL, 'Jane Doe');
INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 101, 'IN_PROGRESS', 250000, 1, 1, TRUE);
INSERT INTO system_settings VALUES (1, 'MaxConnections', '100', FALSE, 'Performance', 10, 500);
INSERT INTO access_control_levels VALUES (1, 'Admin', 777, 'Full System Access', 'Root', TRUE);