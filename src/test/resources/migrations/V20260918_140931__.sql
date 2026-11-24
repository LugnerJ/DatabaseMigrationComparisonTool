DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    website_url VARCHAR(512),
    hq_address TEXT,
    contact_email VARCHAR(255)
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    dept_code VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    floor_number INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    dept_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_manager BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    biography TEXT,
    linkedin_url VARCHAR(512),
    emergency_contact_phone VARCHAR(50),
    office_room_number VARCHAR(10),
    years_of_experience INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level VARCHAR(20),
    total_budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    status VARCHAR(50),
    assigned_to_employee_id INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_description TEXT
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

ALTER TABLE organizations ADD COLUMN internal_notes TEXT;
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE organizations ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE organizations ADD COLUMN primary_contact_name VARCHAR(255);
ALTER TABLE organizations ADD COLUMN fiscal_year_start VARCHAR(5);
ALTER TABLE organizations ADD COLUMN legal_entity_type VARCHAR(50);
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE organizations ADD COLUMN country_iso VARCHAR(3);
ALTER TABLE organizations ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE organizations ADD COLUMN parent_organization_id INTEGER;

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN building_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_office VARCHAR(50);
ALTER TABLE departments ADD COLUMN communication_channel VARCHAR(100);
ALTER TABLE departments ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN management_tier INTEGER;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN residency_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_residence_country VARCHAR(100);

ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(512);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN kpi_goal_string VARCHAR(500);

ALTER TABLE audit_logs ADD COLUMN change_summary TEXT;
ALTER TABLE audit_logs ADD COLUMN previous_value_snapshot TEXT;
ALTER TABLE audit_logs ADD COLUMN new_value_snapshot TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN affected_rows INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN environment_name VARCHAR(50)