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
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    user_metadata TEXT
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name TEXT,
    last_name TEXT,
    date_of_birth DATE,
    bio TEXT,
    location_city TEXT,
    phone_number TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    member_id INTEGER NOT NULL REFERENCES project_members(member_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_app;
GRANT SELECT ON TABLE users TO data_analyst_app;
GRANT SELECT ON TABLE user_profiles TO data_analyst_app;
GRANT SELECT ON TABLE projects TO data_analyst_app;
GRANT SELECT ON TABLE project_members TO data_analyst_app;
GRANT SELECT ON TABLE project_tasks TO data_analyst_app;
GRANT SELECT ON TABLE task_comments TO data_analyst_app;
GRANT SELECT ON TABLE project_assignments TO data_analyst_app;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);
INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@org.com', 'IT');
INSERT INTO projects (project_name, budget) VALUES ('System Migration', 50000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Creation', 10.5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (task_id, member_id) VALUES (1, 1);
UPDATE users SET login_count = 1 WHERE username = 'admin_user';
UPDATE projects SET status = 'in_progress' WHERE project_name = 'System Migration';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Schema Creation';
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_members SET role_name = 'Principal Architect' WHERE member_id = 1;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
INSERT INTO users (username, email, department) VALUES ('dev_user_1', 'dev1@org.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('dev_user_2', 'dev2@org.com', 'Engineering');
INSERT INTO projects (project_name, budget) VALUES ('Database Optimization', 25000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Indexing', 5.0);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Developer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Index creation started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Indexing in progress');
INSERT INTO project_assignments (task_id, member_id) VALUES (2, 2);
INSERT INTO project_assignments (task_id, member_id) VALUES (2, 3);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_user_1';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_user_2';