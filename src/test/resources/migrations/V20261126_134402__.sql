DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated NUMERIC(10, 2),
    active_status BOOLEAN DEFAULT TRUE
);
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;
GRANT SELECT ON users TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;
GRANT SELECT ON tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;
GRANT SELECT ON project_assignments TO app_viewer;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preference_theme VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN location VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN signed_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
INSERT INTO users (username, email, account_level) VALUES ('admin_user', 'admin@example.com', 99);
INSERT INTO projects (name, status, budget) VALUES ('System Migration', 'In Progress', 50000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Setup Database', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial setup completed');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (1, 1, 120.00);
INSERT INTO users (username, email, account_level) VALUES ('dev_user_01', 'dev01@example.com', 1);
INSERT INTO users (username, email, account_level) VALUES ('dev_user_02', 'dev02@example.com', 1);
INSERT INTO users (username, email, account_level) VALUES ('dev_user_03', 'dev03@example.com', 1);
INSERT INTO projects (name, status, budget) VALUES ('Cloud Infra', 'Pending', 75000.00);
INSERT INTO projects (name, status, budget) VALUES ('API Gateway', 'Active', 25000.00);
INSERT INTO projects (name, status, budget) VALUES ('Security Audit', 'Active', 10000.00);
INSERT INTO projects (name, status, budget) VALUES ('UI Refactor', 'Pending', 15000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Networking config', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Endpoint Auth', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Dependency Check', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (5, 'CSS Variables', 2);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Networking is solid');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Auth logic updated');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 1, 'Audit results pending');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 2, 'UI looks clean');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (2, 2, 80.00);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (3, 3, 40.00);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (4, 1, 20.00);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (5, 2, 60.00);
INSERT INTO users (username, email, account_level) VALUES ('qa_user', 'qa@example.com', 2);
INSERT INTO projects (name, status, budget) VALUES ('Legacy Cleanup', 'Closed', 5000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (6, 'Archive logs', 4);
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 4, 'Archiving complete');
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (6, 4, 10.00);