DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_task_manager;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_task_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    notification_level INT DEFAULT 1,
    bio TEXT,
    location VARCHAR(100),
    website VARCHAR(255),
    avatar_url VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tags VARCHAR(500),
    repository_url VARCHAR(500),
    documentation_link VARCHAR(500)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES user_profiles(user_id),
    role_name VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    assigned_hours INT DEFAULT 0,
    can_edit_tasks BOOLEAN DEFAULT TRUE,
    can_delete_tasks BOOLEAN DEFAULT FALSE,
    can_invite_users BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assignee_id INT REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    priority INT DEFAULT 3,
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT DEFAULT 0,
    created_by INT REFERENCES user_profiles(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_archived BOOLEAN DEFAULT FALSE,
    completion_percentage INT DEFAULT 0,
    labels VARCHAR(255),
    dependency_task_id INT REFERENCES project_tasks(task_id),
    external_reference_id VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT USAGE ON SCHEMA public TO app_user_task_manager;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_task_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_task_manager;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS company_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS subtask_count INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_cycle VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS environment_target VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS flag_color VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_hash VARCHAR(64);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS account_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS industry_sector VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS registration_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS data_consistency_check BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_test_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS bio_metadata TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_trail_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS marketing_channel VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS slack_notification_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS analytics_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS workflow_instance_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_window_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_comment_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_answer_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_parent_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_rating INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_log_entries TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS custom_data_profile TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS error_logs TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS email_verified_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_department_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS integration_service_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS is_verified_partner BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS auto_renewal_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS oauth_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS performance_metric_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS oauth_uid VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_project_value_estimated NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS theme_configuration TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS reporting_currency_rate NUMERIC(10,4);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_depth INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS user_activity_score INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS team_size_estimate INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS linked_file_ids VARCHAR(500)