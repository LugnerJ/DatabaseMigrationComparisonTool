DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS project_auditor;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    internal_ref_id VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES company_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    emergency_contact_phone VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    avatar_url VARCHAR(500)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    manager_id INTEGER REFERENCES company_users(user_id),
    budget_allocation NUMERIC(15, 2),
    location_city VARCHAR(100),
    office_floor INTEGER,
    is_operational BOOLEAN DEFAULT TRUE,
    created_by_user VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    estimated_hours INTEGER,
    status_code VARCHAR(20),
    assigned_dept_id INTEGER REFERENCES company_departments(dept_id),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES company_users(user_id),
    role_description VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES company_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completion_percentage INTEGER,
    task_priority VARCHAR(10),
    is_blocked BOOLEAN DEFAULT FALSE,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON company_users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;

GRANT SELECT ON company_users TO project_auditor;
GRANT SELECT ON user_profiles TO project_auditor;
GRANT SELECT ON company_departments TO project_auditor;
GRANT SELECT ON projects TO project_auditor;
GRANT SELECT ON project_members TO project_auditor;
GRANT SELECT ON project_tasks TO project_auditor;

ALTER TABLE company_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE company_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE company_users ADD COLUMN preferred_theme VARCHAR(50);
ALTER TABLE company_users ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE company_users ADD COLUMN signature_text TEXT;
ALTER TABLE company_users ADD COLUMN ip_whitelist VARCHAR(100);
ALTER TABLE company_users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE company_users ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_users ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE company_users ADD COLUMN is_mfa_enabled BOOLEAN;
ALTER TABLE company_users ADD COLUMN mfa_secret_key VARCHAR(255);
ALTER TABLE company_users ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_users ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE company_users ADD COLUMN user_group_id INTEGER;
ALTER TABLE company_users ADD COLUMN employee_id_string VARCHAR(50);
ALTER TABLE company_users ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE company_users ADD COLUMN contract_expiry_date DATE;
ALTER TABLE company_users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE company_users ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE company_users ADD COLUMN alternative_phone_number VARCHAR(20);
ALTER TABLE company_users ADD COLUMN linkedin_profile_url VARCHAR(500);
ALTER TABLE company_users ADD COLUMN github_profile_url VARCHAR(500);
ALTER TABLE company_users ADD COLUMN skills_summary TEXT;
ALTER TABLE company_users ADD COLUMN certifications TEXT;
ALTER TABLE company_users ADD COLUMN education_history TEXT;
ALTER TABLE company_users ADD COLUMN employment_history TEXT;
ALTER TABLE company_users ADD COLUMN reference_contacts TEXT;
ALTER TABLE company_users ADD COLUMN hobbies TEXT;
ALTER TABLE company_users ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE company_users ADD COLUMN blog_url VARCHAR(500);
ALTER TABLE company_users ADD COLUMN portfolio_url VARCHAR(500);
ALTER TABLE company_users ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE company_users ADD COLUMN display_name VARCHAR(200);
ALTER TABLE company_users ADD COLUMN external_id_provider VARCHAR(50);
ALTER TABLE company_users ADD COLUMN tenant_id VARCHAR(50);
ALTER TABLE company_users ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE company_users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE company_users ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_users ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE company_users ADD COLUMN account_locked_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_users ADD COLUMN audit_notes TEXT;
ALTER TABLE company_users ADD COLUMN user_type_code VARCHAR(10);
ALTER TABLE company_users ADD COLUMN status_reason_code VARCHAR(50);
ALTER TABLE company_users ADD COLUMN login_attempts_reset_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_users ADD COLUMN home_address TEXT;
ALTER TABLE company_users ADD COLUMN city VARCHAR(100);
ALTER TABLE company_users ADD COLUMN state VARCHAR(100);
ALTER TABLE company_users ADD COLUMN country VARCHAR(100);
ALTER TABLE company_users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE company_users ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE company_users ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE company_users ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE company_users ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE company_users ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE company_users ADD COLUMN hardware_asset_tag VARCHAR(50);
ALTER TABLE company_users ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE company_users ADD COLUMN access_logs_retention_days INTEGER;
ALTER TABLE company_users ADD COLUMN data_retention_policy_id VARCHAR(50)