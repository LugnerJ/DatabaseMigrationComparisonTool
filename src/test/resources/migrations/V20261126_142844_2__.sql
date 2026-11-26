DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    changed_by INTEGER REFERENCES users(user_id),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER DEFAULT 100
);
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 'System', 'Administrator');
INSERT INTO projects (name, description, status, manager_id) VALUES ('Alpha Project', 'Core Infrastructure migration', 'active', 1);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup DB schemas', 1, 'in_progress');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initializing migration scripts');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 1, 100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'contributor';
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_one', 'dev1@example.com', 'Dev', 'One');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Refactor Auth module', 2, 2);
INSERT INTO audit_logs (table_name, action_type, changed_by, ip_address) VALUES ('users', 'INSERT', 1, '127.0.0.1');
INSERT INTO audit_logs (table_name, action_type, changed_by, ip_address) VALUES ('projects', 'UPDATE', 1, '127.0.0.1');
INSERT INTO audit_logs (table_name, action_type, changed_by, ip_address) VALUES ('tasks', 'INSERT', 2, '192.168.1.1');
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_note TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
INSERT INTO users (username, email, first_name, last_name) VALUES ('support_bot', 'support@example.com', 'Support', 'Bot');
INSERT INTO projects (name, description, status, manager_id) VALUES ('Beta Maintenance', 'Regular updates', 'planned', 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 3);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'private';
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN resource_uri VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deadline_alert BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE audit_logs ADD COLUMN original_data TEXT;
ALTER TABLE users ADD COLUMN custom_theme VARCHAR(50);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN analytics_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(12, 2);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE users ADD COLUMN temporary_access_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN auto_close_tasks BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_browser VARCHAR(200);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN notify_on_change BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_headers TEXT;