DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS session_tokens;
DROP USER IF EXISTS service_user;
DROP USER IF EXISTS report_user;
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    department VARCHAR(100),
    job_title VARCHAR(100)
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    priority_level INT DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INT REFERENCES user_profiles(user_id),
    category_id INT REFERENCES categories(category_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role VARCHAR(50) NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    log_message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level INT
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    changed_by INT REFERENCES user_profiles(user_id),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);
CREATE TABLE configuration_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE api_keys (
    key_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES user_profiles(user_id),
    api_key_hash VARCHAR(512) NOT NULL,
    is_revoked BOOLEAN DEFAULT FALSE,
    expires_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE session_tokens (
    session_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES user_profiles(user_id),
    token VARCHAR(512) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    valid_until TIMESTAMP WITH TIME ZONE
);
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
GRANT SELECT ON user_profiles TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_tasks TO report_user;
GRANT SELECT ON system_logs TO report_user;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_score INT DEFAULT 0;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS rotation_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE configuration_settings ADD COLUMN IF NOT EXISTS environment VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS transaction_id UUID;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS user_agent TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS parent_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hours_allocated INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tag_label VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS component_name VARCHAR(100);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS scopes TEXT;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS device_type VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS slug VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS locale VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version INT DEFAULT 1;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS stack_trace TEXT;
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS refresh_token VARCHAR(512);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS icon_path VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_rank INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS note TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_index INT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS user_id INT REFERENCES user_profiles(user_id);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS last_used TIMESTAMP WITH TIME ZONE;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS display_order INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS invitation_sent TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocked_by INT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS request_id VARCHAR(100);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS platform VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS group_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS color_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS joined_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_count INT DEFAULT 0;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS log_level_code INT;
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS permission_level VARCHAR(50);
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS session_metadata TEXT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_question TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS manager_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS start_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS app_version VARCHAR(20);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS idle_timeout INT;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deadline_alert_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS permissions_json TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS end_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS correlation_id UUID;
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS hashing_algorithm VARCHAR(50);
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS is_persistent BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS color_hex VARCHAR(7);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_id INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_owner BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule TEXT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS machine_name VARCHAR(255);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS rotation_interval_days INT;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS auth_method VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS is_system_defined BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_update_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INT DEFAULT 0;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS module_name VARCHAR(100);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS revoked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS logout_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS sort_priority INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS login_token_secret VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id INT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_cost NUMERIC(15,2);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS raw_data TEXT;
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS usage_quota_limit INT;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS browser_fingerprint VARCHAR(255);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS template_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS mfa_secret VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_score INT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS status_code INT;
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS environment VARCHAR(50);
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS is_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS work_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours_spent INT DEFAULT 0;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS log_context VARCHAR(255);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS issued_by_user_id INT;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS session_type VARCHAR(50);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS update_user_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS account_created_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_factor_score INT;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS node_id VARCHAR(100);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS metadata_config TEXT;
ALTER TABLE session_tokens ADD COLUMN IF NOT EXISTS last_activity TIMESTAMP WITH TIME ZONE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);