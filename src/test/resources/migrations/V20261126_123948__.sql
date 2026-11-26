DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE,
    preference_theme VARCHAR(20) DEFAULT 'light',
    locale_code VARCHAR(10) DEFAULT 'en_US',
    timezone_offset INTEGER DEFAULT 0,
    notification_enabled BOOLEAN DEFAULT TRUE,
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    recovery_email VARCHAR(255),
    display_name VARCHAR(100),
    department VARCHAR(100),
    employee_id INTEGER,
    job_title VARCHAR(100),
    manager_id INTEGER,
    hire_date DATE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    website_url VARCHAR(500),
    github_handle VARCHAR(100),
    linkedin_url VARCHAR(500),
    twitter_handle VARCHAR(100),
    physical_address VARCHAR(500),
    phone_number VARCHAR(30),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(30),
    education_history TEXT,
    skills_list TEXT,
    interests TEXT,
    certifications TEXT,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES system_users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_template BOOLEAN DEFAULT FALSE,
    parent_project_id INTEGER,
    tags TEXT[],
    repo_url VARCHAR(500),
    documentation_url VARCHAR(500),
    client_name VARCHAR(200),
    client_contact VARCHAR(200),
    risk_level VARCHAR(20) DEFAULT 'low',
    phase VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    status VARCHAR(50) DEFAULT 'todo',
    priority INTEGER DEFAULT 2,
    dependency_task_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE,
    resolution_note TEXT,
    category VARCHAR(50),
    environment VARCHAR(50),
    verification_required BOOLEAN DEFAULT TRUE,
    qa_lead_id INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    is_internal BOOLEAN DEFAULT FALSE,
    mentions TEXT[],
    sentiment_score NUMERIC(3, 2),
    edited_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    permissions_mask INTEGER DEFAULT 0,
    allocated_percentage INTEGER DEFAULT 100,
    reports_to INTEGER
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;
GRANT SELECT ON system_users TO app_viewer;
GRANT SELECT ON user_profiles TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE system_users ADD COLUMN mfa_secret VARCHAR(255);
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN audit_log TEXT;
ALTER TABLE tasks ADD COLUMN audit_log TEXT;
ALTER TABLE system_users ALTER COLUMN username SET STATISTICS 100;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE user_profiles ALTER COLUMN bio SET STORAGE EXTENDED;
ALTER TABLE task_comments ALTER COLUMN comment_text SET STORAGE EXTENDED;
ALTER TABLE system_users ALTER COLUMN email SET STORAGE MAIN;
ALTER TABLE projects ADD COLUMN created_by VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE tasks ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_assignments ADD COLUMN assigned_by VARCHAR(50);
ALTER TABLE system_users ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE system_users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN custom_json_data TEXT;
ALTER TABLE projects ADD COLUMN custom_json_data TEXT;
ALTER TABLE tasks ADD COLUMN custom_json_data TEXT;
ALTER TABLE system_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN is_template SET DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN template_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN linkedin_id VARCHAR(100);
ALTER TABLE system_users ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE system_users ALTER COLUMN display_name SET STORAGE EXTENDED;
ALTER TABLE projects ALTER COLUMN description SET STORAGE EXTENDED;
ALTER TABLE tasks ALTER COLUMN task_description SET STORAGE EXTENDED;
ALTER TABLE user_profiles ALTER COLUMN education_history SET STORAGE EXTENDED;
ALTER TABLE task_comments ALTER COLUMN comment_text SET STORAGE EXTENDED;
ALTER TABLE project_assignments ALTER COLUMN note SET STORAGE EXTENDED;
ALTER TABLE system_users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN department_id INTEGER;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE system_users ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE system_users ADD COLUMN last_password_reset_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deadline_reminder_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN deadline_reminder_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN auto_logout_minutes INTEGER DEFAULT 30;
ALTER TABLE system_users ADD COLUMN account_type VARCHAR(20) DEFAULT 'standard';
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20) DEFAULT 'restricted';
ALTER TABLE tasks ADD COLUMN access_level VARCHAR(20) DEFAULT 'restricted';
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20) DEFAULT 'read';
ALTER TABLE user_profiles ADD COLUMN portfolio_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN blog_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN lead_developer_id INTEGER;
ALTER TABLE system_users ADD COLUMN birth_date DATE;
ALTER TABLE system_users ADD COLUMN emergency_contact_relation VARCHAR(50)