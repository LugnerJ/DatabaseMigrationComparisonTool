DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_credentials;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_analyst;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    industry TEXT,
    established_date DATE,
    revenue_usd NUMERIC(18, 2),
    is_active BOOLEAN DEFAULT TRUE,
    website_url TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name TEXT NOT NULL,
    floor_number INTEGER,
    budget_allocation NUMERIC(15, 2),
    department_head_name TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_id INTEGER REFERENCES company_departments(department_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url TEXT,
    emergency_contact_phone TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_credentials (
    credential_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    is_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority_level INTEGER,
    budget_limit NUMERIC(15, 2),
    manager_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_urgent BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO app_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON user_credentials TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;

GRANT SELECT ON companies TO app_analyst;
GRANT SELECT ON company_departments TO app_analyst;
GRANT SELECT ON employees TO app_analyst;
GRANT SELECT ON employee_profiles TO app_analyst;
GRANT SELECT ON projects TO app_analyst;
GRANT SELECT ON project_members TO app_analyst;
GRANT SELECT ON project_tasks TO app_analyst;

ALTER TABLE companies ADD COLUMN region_code TEXT;
ALTER TABLE employees ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE companies ADD COLUMN registration_number TEXT;
ALTER TABLE company_departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN category_tag TEXT;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_type TEXT;
ALTER TABLE companies ADD COLUMN contact_person TEXT;
ALTER TABLE company_departments ADD COLUMN extension_number INTEGER;
ALTER TABLE employees ADD COLUMN work_phone TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE companies ADD COLUMN tax_id_number TEXT;
ALTER TABLE company_departments ADD COLUMN reporting_line TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN client_reference_id TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE companies ADD COLUMN headquarters_city TEXT;
ALTER TABLE company_departments ADD COLUMN shift_pattern TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE companies ADD COLUMN legal_entity_type TEXT;
ALTER TABLE company_departments ADD COLUMN access_level_required INTEGER;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_id TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE company_departments ADD COLUMN building_name TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10,2);
ALTER TABLE companies ADD COLUMN compliance_rating INTEGER;
ALTER TABLE company_departments ADD COLUMN power_consumption_units INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_id INTEGER;