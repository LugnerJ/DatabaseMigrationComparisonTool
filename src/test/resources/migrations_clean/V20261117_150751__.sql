DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category_name VARCHAR(100),
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE task_details (
    detail_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    notes TEXT,
    priority_score INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    event_description TEXT,
    severity_level VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_metadata TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON task_details TO app_user_read;
GRANT SELECT ON task_assignments TO app_user_read;
GRANT SELECT ON project_logs TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_details TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_logs TO app_user_write;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50) DEFAULT 'production';
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN encryption_key_id VARCHAR(100);

ALTER TABLE users ADD COLUMN department_code VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_required BOOLEAN DEFAULT TRUE;

ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_logs ADD COLUMN trace_id VARCHAR(128);
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(128);
ALTER TABLE project_logs ADD COLUMN node_identifier VARCHAR(50);

INSERT INTO users (username, email_address) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project', 50000.00);
INSERT INTO project_tasks (project_id, task_name, status) SELECT project_id, 'Initial Setup', 'IN_PROGRESS' FROM projects WHERE project_name = 'Migration Project';

UPDATE projects SET description = 'Main system migration' WHERE project_name = 'Migration Project';
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';

DELETE FROM project_logs WHERE created_at < NOW() - INTERVAL '1 year';

CREATE INDEX idx_user_email ON users(email_address);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_log_timestamp ON project_logs(created_at);
CREATE INDEX idx_member_user ON project_members(user_id);

ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_performed_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER DEFAULT 7;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN migration_source_id VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN migration_target_id VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(50);

ALTER TABLE users ADD COLUMN access_level VARCHAR(20) DEFAULT 'standard';
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;