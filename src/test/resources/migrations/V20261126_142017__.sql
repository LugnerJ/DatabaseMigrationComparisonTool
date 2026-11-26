DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    biography TEXT,
    profile_picture_url VARCHAR(512),
    preferences_theme VARCHAR(50) DEFAULT 'light',
    preferences_notifications BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_app(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    tags TEXT[],
    metadata_info TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_app(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    is_urgent BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    created_by INTEGER REFERENCES users_app(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_manager BOOLEAN DEFAULT FALSE,
    permission_level INTEGER DEFAULT 1
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_admin;
GRANT SELECT ON users_app TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
INSERT INTO users_app (username, email, biography) VALUES ('admin_root', 'root@example.com', 'System administrator account for operations.');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Initial Setup', 'Migration project initialization', 5000.00, 'active');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task A', 'Complete documentation', 'in_progress');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task B', 'Implement security', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task C', 'Refactor database', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task D', 'Review logs', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task E', 'Backup data', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task F', 'Update schemas', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task G', 'Test connectivity', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task H', 'Apply patches', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task I', 'Clean cache', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Task J', 'Audit users', 'todo');
INSERT INTO project_members (project_id, user_id, role, is_manager) VALUES (1, 1, 'admin', TRUE);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS address_line1 TEXT;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS company_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS review_notes TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT FALSE;