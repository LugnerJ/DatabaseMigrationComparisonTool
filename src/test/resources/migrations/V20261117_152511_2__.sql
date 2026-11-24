DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_auth(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_auth(id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP
);

INSERT INTO users_auth (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (name, project_code) VALUES ('Alpha', 'A001');

GRANT SELECT, INSERT, UPDATE ON users_auth TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;

GRANT SELECT ON users_auth TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN storage_location VARCHAR(500);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN recovery_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN validation_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(255);
ALTER TABLE projects ADD COLUMN secret_phrase VARCHAR(255);
ALTER TABLE projects ADD COLUMN public_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_ids VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_estimate_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN buffer_time_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN roll_back_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN stakeholder_notified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN communication_channel VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN next_action_item TEXT;
ALTER TABLE project_tasks ADD COLUMN meeting_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN calendar_event_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN batch_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN auto_delete_after_date TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users_auth ADD COLUMN bio TEXT;
ALTER TABLE users_auth ADD COLUMN notification_preferences VARCHAR(500);
ALTER TABLE users_auth ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN security_answer_hash VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN locked_until TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN department VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN manager_id INTEGER;
ALTER TABLE users_auth ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN emergency_phone VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE users_auth ADD COLUMN allergies TEXT;
ALTER TABLE users_auth ADD COLUMN medical_notes TEXT;
ALTER TABLE users_auth ADD COLUMN skill_set TEXT;
ALTER TABLE users_auth ADD COLUMN certifications TEXT;
ALTER TABLE users_auth ADD COLUMN hobbies TEXT;
ALTER TABLE users_auth ADD COLUMN github_username VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN linked_in_url VARCHAR(500);
ALTER TABLE users_auth ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE users_auth ADD COLUMN custom_theme_settings VARCHAR(500);
ALTER TABLE users_auth ADD COLUMN interface_density VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN keyboard_shortcuts_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_auth ADD COLUMN high_contrast_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN reading_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN auto_save_interval INTEGER DEFAULT 60;
ALTER TABLE users_auth ADD COLUMN export_format_default VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN analytics_consent BOOLEAN DEFAULT TRUE;
ALTER TABLE users_auth ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN third_party_sharing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN account_deletion_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;