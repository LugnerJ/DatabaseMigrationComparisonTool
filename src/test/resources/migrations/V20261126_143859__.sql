DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL REFERENCES application_users(user_id),
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(100) DEFAULT 'UTC',
    avatar_url VARCHAR(500)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_by INT REFERENCES application_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES application_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_to INT REFERENCES application_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority INT DEFAULT 1,
    estimated_hours INT,
    actual_hours INT DEFAULT 0,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON application_users TO app_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT ON application_users TO app_viewer;
GRANT SELECT ON user_profiles TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS account_tier VARCHAR(50) DEFAULT 'basic';
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS office_location VARCHAR(200);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS education_degree VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS skills_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tag_label VARCHAR(100);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50) DEFAULT 'pending';
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS home_address TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linkedin_profile VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_status_update TIMESTAMP;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS preferred_theme VARCHAR(50);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_visibility VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS website_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS quality_score INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor FLOAT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_date TIMESTAMP;