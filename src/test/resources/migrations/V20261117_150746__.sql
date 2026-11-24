DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_viewer;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'planning',
    owner_id INTEGER REFERENCES users_app(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_viewer;
INSERT INTO users_app (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Alpha Project', '2023-01-01', 50000.00, 'active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Beta Project', '2023-06-01', 75000.00, 'planning');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize schema', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Implement Auth', 'OAuth2 integration', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'UI Design', 'Create wireframes', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the implementation.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Need more requirements.');
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE users_app ALTER COLUMN username TYPE VARCHAR(512);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(512);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(512);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(2048);
INSERT INTO users_app (username, email, role) VALUES ('guest_viewer', 'guest@corp.com', 'viewer');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 1, 'Manager');
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_assignments_user_id ON project_assignments(user_id);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Testing', 'QA phase', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Deployment', 'AWS setup', 5);
UPDATE projects SET budget = budget * 1.1 WHERE status = 'active';
UPDATE tasks SET priority = priority + 1 WHERE priority < 5;
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Testing requires resources');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Deployment scheduled for Friday');
UPDATE users_app SET is_active = FALSE WHERE username = 'guest_viewer';
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_ref VARCHAR(100);
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Gamma Project', '2024-01-01', 10000.00, 'planning');
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Gamma Setup', 'Basic infra', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Initial commit');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (3, 1, 'Developer');
INSERT INTO users_app (username, email, role) VALUES ('dev_user', 'dev@corp.com', 'developer');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Refactor', 'Clean code', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'Code review needed');
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Project';
UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE project_id = 3;