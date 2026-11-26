DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_ref INTEGER REFERENCES users_auth(user_id),
    role_name TEXT,
    department TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_ref INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES team_members(member_id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    status TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_ref INTEGER REFERENCES tasks(task_id),
    author_ref INTEGER REFERENCES users_auth(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_ref INTEGER REFERENCES projects(project_id),
    member_ref INTEGER REFERENCES team_members(member_id),
    allocation_percentage INTEGER,
    notes TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    table_name TEXT,
    record_id INTEGER,
    performed_by TEXT,
    change_details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects, tasks, project_assignments TO project_manager;
GRANT SELECT ON projects, tasks, audit_logs TO report_viewer;
INSERT INTO users_auth (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (title, description, budget, status) VALUES ('Alpha', 'Core Infrastructure', 50000.00, 'active');
INSERT INTO projects (title, description, budget, status) VALUES ('Beta', 'Client Facing App', 75000.00, 'planned');
INSERT INTO team_members (user_ref, role_name, department) VALUES (1, 'Lead Engineer', 'Engineering');
INSERT INTO tasks (project_ref, task_name, priority, status) VALUES (1, 'Database Schema Setup', 1, 'in-progress');
INSERT INTO tasks (project_ref, task_name, priority, status) VALUES (1, 'API Documentation', 2, 'pending');
INSERT INTO tasks (project_ref, task_name, priority, status) VALUES (2, 'Design Phase', 1, 'pending');
INSERT INTO task_comments (task_ref, author_ref, comment_body) VALUES (1, 1, 'Initial migration completed.');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin_user');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 2, 'admin_user');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'tasks', 1, 'admin_user');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'tasks', 2, 'admin_user');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'tasks', 3, 'admin_user');
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS urgency_level INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS deadline TIMESTAMP WITH TIME ZONE;
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('UPDATE_SCHEMA', 'tasks', 0, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('UPDATE_SCHEMA', 'projects', 0, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('SYSTEM_INIT', 'all', 0, 'admin_user');
COMMIT;