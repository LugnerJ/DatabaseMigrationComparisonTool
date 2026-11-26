DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS report_viewer;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    full_name TEXT,
    bio TEXT,
    location TEXT,
    avatar_url TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role TEXT NOT NULL
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title TEXT NOT NULL,
    status TEXT NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES app_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_service_user;
GRANT SELECT ON app_users TO report_viewer;
GRANT SELECT ON user_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project', 50000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Initial Schema Setup', 'In Progress', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting database migration.');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (1, 'Administrator', 'System Administrator Account');
INSERT INTO app_users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO app_users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO app_users (username, email) VALUES ('dev_three', 'dev3@example.com');
INSERT INTO app_users (username, email) VALUES ('dev_four', 'dev4@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 25000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Developer');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (2, 'Setup environment', 'Done', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Environment configured.');
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (2, 'Developer One', 'Backend Specialist');
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (3, 'Developer Two', 'Frontend Specialist');
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (4, 'Developer Three', 'QA Specialist');
INSERT INTO user_profiles (user_id, full_name, bio) VALUES (5, 'Developer Four', 'DevOps Specialist');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Database Audit', 'Pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Review', 'Pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Documentation', 'Pending', 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Audit needed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Review scheduled.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Docs in progress.');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 4);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 5);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Tester');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Ops');
ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE user_profiles ADD COLUMN social_link TEXT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;