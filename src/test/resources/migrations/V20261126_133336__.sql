DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data VARCHAR(1000)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes VARCHAR(4000)
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(255),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details VARCHAR(4000)
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_user;
GRANT SELECT ON users TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON tasks TO read_only_user;
GRANT SELECT ON task_assignments TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
GRANT SELECT ON audit_logs TO read_only_user;
ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN authentication_token VARCHAR(500);
ALTER TABLE users ADD COLUMN department_code VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(200);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(1000);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN access_start_date DATE;
ALTER TABLE project_members ADD COLUMN access_end_date DATE;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_access_method VARCHAR(50);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_user ON audit_logs(performed_by);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_task_assignments_task ON task_assignments(task_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_title ON tasks(title);
CREATE INDEX idx_audit_logs_action ON audit_logs(action_type);
CREATE INDEX idx_project_members_project ON project_members(project_id);
CREATE INDEX idx_task_assignments_user ON task_assignments(user_id);
INSERT INTO users (username, email, profile_data) VALUES ('admin', 'admin@internal.local', 'System Administrator');
INSERT INTO projects (name, description, status) VALUES ('Initial Infrastructure', 'Setup of database layer', 'ACTIVE');
INSERT INTO tasks (title, notes) VALUES ('Load initial data', 'Run migration scripts');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INIT', 'system', 'Database initialization complete');