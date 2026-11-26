DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(200),
    department_code VARCHAR(10),
    last_login_attempt TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    internal_ref_code VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    task_summary VARCHAR(500),
    task_details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_status VARCHAR(50)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    event_message TEXT,
    origin_table VARCHAR(100),
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_record_id INTEGER
);

INSERT INTO users_profiles (username, email, full_name) VALUES ('admin_user', 'admin@internal.corp', 'System Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Infrastructure', 50000.00, 'in_progress');

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_logs TO service_app_user;

ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN login_attempts_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN kpi_target_value NUMERIC(12, 4);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN client_ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN request_id UUID;
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN actor_username VARCHAR(100);

CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_logs_timestamp ON system_logs(recorded_at);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_user_id);
CREATE INDEX idx_user_username ON users_profiles(username);
CREATE INDEX idx_logs_level ON system_logs(log_level);
CREATE INDEX idx_members_project ON project_members(project_id);