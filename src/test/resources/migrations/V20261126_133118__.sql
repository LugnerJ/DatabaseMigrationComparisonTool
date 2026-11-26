DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS data_analyst;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_auth (
    auth_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    password_hash VARCHAR(500) NOT NULL,
    login_attempt_count INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    mfa_secret VARCHAR(100),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES user_profiles(user_id)
);

CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(50),
    established_date DATE,
    budget_limit NUMERIC(15, 2),
    is_remote_friendly BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(200)
);

CREATE TABLE team_members (
    membership_id SERIAL PRIMARY KEY,
    team_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_title VARCHAR(100),
    joined_date TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_team FOREIGN KEY (team_id) REFERENCES teams(team_id),
    CONSTRAINT fk_member FOREIGN KEY (user_id) REFERENCES user_profiles(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER,
    team_id INTEGER,
    CONSTRAINT fk_project_team FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    status VARCHAR(50) DEFAULT 'todo',
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignee FOREIGN KEY (assigned_to) REFERENCES user_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_author FOREIGN KEY (user_id) REFERENCES user_profiles(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    access_level VARCHAR(50),
    is_visible BOOLEAN DEFAULT TRUE,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_assign FOREIGN KEY (user_id) REFERENCES user_profiles(user_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    severity_level VARCHAR(20),
    message_content TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_component VARCHAR(100),
    error_code INTEGER
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON teams TO app_user;
GRANT SELECT ON team_members TO app_user;
GRANT SELECT ON project_assignments TO app_user;

GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON system_logs TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE teams ADD COLUMN region_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN skill_tags TEXT[];
ALTER TABLE projects ADD COLUMN audit_trail_ref UUID DEFAULT gen_random_uuid();
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE system_logs ADD COLUMN request_id TEXT;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN client_reference_id TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE team_members ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN estimated_budget NUMERIC(20, 2);
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE system_logs ADD COLUMN source_ip VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_modified_at TIMESTAMP;
ALTER TABLE team_members ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE system_logs ADD COLUMN error_stack_trace TEXT;
ALTER TABLE user_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_completion_date DATE;
ALTER TABLE team_members ADD COLUMN work_hours_per_week INTEGER DEFAULT 40;
ALTER TABLE user_profiles ADD COLUMN timezone_offset INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN classification_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE system_logs ADD COLUMN database_node_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN feedback_text TEXT;
ALTER TABLE system_logs ADD COLUMN session_id TEXT;
ALTER TABLE user_profiles ADD COLUMN alternate_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN review_date DATE;
ALTER TABLE tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN signature_text TEXT;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE team_members ADD COLUMN is_part_time BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN last_activity_timestamp TIMESTAMP;
ALTER TABLE tasks ADD COLUMN auto_close BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN severity_code INTEGER;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN priority_value INTEGER DEFAULT 5;
ALTER TABLE team_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE user_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_info TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_unit_system VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN work_category VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN project_assignment_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE system_logs ADD COLUMN log_category VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_text TEXT;
ALTER TABLE team_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE user_profiles ADD COLUMN bio_summary TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN creation_method VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN data_payload_size INTEGER;