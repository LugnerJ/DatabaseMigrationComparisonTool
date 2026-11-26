DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences TEXT,
    bio TEXT,
    profile_picture_url TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    phone_number TEXT,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT,
    priority INTEGER,
    tags TEXT[],
    repo_url TEXT,
    internal_code TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_score INTEGER,
    category TEXT,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, project_name, budget, status) VALUES (1, 'Alpha Project', 50000.00, 'In-Progress');
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Initial Setup', 10);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    table_name TEXT,
    record_id INTEGER,
    changed_by TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);
CREATE TABLE system_settings (
    key TEXT PRIMARY KEY,
    value TEXT,
    description TEXT,
    last_modified TIMESTAMP WITH TIME ZONE
);
INSERT INTO system_settings (key, value, description) VALUES ('app_mode', 'production', 'Operating environment');
INSERT INTO system_settings (key, value, description) VALUES ('max_users', '1000', 'Capacity limit');
CREATE TABLE notifications (
    notification_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    message TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    sent_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE activity_stream (
    activity_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    action TEXT,
    target_table TEXT,
    target_id INTEGER,
    occured_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE category_hierarchy (
    id SERIAL PRIMARY KEY,
    name TEXT,
    parent_id INTEGER
);
CREATE TABLE attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    file_name TEXT,
    file_path TEXT,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE api_keys (
    key_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    key_hash TEXT,
    expires_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE login_history (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    ip_address TEXT,
    login_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email) VALUES ('guest', 'guest@example.com');
UPDATE users SET bio = 'Guest User Account' WHERE username = 'guest';
DELETE FROM activity_stream WHERE user_id = 1;
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'users', 2, 'admin_user');
ALTER TABLE users ADD COLUMN last_updated_by TEXT;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE audit_logs ADD COLUMN severity TEXT;
ALTER TABLE system_settings ADD COLUMN category TEXT;
ALTER TABLE notifications ADD COLUMN type TEXT;
ALTER TABLE activity_stream ADD COLUMN status TEXT;
ALTER TABLE category_hierarchy ADD COLUMN depth INTEGER;
ALTER TABLE attachments ADD COLUMN file_size INTEGER;
ALTER TABLE api_keys ADD COLUMN scope TEXT;
ALTER TABLE login_history ADD COLUMN user_agent TEXT;
INSERT INTO activity_stream (user_id, action, target_table) VALUES (1, 'CREATE', 'attachments');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('UPDATE', 'projects', 1, 'admin_user');
INSERT INTO notifications (user_id, message, type) VALUES (1, 'Welcome to the system', 'info');
INSERT INTO login_history (user_id, ip_address, user_agent) VALUES (1, '127.0.0.1', 'Chrome');
INSERT INTO category_hierarchy (name, depth) VALUES ('Development', 0);
INSERT INTO attachments (task_id, file_name, file_size) VALUES (1, 'README.md', 1024);
INSERT INTO api_keys (user_id, key_hash, scope) VALUES (1, 'h4sh123', 'read:all');
GRANT SELECT ON audit_logs TO service_app;
GRANT SELECT ON system_settings TO service_app;
GRANT SELECT, INSERT ON notifications TO service_app;
GRANT SELECT, INSERT ON activity_stream TO service_app;
GRANT SELECT ON category_hierarchy TO service_app;
GRANT SELECT, INSERT ON attachments TO service_app;
GRANT SELECT ON api_keys TO service_app;
GRANT SELECT, INSERT ON login_history TO service_app;