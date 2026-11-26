DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferred_language VARCHAR(10) DEFAULT 'en',
    department_code INTEGER,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    avatar_url TEXT,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(100),
    address_line2 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10) UNIQUE
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(100) NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    description TEXT,
    priority INTEGER DEFAULT 1,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(20) DEFAULT 'open',
    priority INTEGER DEFAULT 2,
    assigned_to INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_task FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_user_comment FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_project_assign FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_assign FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;
GRANT SELECT ON app_users TO app_viewer;
GRANT SELECT ON user_profiles TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_milestones TO app_viewer;
GRANT SELECT ON tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS difficulty_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS weight_factor DECIMAL(3, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approved_by INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS theme_settings TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_links TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependencies INTEGER[];
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS audit_log_ref UUID;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS security_question_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS metadata_json TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS flag_color VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS sequence_index INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS session_timeout_min INTEGER DEFAULT 30;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS platform_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS thread_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_start_date DATE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS employee_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_group_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS password_expiry_date DATE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_settings_json TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS file_attachment_ref TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS account_tier VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS signature_blob_ref TEXT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS milestone_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS custom_data_fields TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS original_estimate INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legacy_id_mapping VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_image_hash VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS force_pwd_reset BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS effort_score FLOAT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS milestone_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS access_control_list TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS session_token_version INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS automation_active BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS auto_archive_days INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS seniority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS user_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS related_issue_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS manager_user_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS contingency_buffer INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS registration_source VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS label_ids TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tenant_id UUID;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS local_time_zone VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reference_link TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_failed_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS configuration_json TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS owner_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS bio_metadata_json TEXT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS phase_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS workflow_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS active_since DATE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_cycle VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS mention_list TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS security_policy_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS dashboard_theme VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferred_unit_system VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS outcome_goals TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS reporting_currency VARCHAR(5);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS quality_rating FLOAT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS work_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS resolution_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS data_sharing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS auto_notify_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sequence_no INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_room_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS milestone_summary TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_policy_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS language_locale VARCHAR(10);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS work_type_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS integration_settings_blob TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS access_logs_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS status_update_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS preferred_start_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_color_hex VARCHAR(7);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS goal_percentage INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_leader_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS display_name VARCHAR(100)