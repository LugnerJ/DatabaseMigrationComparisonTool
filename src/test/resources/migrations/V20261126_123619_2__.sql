DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role VARCHAR(50) DEFAULT 'user',
    department VARCHAR(100),
    office_location VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    bio TEXT,
    skills TEXT[],
    birth_date DATE,
    theme_preference VARCHAR(20) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    preferences_json TEXT,
    avatar_url VARCHAR(500),
    website_url VARCHAR(500),
    linkedin_url VARCHAR(500),
    github_url VARCHAR(500)
);

CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50),
    client_name VARCHAR(255),
    confidentiality_level VARCHAR(50),
    tag_list TEXT[],
    documentation_path VARCHAR(1000)
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    meta_id INTEGER NOT NULL REFERENCES project_metadata(meta_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    log_type VARCHAR(50),
    event_summary TEXT,
    event_details TEXT,
    severity_rating INTEGER,
    execution_time_ms INTEGER,
    ip_address VARCHAR(45),
    user_agent_string TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    meta_id INTEGER NOT NULL REFERENCES project_metadata(meta_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    access_level VARCHAR(20),
    weekly_hours_allocation INTEGER,
    performance_score INTEGER,
    comments TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    meta_id INTEGER NOT NULL REFERENCES project_metadata(meta_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    complexity_score INTEGER,
    blocking_task_id INTEGER
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;
GRANT SELECT ON project_logs TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

INSERT INTO users (username, email, role, department) VALUES ('admin_sys', 'admin@corp.com', 'admin', 'IT');
INSERT INTO project_metadata (project_name, start_date, budget, status) VALUES ('Migration Alpha', '2023-01-01', 50000.00, 'active');
INSERT INTO project_tasks (meta_id, task_title, description, complexity_score) VALUES (1, 'Initial Setup', 'Initialize DB tables', 5);
INSERT INTO user_profiles (user_id, bio) VALUES (1, 'System Administrator');
INSERT INTO project_logs (meta_id, user_id, log_type, event_summary) VALUES (1, 1, 'INFO', 'Migration started');

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE project_metadata ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN work_from_home_eligible BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE users ADD COLUMN sso_identifier VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_metadata ADD COLUMN geographic_scope VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_members ADD COLUMN last_performance_review DATE;
ALTER TABLE user_profiles ADD COLUMN profile_visibility VARCHAR(20) DEFAULT 'private';