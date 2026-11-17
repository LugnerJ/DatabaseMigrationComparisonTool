DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    status VARCHAR(20),
    due_date DATE
);
CREATE TABLE task_details (
    detail_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL UNIQUE REFERENCES project_tasks(task_id),
    complexity_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, budget, priority) VALUES ('Alpha Project', 50000.00, 1);
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Requirement Analysis', 'IN_PROGRESS');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'John', 'Doe');
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE system_users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE task_details ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN completion_status BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE system_users ADD COLUMN authentication_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE task_details ADD COLUMN validation_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN sub_task_count INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE task_details ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN iso_standard_id VARCHAR(20);
ALTER TABLE system_users ADD COLUMN password_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_details ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE project_members ADD COLUMN work_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE task_details ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_expiry_date DATE;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN custom_theme_settings TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_details ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN metadata_blob TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE system_users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimation_methodology VARCHAR(50);
ALTER TABLE task_details ADD COLUMN last_reviewed_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_members ADD COLUMN skill_set_array TEXT;
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN account_status_flags INTEGER;
ALTER TABLE projects ADD COLUMN governance_policy VARCHAR(100);
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE task_details ADD COLUMN quality_score INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN workload_index NUMERIC(5, 2);
ALTER TABLE user_profiles ADD COLUMN bio_verified BOOLEAN;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE system_users ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE project_tasks ADD COLUMN flow_state VARCHAR(20);
ALTER TABLE task_details ADD COLUMN hardware_requirement_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_result VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone_offset INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_summary TEXT;
ALTER TABLE system_users ADD COLUMN account_locked_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE task_details ADD COLUMN source_code_reference VARCHAR(255);
ALTER TABLE project_members ADD COLUMN internal_id_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_history_log TEXT;
ALTER TABLE project_assignments ADD COLUMN flex_hours_available INTEGER;
ALTER TABLE user_profiles ADD COLUMN profile_completeness_percentage INTEGER;
ALTER TABLE projects ADD COLUMN compliance_tags TEXT;
ALTER TABLE system_users ADD COLUMN identity_provider VARCHAR(50)