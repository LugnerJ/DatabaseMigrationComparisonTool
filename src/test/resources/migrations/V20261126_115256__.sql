DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    avatar_url VARCHAR(500)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES user_profiles(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    task_notes TEXT
);

CREATE TABLE system_logs (
    id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    event_message TEXT,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    source_ip VARCHAR(45)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_logs TO app_admin;

GRANT SELECT ON TABLE user_profiles TO app_user;
GRANT SELECT, INSERT ON TABLE project_tasks TO app_user;

INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (title, description, status) VALUES ('Initial Deployment', 'Setting up the database structure', 'ACTIVE');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Finalize migration schema', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Configure access controls', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Audit user privileges', 'PENDING');

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN email_notifications BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN sms_notifications BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN address_line_2 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN license_key VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN;

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN external_ref_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags TEXT;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN time_spent NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN label_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;

ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE system_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN endpoint_url VARCHAR(500);
ALTER TABLE system_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN subsystem VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE system_logs ADD COLUMN log_category VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN log_tags TEXT;
ALTER TABLE system_logs ADD COLUMN server_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE system_logs ADD COLUMN thread_id INTEGER;
ALTER TABLE system_logs ADD COLUMN payload TEXT;