DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app_user;

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    date_of_birth DATE,
    is_verified BOOLEAN DEFAULT FALSE,
    reputation_score INTEGER DEFAULT 0,
    preferred_language VARCHAR(10),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    project_status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_severity INTEGER,
    log_message TEXT,
    recorded_by VARCHAR(100),
    timestamp_recorded TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO service_app_user;
GRANT SELECT, INSERT ON TABLE system_logs TO service_app_user;

INSERT INTO organizations (org_name, industry, established_date) VALUES ('Global Tech Solutions', 'Technology', '2010-05-15');
INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, budget, priority_level, project_status) VALUES ('Migration Alpha', 50000.00, 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (1, 'Database Schema Initialization', 'Initial setup of relational entities', 10.5);

ALTER TABLE organizations ADD COLUMN metadata_info TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN node_identifier VARCHAR(50);
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN account_tier VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(36);
ALTER TABLE organizations ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage NUMERIC(5,2);
ALTER TABLE system_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE organizations ADD COLUMN parent_org_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone_offset INTERVAL;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE organizations ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE user_profiles ADD COLUMN login_attempts INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE system_logs ADD COLUMN thread_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN ticker_symbol VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN marketing_consent BOOLEAN;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(64)