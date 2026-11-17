DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_credentials;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    tax_identifier TEXT NOT NULL,
    founded_date DATE,
    contact_email TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name TEXT NOT NULL,
    department_code TEXT,
    head_of_department TEXT,
    office_location TEXT,
    budget_allocated DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status TEXT,
    manager_name TEXT,
    is_billable BOOLEAN,
    estimated_cost DECIMAL(15, 2),
    actual_cost DECIMAL(15, 2),
    version_label TEXT
);

CREATE TABLE user_credentials (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    hashed_password TEXT NOT NULL,
    last_login TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_credentials(user_id),
    first_name TEXT,
    last_name TEXT,
    date_of_birth DATE,
    phone_number TEXT,
    address_line_1 TEXT,
    address_line_2 TEXT,
    postal_code TEXT,
    country_code TEXT,
    job_title TEXT,
    department_id INTEGER REFERENCES company_departments(department_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_credentials(user_id),
    role_name TEXT,
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate DECIMAL(10, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to_user_id INTEGER REFERENCES user_credentials(user_id),
    title TEXT NOT NULL,
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    effort_hours INTEGER,
    category TEXT,
    severity_rank INTEGER
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO service_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_manager;
GRANT SELECT ON companies TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS registration_number TEXT;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS website_url TEXT;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS verification_status TEXT;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS password_expiry_date TIMESTAMP;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS mfa_secret TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact_phone TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS preferred_language TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS weekly_capacity_hours INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS assigned_location TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_remote_worker BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_updated_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_completion_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS funding_source TEXT;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS industry_sector TEXT;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS employee_count INTEGER;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS parent_department_id INTEGER;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS facility_code TEXT;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS user_uuid UUID;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS social_security_hash TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS start_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS end_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notes_on_delay TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_status TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approved_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_date TIMESTAMP;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS legal_status TEXT;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS headquarters_address TEXT;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS is_operational BOOLEAN;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS business_unit_code TEXT;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS login_count INTEGER;
ALTER TABLE user_credentials ADD COLUMN IF NOT EXISTS last_ip_address TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS secondary_email TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS bio_description TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS cost_center_code TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS allocation_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_billable_task BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS billing_rate_multiplier DECIMAL(5, 2);