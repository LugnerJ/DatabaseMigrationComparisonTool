DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_credentials;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name TEXT NOT NULL,
    founded_date DATE,
    registration_number TEXT UNIQUE,
    tax_id TEXT,
    headquarters_address TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    department_name TEXT NOT NULL,
    manager_name TEXT,
    budget NUMERIC(15, 2),
    floor_number INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    department_id INT REFERENCES company_departments(department_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    status TEXT DEFAULT 'active'
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    social_handle TEXT,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    linkedin_url TEXT,
    preferred_language TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name TEXT NOT NULL,
    owner_id INT REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level INT,
    status TEXT
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_in_project TEXT,
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT
);

CREATE TABLE user_credentials (
    credential_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    last_login TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE,
    failed_attempts INT DEFAULT 0
);

CREATE TABLE system_logs (
    log_id INT PRIMARY KEY,
    log_level TEXT,
    message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_module TEXT,
    machine_name TEXT
);

CREATE TABLE audit_trails (
    audit_id INT PRIMARY KEY,
    table_name TEXT,
    record_id INT,
    action_type TEXT,
    performed_by TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_credentials TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_trails TO app_admin;

GRANT SELECT ON companies TO app_read_only;
GRANT SELECT ON company_departments TO app_read_only;
GRANT SELECT ON employees TO app_read_only;
GRANT SELECT ON employee_profiles TO app_read_only;
GRANT SELECT ON projects TO app_read_only;
GRANT SELECT ON project_members TO app_read_only;
GRANT SELECT ON project_tasks TO app_read_only;
GRANT SELECT ON system_logs TO app_read_only;

ALTER TABLE companies ADD COLUMN internal_code TEXT;
ALTER TABLE company_departments ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE projects ADD COLUMN version_number INT;
ALTER TABLE system_logs ADD COLUMN severity_code INT;
ALTER TABLE user_credentials ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trails ADD COLUMN transaction_id TEXT;
ALTER TABLE employee_profiles ADD COLUMN personal_email TEXT;
ALTER TABLE project_members ADD COLUMN hours_dedicated INT;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE company_departments ADD COLUMN office_building TEXT;
ALTER TABLE employees ADD COLUMN supervisor_id INT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE system_logs ADD COLUMN request_id TEXT;
ALTER TABLE user_credentials ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE audit_trails ADD COLUMN environment TEXT;
ALTER TABLE employee_profiles ADD COLUMN hobby_list TEXT;
ALTER TABLE project_members ADD COLUMN access_level TEXT;