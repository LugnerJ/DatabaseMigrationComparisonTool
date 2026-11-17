DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_groups;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    hashed_password TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    failed_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    recovery_key VARCHAR(100),
    preferred_language CHAR(5) DEFAULT 'en-US',
    security_level INTEGER DEFAULT 1,
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    session_timeout INTEGER DEFAULT 3600
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 0,
    owner_id INTEGER REFERENCES users_auth(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    tags TEXT[],
    version_label VARCHAR(50)
);

CREATE TABLE project_groups (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    group_name VARCHAR(255) NOT NULL,
    access_token TEXT,
    is_locked BOOLEAN DEFAULT FALSE,
    group_capacity INTEGER DEFAULT 10
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    notifications_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_auth(id),
    title VARCHAR(1000) NOT NULL,
    task_content TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    is_urgent BOOLEAN DEFAULT FALSE,
    progress_percent INTEGER DEFAULT 0,
    dependency_task_id INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    log_entry_id UUID,
    metadata_info TEXT
);

CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_auth TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_groups TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;

GRANT SELECT ON users_auth TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

INSERT INTO users_auth (username, email, hashed_password) VALUES ('admin_root', 'admin@sys.local', 'iAmAHighlySecure!Password!1');

INSERT INTO projects (name, description, start_date, owner_id) VALUES ('Alpha Project', 'Main system migration', '2023-01-01', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'Initialize Schema', 'Run initial base migration script', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'Configure Roles', 'Setup app_manager and app_user permissions', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'Performance Audit', 'Analyze indexing on project_tasks table', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'Security Review', 'Validate session timeout parameters', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'Backfill Logs', 'Initialize audit log tables', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'Deploy API', 'Connect internal middleware services', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'Final Cleanup', 'Remove temp staging environment entries', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'UAT Testing', 'Begin user acceptance protocol', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'Cache Warmup', 'Populate redis cache for active users', 1);

INSERT INTO project_tasks (project_id, title, task_content, assigned_to) 
VALUES (1, 'Load Balancing', 'Verify proxy settings', 1);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_score INTEGER;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS login_attempt_ip VARCHAR(45);
ALTER TABLE project_groups ADD COLUMN IF NOT EXISTS metadata_json TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_signature TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_department VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE project_groups ADD COLUMN IF NOT EXISTS auto_join_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS source_branch VARCHAR(255);