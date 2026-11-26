DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_viewer;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_data TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(20)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_title VARCHAR(100),
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES app_users(user_id),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES app_users(user_id),
    status VARCHAR(50) DEFAULT 'pending',
    deadline DATE,
    estimated_hours INTEGER
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_login_ip VARCHAR(45);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS password_hash VARCHAR(500);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS language_code VARCHAR(5) DEFAULT 'en';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS secondary_contact VARCHAR(255);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS bio_metadata TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS login_history_count INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS revenue_goal NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER DEFAULT 0;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tag_categories TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_index INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_number INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS extension_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_hours_start TIME;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_hours_end TIME;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_of_department INTEGER REFERENCES app_users(user_id);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS capacity_count INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS amenity_list TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS maintenance_contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS active_projects_count INTEGER DEFAULT 0;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linkedin_profile TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS github_username VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS skills_list TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS education_history TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS certification_data TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_phone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS home_address TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS work_phone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS dietary_restrictions TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS interests_hobbies TEXT;