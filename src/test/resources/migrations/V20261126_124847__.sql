DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    founded_year INT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    office_location VARCHAR(255)
);

CREATE TABLE system_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status VARCHAR(20),
    last_login TIMESTAMP,
    failed_attempts INT DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    preferences TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    owner_id INT REFERENCES system_users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority INT,
    tags TEXT[]
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES system_users(user_id),
    task_name VARCHAR(255),
    details TEXT,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT,
    is_milestone BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS industry_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS account_tier VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS permissions_level INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(512);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS incorporation_date DATE;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS floor_number INT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_question TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS access_scope VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS due_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS education_details TEXT;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS revenue_annual NUMERIC(18, 2);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS certifications TEXT;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS headquarters_address TEXT;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS custom_settings TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS stock_ticker VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS manager_user_id INT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_primary VARCHAR(20);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS contact_phone VARCHAR(30);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS building_code VARCHAR(10);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archival_reason TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS accessibility_mode BOOLEAN DEFAULT FALSE;