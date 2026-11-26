DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS settings;
DROP TABLE IF EXISTS contact_info;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS regions;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name TEXT NOT NULL,
    region_code TEXT UNIQUE NOT NULL
);

CREATE TABLE office_locations (
    office_id SERIAL PRIMARY KEY,
    region_id INTEGER REFERENCES regions(region_id),
    office_name TEXT NOT NULL,
    address TEXT,
    zip_code TEXT,
    is_active BOOLEAN DEFAULT true
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    office_id INTEGER REFERENCES office_locations(office_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title TEXT
);

CREATE TABLE contact_info (
    contact_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    phone_number TEXT,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    home_address TEXT
);

CREATE TABLE settings (
    setting_key TEXT PRIMARY KEY,
    setting_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type TEXT,
    performed_by TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected TEXT,
    row_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON regions TO analyst_user;
GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN ssn_hash TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT false;
ALTER TABLE employees ADD COLUMN primary_language TEXT DEFAULT 'en';
ALTER TABLE employees ADD COLUMN preferred_pronouns TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN project_lead_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT false;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN core_business_unit TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE regions ADD COLUMN country_code TEXT;
ALTER TABLE regions ADD COLUMN time_zone TEXT;
ALTER TABLE regions ADD COLUMN weather_station_id TEXT;
ALTER TABLE regions ADD COLUMN operational_hours_start TIME;
ALTER TABLE regions ADD COLUMN operational_hours_end TIME;
ALTER TABLE contact_info ADD COLUMN slack_handle TEXT;
ALTER TABLE contact_info ADD COLUMN github_username TEXT;
ALTER TABLE contact_info ADD COLUMN linkedin_url TEXT;
ALTER TABLE contact_info ADD COLUMN personal_email TEXT;
ALTER TABLE contact_info ADD COLUMN mailing_preference TEXT;

GRANT ALL PRIVILEGES ON TABLE regions, office_locations, departments, employees, contact_info, settings, audit_logs, projects, project_tasks, project_assignments TO manager_role;
GRANT manager_role TO analyst_user;