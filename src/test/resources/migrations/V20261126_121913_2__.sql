DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS department_heads;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_reader;
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    office_location VARCHAR(100)
);
CREATE TABLE department_heads (
    head_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES app_users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES app_users(user_id),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES app_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_affected VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) UNIQUE NOT NULL,
    config_value VARCHAR(255),
    is_encrypted BOOLEAN DEFAULT FALSE
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
ALTER TABLE app_users ADD COLUMN metadata TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE app_users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE department_heads ADD COLUMN assigned_date DATE;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE system_configurations ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE app_users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN version_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE system_configurations ADD COLUMN category VARCHAR(50);
ALTER TABLE app_users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN resource_url VARCHAR(500);
ALTER TABLE system_configurations ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN password_expiry DATE;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN server_name VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN environment VARCHAR(50);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE system_configurations ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN company_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE departments ADD COLUMN web_url VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE system_configurations ADD COLUMN refresh_rate_seconds INTEGER;
ALTER TABLE app_users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN label_color VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN auth_provider VARCHAR(100);
ALTER TABLE app_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_reviewed_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN bio_short VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE system_configurations ADD COLUMN api_key_ref VARCHAR(255);
ALTER TABLE app_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN database_name VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN feature_flags TEXT;
ALTER TABLE app_users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN avatar_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_configurations ADD COLUMN custom_theme_json VARCHAR(5000);