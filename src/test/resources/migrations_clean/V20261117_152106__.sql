DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users_profiles(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_data TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE system_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';
ALTER TABLE users_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN review_by INTEGER;
ALTER TABLE system_logs ADD COLUMN request_id UUID;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN rejection_reason TEXT;
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN host_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN biometric_id VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN iso_standard_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE task_comments ADD COLUMN flag_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN auditor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN signed_off BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN cpu_usage_metric NUMERIC(5, 2);
ALTER TABLE system_logs ADD COLUMN memory_usage_metric NUMERIC(5, 2);
ALTER TABLE users_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE projects ADD COLUMN strategic_goal VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_members ADD COLUMN shift_start TIME;
ALTER TABLE project_members ADD COLUMN shift_end TIME;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN context_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN modification_log TEXT;
ALTER TABLE project_assignments ADD COLUMN priority_index INTEGER;
ALTER TABLE system_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_head VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE project_members ADD COLUMN appraisal_score INTEGER;
ALTER TABLE project_members ADD COLUMN status_update_date DATE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN legacy_ref_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workflow_stage INTEGER;
ALTER TABLE system_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN app_version VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN country_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_note TEXT;
ALTER TABLE tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN start_contract_date DATE;
ALTER TABLE task_comments ADD COLUMN emoji_reaction VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN created_by_id INTEGER;
ALTER TABLE system_logs ADD COLUMN environment_name VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN log_priority INTEGER;
ALTER TABLE users_profiles ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN temporary_access_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN mentioned_users TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN task_type_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN display_order INTEGER;
ALTER TABLE system_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE system_logs ADD COLUMN request_duration NUMERIC(10, 4)