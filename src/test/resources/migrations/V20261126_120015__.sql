DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    full_name TEXT,
    department TEXT,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER,
    manager_name TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    status TEXT DEFAULT 'open',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    is_critical BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    likes_count INTEGER DEFAULT 0
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type TEXT NOT NULL,
    table_name TEXT NOT NULL,
    row_id INTEGER,
    performed_by INTEGER,
    details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address TEXT,
    success BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users, projects, project_tasks, task_comments, project_assignments TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO users (username, email, full_name, department) VALUES ('admin_user', 'admin@corp.com', 'System Administrator', 'IT');
INSERT INTO projects (title, description, budget, status) VALUES ('Project Alpha', 'Infrastructure migration', 50000, 'active');
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup DB', 'in-progress', 20);
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INSERT', 'projects', 'Created new project alpha');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the database setup phase');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead');
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('SCHEMA_CHANGE', 'users', 'Added phone number column');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('SCHEMA_CHANGE', 'projects', 'Added region column');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('SCHEMA_CHANGE', 'project_tasks', 'Added priority label');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('SCHEMA_CHANGE', 'task_comments', 'Added sentiment score');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('SCHEMA_CHANGE', 'audit_logs', 'Added session id');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('SCHEMA_CHANGE', 'project_assignments', 'Added access level');
UPDATE users SET login_count = 1 WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;
UPDATE task_comments SET is_edited = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('UPDATE', 'projects', 'Updated status to completed');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('UPDATE', 'project_tasks', 'Completed initial task');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('UPDATE', 'task_comments', 'Marked comment as edited');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('UPDATE', 'project_assignments', 'Set primary status for lead');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INSERT', 'users', 'Created admin account');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INSERT', 'project_assignments', 'Assigned lead to project');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INSERT', 'task_comments', 'Initial comment posted');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INSERT', 'project_tasks', 'Task defined');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INSERT', 'projects', 'Project entry recorded');
INSERT INTO audit_logs (action_type, table_name, details) VALUES ('INSERT', 'audit_logs', 'Migration sequence completed');