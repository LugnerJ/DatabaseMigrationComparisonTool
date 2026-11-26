DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_user;
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_tier VARCHAR(50) DEFAULT 'basic',
    bio TEXT,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    notification_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    repo_url VARCHAR(500),
    documentation_path VARCHAR(500)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1,
    can_edit BOOLEAN DEFAULT TRUE,
    can_delete BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    complexity_score INTEGER DEFAULT 1,
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    log_message TEXT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    source_component VARCHAR(100),
    ip_address VARCHAR(45),
    user_agent TEXT,
    affected_table VARCHAR(50),
    operation_type VARCHAR(20),
    severity_rank INTEGER,
    is_resolved BOOLEAN DEFAULT FALSE,
    error_code VARCHAR(20)
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT INSERT ON system_logs TO service_app;
GRANT SELECT ON user_profiles TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_members TO report_user;
GRANT SELECT ON project_tasks TO report_user;
GRANT SELECT ON system_logs TO report_user;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN address TEXT;
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(200);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE projects ADD COLUMN use_jira BOOLEAN;
ALTER TABLE projects ADD COLUMN use_slack BOOLEAN;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN repo_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_verified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN verified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deploy_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN cluster_name VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN region_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN deployment_id VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN cpu_usage_percent REAL;
ALTER TABLE system_logs ADD COLUMN memory_usage_mb INTEGER;
ALTER TABLE user_profiles ALTER COLUMN bio SET DEFAULT 'No bio provided.';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'backlog';
ALTER TABLE project_members ALTER COLUMN access_level SET DEFAULT 0;
ALTER TABLE system_logs ALTER COLUMN log_level SET DEFAULT 'INFO';
INSERT INTO user_profiles (user_id, username, email) VALUES (1, 'admin_user', 'admin@example.com');
INSERT INTO projects (project_name, start_date) VALUES ('Initial Migration Project', CURRENT_DATE);
INSERT INTO system_logs (log_message, log_level) VALUES ('Database migration applied successfully', 'INFO');