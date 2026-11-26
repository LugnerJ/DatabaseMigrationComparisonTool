DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS reporting_user;
CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    security_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    timezone VARCHAR(50),
    avatar_url VARCHAR(500),
    is_verified BOOLEAN DEFAULT FALSE,
    birth_date DATE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES user_accounts(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active_status BOOLEAN DEFAULT TRUE,
    access_token VARCHAR(255)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    completion_percentage INTEGER DEFAULT 0,
    assigned_to INTEGER REFERENCES user_accounts(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    comment_text TEXT,
    is_private BOOLEAN DEFAULT FALSE,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    edit_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    assignment_notes TEXT
);
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS salt_value VARCHAR(128);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS password_hash VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS language_code VARCHAR(5) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS base_template_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS block_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_access VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notification_settings VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_activity_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS member_rating INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS custom_permissions TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS street_address VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS state_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS zip_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS country VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS social_media_link VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS employment_start_date DATE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS classification_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS shift_hours DECIMAL(5, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocation_percent INTEGER;