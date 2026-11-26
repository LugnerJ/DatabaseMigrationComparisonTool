DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS analytics_user;

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    timezone VARCHAR(50) DEFAULT 'UTC',
    preferences_theme VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority_level INTEGER DEFAULT 1,
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    comment_body TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_svc;

GRANT SELECT ON app_users TO analytics_user;
GRANT SELECT ON projects TO analytics_user;
GRANT SELECT ON project_tasks TO analytics_user;
GRANT SELECT ON task_comments TO analytics_user;

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS password_hash VARCHAR(512);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS registration_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS company_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(1024);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS mfa_secret VARCHAR(256);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours_spent INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_task_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_window_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_list TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS account_type VARCHAR(20) DEFAULT 'standard';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS custom_data_json TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS website_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS auto_renewal BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_weight INTEGER DEFAULT 10;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS verification_token VARCHAR(256);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_logic_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_received TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS security_question_hash VARCHAR(512);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS retention_days INTEGER DEFAULT 365;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS export_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS professional_certification VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS workflow_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS source_repository_url VARCHAR(500);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS temporary_login_token VARCHAR(256);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS integration_webhook_url VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS testing_framework_version VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS preferred_editor VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_alert_threshold NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_test_result VARCHAR(50);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS session_timeout_minutes INTEGER DEFAULT 60;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legacy_system_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS incident_reference_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS employment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS environment_target VARCHAR(50);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_assurance_passed BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS salary_bracket VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS service_level_agreement_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS identity_provider_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS regulatory_standard_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS technical_debt_note TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS education_history TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_color_hex VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS log_level_config VARCHAR(20);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS secondary_auth_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_quota_gb INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS activity_stream_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS approval_required BOOLEAN;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS time_tracking_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS worker_node_id VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS home_address_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sequence_index INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS login_method_restrict VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_policy_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS jira_issue_key VARCHAR(50)