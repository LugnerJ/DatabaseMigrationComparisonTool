DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(1024),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_app(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    tags VARCHAR(255)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_app(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER,
    task_type VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    notifications_enabled BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;
GRANT USAGE ON SCHEMA public TO app_user_read;
INSERT INTO users_app (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator account created via migration script');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Initial Project', 'The first project to be tracked in the system', 1);
INSERT INTO tasks (project_id, task_name, task_description) VALUES (1, 'Setup Database', 'Perform initial schema migration and user configuration');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS address_line1 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS address_line2 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS state VARCHAR(100);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS country VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(512);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS assigned_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_start_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_end_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS security_question_1 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS security_answer_1 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS security_question_2 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS security_answer_2 VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_trail_log TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reviewer_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS milestone_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS is_billable BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS work_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS clearance_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(50);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS mfa_secret VARCHAR(255);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS password_expiry_date TIMESTAMP;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS user_preferences TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS color_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS icon_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurrence_end_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sort_order INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS label_color VARCHAR(10);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS skills_summary TEXT;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS signup_ip VARCHAR(50);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS last_login_ip VARCHAR(50);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS login_history_count INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS account_status_flags INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS referral_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS profit_margin_target NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_requirement_summary TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_manager_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS impact_analysis TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS approved_by_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_head_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS training_completed_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS certification_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS current_project_load_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS notes_private TEXT;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS global_settings_json TEXT;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS privacy_consent_timestamp TIMESTAMP;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS terms_acceptance_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS governance_policy_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legal_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS environment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url VARCHAR(512);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS test_case_reference_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS automation_script_path VARCHAR(512);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS regression_check_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS deployment_target_server VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS rollout_phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS security_clearance_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS background_check_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS nfc_access_card_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS physical_office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS time_tracking_enabled BOOLEAN DEFAULT TRUE