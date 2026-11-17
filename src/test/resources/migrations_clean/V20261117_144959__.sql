DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_assignments TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Database schema migration', 50000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initialize Schema', 10);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@system.local');
INSERT INTO projects (name, description, budget) VALUES ('Secondary Project', 'Support structure', 10000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Setup environment', 5);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Developer');
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO users (username, email) VALUES ('tester', 'tester@system.local');
INSERT INTO projects (name, description, budget) VALUES ('Testing Project', 'QA and Validation', 5000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Run unit tests', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 2, 'QA Engineer');
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 2);
INSERT INTO users (username, email) VALUES ('manager', 'manager@system.local');
INSERT INTO projects (name, description, budget) VALUES ('HR Project', 'Personnel management', 15000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Update policies', 8);
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 4, 'HR Manager');
INSERT INTO task_assignments (task_id, user_id) VALUES (4, 4);
INSERT INTO users (username, email) VALUES ('guest', 'guest@system.local');
INSERT INTO projects (name, description, budget) VALUES ('Documentation', 'Wiki migration', 2000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (5, 'Draft articles', 0);
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 5, 'Editor');
INSERT INTO task_assignments (task_id, user_id) VALUES (5, 5);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN comment TEXT;
ALTER TABLE users ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE project_members ADD COLUMN last_activity TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN profile_url TEXT;
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE task_assignments ADD COLUMN hours_spent NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN invites_sent INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN metadata TEXT;
ALTER TABLE tasks ADD COLUMN custom_fields TEXT;
ALTER TABLE task_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN can_edit_settings BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN work_type VARCHAR(20)