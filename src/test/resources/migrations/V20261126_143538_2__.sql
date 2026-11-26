DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    phone_number VARCHAR(20),
    department_code VARCHAR(10),
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    created_by_user_id INTEGER REFERENCES users(user_id),
    is_archived BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE,
    contract_value NUMERIC(15, 2),
    is_billable BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(255),
    lead_developer_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours INTEGER,
    access_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to_user_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    category VARCHAR(100),
    severity VARCHAR(50),
    dependency_task_id INTEGER REFERENCES tasks(task_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_type VARCHAR(100),
    is_primary BOOLEAN DEFAULT TRUE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN location_city VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN read_by_recipient BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(255);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(255);
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN token_expiry_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_department VARCHAR(100);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN is_on_vacation BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE users ADD COLUMN company_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN active_status VARCHAR(20);
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE users ADD COLUMN contact_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE project_members ADD COLUMN primary_responsibility VARCHAR(255);
ALTER TABLE tasks ADD COLUMN automated_testing_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN sso_identifier VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_size_bytes BIGINT;
ALTER TABLE tasks ADD COLUMN original_estimate_hours NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE users ADD COLUMN avatar_color_hex VARCHAR(7);
ALTER TABLE project_assignments ADD COLUMN project_access_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN testing_coverage_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE users ADD COLUMN is_temp_account BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN jira_ticket_reference VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE users ADD COLUMN user_role_level INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN last_access_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN emoji_reaction_list TEXT;
ALTER TABLE projects ADD COLUMN is_private_repo BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_color_theme VARCHAR(20);
ALTER TABLE users ADD COLUMN account_verified_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE task_comments ADD COLUMN message_id_original VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_update_frequency VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN effort_level_estimation VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE projects ADD COLUMN client_support_email VARCHAR(255);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN blockers_list TEXT[];
ALTER TABLE task_comments ADD COLUMN mentions_list TEXT[];
ALTER TABLE projects ADD COLUMN financial_model_type VARCHAR(50);
ALTER TABLE users ADD COLUMN badge_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_experience_years INTEGER;
ALTER TABLE projects ADD COLUMN project_summary_document_id VARCHAR(100);
ALTER TABLE users ADD COLUMN last_password_change_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN root_cause_analysis_text TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_wiki_url VARCHAR(500);
ALTER TABLE users ADD COLUMN work_location_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN custom_metadata_json VARCHAR(2000);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN comment_priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year_code VARCHAR(10);
ALTER TABLE users ADD COLUMN custom_theme_id INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_metric_score NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN client_onboarding_date DATE;
ALTER TABLE users ADD COLUMN email_notifications_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_completion_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE projects ADD COLUMN project_mission_statement TEXT;
ALTER TABLE users ADD COLUMN preferred_unit_system VARCHAR(20);
ALTER TABLE tasks ADD COLUMN internal_tags TEXT;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_resource_identifier VARCHAR(255);
ALTER TABLE users ADD COLUMN account_created_by_admin_id INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN comment_visibility_scope VARCHAR(50)