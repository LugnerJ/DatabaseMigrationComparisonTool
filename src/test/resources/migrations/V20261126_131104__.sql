DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    manager_email VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    office_room VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    priority VARCHAR(20),
    estimated_completion_days INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    internal_notes TEXT,
    category VARCHAR(50)
);

CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_id INTEGER REFERENCES tasks(id),
    entry_date DATE NOT NULL,
    duration_minutes INTEGER,
    description TEXT,
    approval_status VARCHAR(20),
    submitted_at TIMESTAMP WITH TIME ZONE,
    approved_by_manager_id INTEGER,
    log_type VARCHAR(20),
    location_code VARCHAR(10)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage INTEGER,
    is_primary BOOLEAN DEFAULT FALSE,
    notes TEXT,
    contract_reference VARCHAR(100),
    security_clearance_level INTEGER
);

CREATE TABLE company_metadata (
    key VARCHAR(100) PRIMARY KEY,
    value_text TEXT,
    value_int INTEGER,
    last_updated TIMESTAMP WITH TIME ZONE,
    version_number INTEGER,
    environment VARCHAR(50),
    is_locked BOOLEAN
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_entries TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;

ALTER TABLE departments ADD COLUMN internal_code_v2 VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE time_entries ADD COLUMN is_remote BOOLEAN;
ALTER TABLE time_entries ADD COLUMN device_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN access_key VARCHAR(255);
ALTER TABLE company_metadata ADD COLUMN created_by VARCHAR(100);
ALTER TABLE company_metadata ADD COLUMN audit_log_enabled BOOLEAN;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Support', 'SPT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('IT', 'ITD');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('R&D', 'RDN');

INSERT INTO company_metadata (key, value_text, value_int, version_number) VALUES ('setup_date', '2023-10-01', 1, 1);
INSERT INTO company_metadata (key, value_text, value_int, version_number) VALUES ('max_users', '1000', 1000, 1);
INSERT INTO company_metadata (key, value_text, value_int, version_number) VALUES ('default_lang', 'en-US', 0, 1);
INSERT INTO company_metadata (key, value_text, value_int, version_number) VALUES ('compliance_mode', 'strict', 1, 1);
INSERT INTO company_metadata (key, value_text, value_int, version_number) VALUES ('server_region', 'us-east', 1, 1);