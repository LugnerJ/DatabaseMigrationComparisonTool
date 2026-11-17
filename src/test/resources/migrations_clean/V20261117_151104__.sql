DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    founded_date DATE,
    registration_number VARCHAR(100) UNIQUE,
    tax_identifier VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    headcount INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_type VARCHAR(50),
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    biography TEXT,
    date_of_birth DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_role VARCHAR(100),
    hours_allocated INTEGER DEFAULT 0,
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_name VARCHAR(255),
    complexity_score INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    comments TEXT
);

GRANT SELECT, INSERT, UPDATE ON companies TO application_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT ON companies TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE companies ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN social_media_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE project_members ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE companies ADD COLUMN country_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE system_users ADD COLUMN security_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE companies ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER;
ALTER TABLE user_profiles ADD COLUMN nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE companies ADD COLUMN ceo_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE companies ADD COLUMN headquarters_address TEXT;
ALTER TABLE company_departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE system_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE user_profiles ADD COLUMN hobbies TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN task_type_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50)