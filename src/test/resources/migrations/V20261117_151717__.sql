DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio_text TEXT,
    date_of_birth DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT ALL PRIVILEGES ON TABLE system_users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_milestones TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO app_editor;
ALTER TABLE system_users ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE system_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN notification_preferences TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_internal_only BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE system_users ADD COLUMN mfa_secret_key VARCHAR(128);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN category_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_text TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_comments TEXT;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN work_log_json TEXT;
ALTER TABLE system_users ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE system_users ADD COLUMN security_question_encoded TEXT;
ALTER TABLE user_profiles ADD COLUMN timezone_offset VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN tenure_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN tenure_end_date DATE;
ALTER TABLE task_comments ADD COLUMN attachment_path_list TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE system_users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE system_users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE user_profiles ADD COLUMN bio_shortened VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE project_milestones ADD COLUMN notes_long TEXT;
ALTER TABLE project_milestones ADD COLUMN audit_trail_json TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skills_utilized_list TEXT;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE task_comments ADD COLUMN formatting_metadata TEXT;
ALTER TABLE projects ADD COLUMN cloud_resource_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_check_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN automated_test_result_json TEXT;
ALTER TABLE project_tasks ADD COLUMN error_logs TEXT;
ALTER TABLE system_users ADD COLUMN login_history_log TEXT;
ALTER TABLE system_users ADD COLUMN system_role_assignment VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN social_links_json TEXT;
ALTER TABLE user_profiles ADD COLUMN employment_start_date DATE;
ALTER TABLE project_milestones ADD COLUMN target_market_segment VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN regulatory_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_cost NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id_ref VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN moderator_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_order_index INTEGER;