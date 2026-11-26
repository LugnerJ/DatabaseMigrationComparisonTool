DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_reporter;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    notification_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    hours_logged INTEGER DEFAULT 0,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (name, description, status) VALUES ('Migration Project', 'Database migration tasks', 'active');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Schema Setup', 'in_progress');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started the migration script');
INSERT INTO users (username, email, full_name) VALUES ('reporter_user', 'reporter@example.com', 'Reporting Specialist');
INSERT INTO projects (name, description, status) VALUES ('Analysis Project', 'Reporting and data analysis', 'active');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Drafting Report A', 'todo');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Initial review scheduled');
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@example.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev_two', 'dev2@example.com', 'Developer Two');
INSERT INTO users (username, email, full_name) VALUES ('lead_dev', 'lead@example.com', 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Refactor DB', 'todo');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Index tables', 'todo');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Update docs', 'todo');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Refactoring scheduled for Friday');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 5, 'Please ensure unit tests are updated');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'Will use B-Tree indexes');
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (1, 3);
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (3, 4);
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (4, 5);
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN comment_text TEXT;