DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    preferences TEXT
);

CREATE TABLE profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    birth_date DATE,
    phone_number VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    record_id INTEGER,
    action VARCHAR(20),
    performed_by INTEGER REFERENCES users(id),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_user;

GRANT SELECT ON users TO readonly_user;
GRANT SELECT ON profiles TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON tasks TO readonly_user;
GRANT SELECT ON project_members TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5,2);
ALTER TABLE tasks ADD COLUMN actual_hours DECIMAL(5,2);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE profiles ADD COLUMN github_url VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN salt VARCHAR(128);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN request_path TEXT;
ALTER TABLE profiles ADD COLUMN twitter_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN reset_token VARCHAR(100);
ALTER TABLE users ADD COLUMN token_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN payload_data TEXT;
ALTER TABLE users ADD COLUMN profile_picture_id INTEGER;
ALTER TABLE profiles ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE users ADD COLUMN status_reason VARCHAR(255);
ALTER TABLE projects ADD COLUMN geographic_location VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE users ADD COLUMN account_manager_id INTEGER;
ALTER TABLE profiles ADD COLUMN bio_short VARCHAR(255);
ALTER TABLE projects ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN display_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(3,2);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE users ADD COLUMN time_zone VARCHAR(100) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE profiles ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE users ADD COLUMN account_tier VARCHAR(20) DEFAULT 'standard';
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN client_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE users ADD COLUMN verified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE profiles ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN login_history TEXT;
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE audit_logs ADD COLUMN component_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE users ADD COLUMN internal_notes TEXT;
ALTER TABLE profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN original_estimate_hours DECIMAL(5,2);
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_notes TEXT;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE profiles ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN partner_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE users ADD COLUMN bio_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE