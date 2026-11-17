DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_app;
DROP USER IF EXISTS data_analyst_app;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    bio TEXT,
    avatar_url TEXT,
    timezone TEXT DEFAULT 'UTC',
    preferences_json TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'active'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'pending'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    allocated_hours INTEGER,
    remarks TEXT
);
CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_app;
GRANT SELECT ON users TO data_analyst_app;
GRANT SELECT ON projects TO data_analyst_app;
GRANT SELECT ON project_tasks TO data_analyst_app;
GRANT SELECT ON project_assignments TO data_analyst_app;
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Infrastructure Migration', 50000.00);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Schema Design', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Roles Setup', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Performance Tuning', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Schema created successfully');
INSERT INTO project_assignments (project_id, task_id, allocated_hours) VALUES (1, 1, 40);
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planning';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users RENAME COLUMN full_name TO display_name;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE project_members RENAME COLUMN joined_date TO start_date;
ALTER TABLE project_assignments RENAME COLUMN remarks TO notes;
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
GRANT USAGE ON SCHEMA public TO project_manager_app;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO project_manager_app;
GRANT USAGE ON SCHEMA public TO data_analyst_app;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO data_analyst_app;