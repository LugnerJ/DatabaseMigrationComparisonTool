DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS organization_structure;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS access_records;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE organization_structure (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    parent_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name TEXT UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    head_count INTEGER DEFAULT 0
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary_grade INTEGER,
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_code TEXT UNIQUE NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    start_date DATE,
    deadline DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    status TEXT DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES project_metadata(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name TEXT NOT NULL,
    category TEXT,
    acquisition_date DATE,
    depreciation_rate REAL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    performed_by TEXT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE access_records (
    record_id SERIAL PRIMARY KEY,
    user_identifier TEXT,
    access_time TIMESTAMP WITH TIME ZONE,
    ip_address TEXT,
    status_code INTEGER
);

CREATE TABLE system_settings (
    setting_key TEXT PRIMARY KEY,
    setting_value TEXT,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT ON TABLE project_tasks, audit_logs TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE departments ADD COLUMN regional_code TEXT;
ALTER TABLE project_metadata ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_metadata ADD COLUMN stakeholder_email TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT FALSE;
ALTER TABLE company_assets ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE company_assets ADD COLUMN storage_location TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level TEXT;
ALTER TABLE audit_logs ADD COLUMN affected_table TEXT;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Data Science', 3000000.00, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 2000000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 2, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date) VALUES ('Alice', 'Brown', 'abrown@corp.com', 3, '2019-11-05');

INSERT INTO project_metadata (project_code, description, priority_level) VALUES ('PRJ-001', 'Cloud Migration', 1);
INSERT INTO project_metadata (project_code, description, priority_level) VALUES ('PRJ-002', 'Data Lake Implementation', 2);

INSERT INTO system_settings (setting_key, setting_value) VALUES ('MAX_RETRIES', '5');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('TIMEOUT_SECONDS', '30');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('ENABLE_LOGGING', 'true');