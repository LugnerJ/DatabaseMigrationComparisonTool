DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    bio TEXT,
    preferences TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES user_profiles(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES user_profiles(id),
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    task_order INTEGER,
    difficulty_score INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_message TEXT,
    severity_level VARCHAR(20),
    ip_address VARCHAR(45),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    raw_data TEXT,
    is_resolved BOOLEAN DEFAULT FALSE,
    related_entity_id INTEGER,
    source_component VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT ON system_logs TO service_app;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sub_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(50);
INSERT INTO user_profiles (username, email, full_name, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator', 'Root access');
INSERT INTO projects (name, description, status, priority) VALUES ('Migration Project', 'Database schema migration', 'In Progress', 1);
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('INIT', 'Migration script execution started', 'INFO');
INSERT INTO system_logs (event_type, event_message, severity_level) VALUES ('USER_CREATE', 'Service account created', 'INFO');
UPDATE user_profiles SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET status = 'Active' WHERE name = 'Migration Project';
INSERT INTO project_tasks (title, details, completed) VALUES ('Finalize cleanup', 'Remove temporary staging tables', FALSE);
INSERT INTO project_tasks (title, details, completed) VALUES ('Update permissions', 'Set granular row access', FALSE);
INSERT INTO project_tasks (title, details, completed) VALUES ('Validate constraints', 'Check primary and foreign keys', FALSE);
INSERT INTO project_tasks (title, details, completed) VALUES ('Test connectivity', 'Verify service_app credentials', FALSE);
INSERT INTO project_tasks (title, details, completed) VALUES ('Backup database', 'Perform full state snapshot', FALSE);
INSERT INTO project_tasks (title, details, completed) VALUES ('Notify team', 'Send completion email', FALSE);
INSERT INTO project_tasks (title, details, completed) VALUES ('Configure logging', 'Setup rotation for logs', FALSE);
INSERT INTO project_tasks (title, details, completed) VALUES ('Cache cleanup', 'Purge application cache', FALSE);
INSERT INTO project_tasks (title, details, completed) VALUES ('Index audit', 'Check fragmentation on tables', FALSE);
INSERT INTO project_tasks (title, details, completed) VALUES ('Performance tuning', 'Analyze query execution plans', FALSE)