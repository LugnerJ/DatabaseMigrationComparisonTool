DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS app_manager_role;
DROP ROLE IF EXISTS app_viewer_role;
DROP ROLE IF EXISTS app_read_only_user;
DROP ROLE IF EXISTS app_admin_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    full_name TEXT,
    bio TEXT,
    department TEXT,
    phone_number TEXT,
    timezone TEXT DEFAULT 'UTC'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    task_details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    tags TEXT[],
    estimated_hours INTEGER
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_task TEXT
);

CREATE TABLE user_sessions (
    session_id TEXT PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    login_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address TEXT,
    device_info TEXT,
    is_valid BOOLEAN DEFAULT TRUE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    table_name TEXT,
    record_id INTEGER,
    user_id INTEGER REFERENCES users(user_id),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE ROLE app_user_role;
CREATE ROLE app_manager_role;
CREATE ROLE app_viewer_role;

CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager_role;

GRANT app_user_role TO app_admin_user;
GRANT app_manager_role TO app_admin_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('manager', 'manager@corp.com', 'Project Manager');
INSERT INTO users (username, email, full_name) VALUES ('employee', 'emp@corp.com', 'Staff Member');

INSERT INTO projects (project_name, description, budget) VALUES ('Database Migration', 'Migration of legacy schemas', 50000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('API Development', 'New REST API endpoints', 75000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Security Audit', 'Penetration testing', 25000.00);

INSERT INTO tasks (project_id, title, task_details, assigned_user_id) VALUES (1, 'Schema Design', 'Define table structures', 3);
INSERT INTO tasks (project_id, title, task_details, assigned_user_id) VALUES (1, 'Data Mapping', 'Map legacy fields to new format', 3);
INSERT INTO tasks (project_id, title, task_details, assigned_user_id) VALUES (2, 'Auth Middleware', 'Implement JWT validation', 2);
INSERT INTO tasks (project_id, title, task_details, assigned_user_id) VALUES (2, 'Rate Limiting', 'Implement token bucket logic', 2);
INSERT INTO tasks (project_id, title, task_details, assigned_user_id) VALUES (3, 'Log Review', 'Review access logs', 1);

INSERT INTO task_assignments (task_id, user_id, role_in_task) VALUES (1, 3, 'Lead');
INSERT INTO task_assignments (task_id, user_id, role_in_task) VALUES (2, 3, 'Developer');
INSERT INTO task_assignments (task_id, user_id, role_in_task) VALUES (3, 2, 'Senior');
INSERT INTO task_assignments (task_id, user_id, role_in_task) VALUES (4, 2, 'Junior');
INSERT INTO task_assignments (task_id, user_id, role_in_task) VALUES (5, 1, 'Auditor');

INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('CREATE', 'projects', 1, 1, 'Project created by admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('CREATE', 'projects', 2, 1, 'Project created by admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('CREATE', 'projects', 3, 1, 'Project created by admin');
INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('INSERT', 'tasks', 1, 2, 'Task added to migration');
INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('INSERT', 'tasks', 2, 2, 'Task added to migration');
INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('INSERT', 'tasks', 3, 2, 'Task added to api');
INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('INSERT', 'tasks', 4, 2, 'Task added to api');
INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('INSERT', 'tasks', 5, 1, 'Task added to security');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_tag TEXT;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE projects SET version_tag = 'v1.0' WHERE project_id = 1;
UPDATE projects SET version_tag = 'v1.0' WHERE project_id = 2;
UPDATE projects SET version_tag = 'v1.0' WHERE project_id = 3;

ALTER TABLE users ADD COLUMN metadata_info TEXT;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_sessions ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;

INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('UPDATE', 'users', 1, 1, 'Added metadata fields');
INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('UPDATE', 'projects', 1, 1, 'Added category field');
INSERT INTO audit_logs (event_type, table_name, record_id, user_id, details) VALUES ('UPDATE', 'tasks', 1, 1, 'Added severity field');

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM task_assignments;
SELECT * FROM audit_logs;
SELECT * FROM user_sessions;

COMMIT;