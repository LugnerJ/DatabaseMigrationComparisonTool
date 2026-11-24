DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_manager_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name TEXT DEFAULT 'developer'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending',
    assigned_to INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    content TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_assigned TEXT,
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO project_manager_user;

GRANT SELECT, INSERT, UPDATE ON users_app TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT, INSERT, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON users_app TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO users_app (username, email, role_name) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users_app (username, email, role_name) VALUES ('dev_one', 'dev1@example.com', 'developer');
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Alpha Project', 50000.00, '2023-01-01', 1);
INSERT INTO tasks (project_id, task_title, assigned_to) VALUES (1, 'Database Schema Design', 2);
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 2, 'Lead Developer');

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN project_code TEXT;
ALTER TABLE users_app ADD COLUMN phone_number TEXT;
ALTER TABLE users_app ADD COLUMN department TEXT;
ALTER TABLE users_app ADD COLUMN office_location TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_users_username ON users_app(username);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial architecture finished.');
UPDATE tasks SET status = 'in_progress', actual_hours = 10 WHERE task_id = 1;
UPDATE projects SET budget = 55000.00 WHERE project_id = 1;
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Unit Testing', 'pending');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Integration Testing', 'pending');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Documentation', 'pending');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Deployment', 'pending');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Maintenance', 'pending');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Security Review', 'pending');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Optimization', 'pending');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Refactoring', 'pending');
INSERT INTO tasks (project_id, task_title, status) VALUES (1, 'Code Review', 'pending');