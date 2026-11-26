DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(512) NOT NULL
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    avatar_url VARCHAR(1024),
    birth_date DATE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    ip_address VARCHAR(45),
    user_agent TEXT,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    action_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_data TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT ON projects TO app_user;
GRANT SELECT ON project_members TO app_user;
GRANT SELECT, INSERT, DELETE ON user_sessions TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@system.local', 'h4sh_v4lu3');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'info';
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE user_sessions ADD COLUMN device_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN contribution_score INTEGER DEFAULT 0;
ALTER TABLE user_sessions ADD COLUMN is_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN location_city VARCHAR(100);
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE project_members ADD COLUMN joined_via VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN browser_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN organization VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE user_sessions ADD COLUMN os_platform VARCHAR(100);
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE users ADD COLUMN bio_summary TEXT;
ALTER TABLE project_members ADD COLUMN last_active_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_sessions ADD COLUMN is_mobile BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_score FLOAT DEFAULT 0.0;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN website_url VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN log_metadata TEXT;
ALTER TABLE projects ADD COLUMN reference_number VARCHAR(100);
ALTER TABLE project_members ADD COLUMN permission_group_id INTEGER;
ALTER TABLE user_sessions ADD COLUMN session_fingerprint VARCHAR(255);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_reviewed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE audit_logs ADD COLUMN user_agent_raw TEXT;
ALTER TABLE users ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN session_token_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN avatar_path VARCHAR(512);
ALTER TABLE user_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN correlation_id UUID;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN invite_token VARCHAR(255);
ALTER TABLE user_sessions ADD COLUMN geo_latitude FLOAT;
ALTER TABLE users ADD COLUMN custom_settings TEXT;
ALTER TABLE user_profiles ADD COLUMN resume_path VARCHAR(512);
ALTER TABLE projects ADD COLUMN next_milestone_date DATE;
ALTER TABLE audit_logs ADD COLUMN additional_info TEXT;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN setup_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN team_capacity_units INTEGER;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN revenue_recognition_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE projects ADD COLUMN strategic_alignment_score INTEGER;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN updated_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE