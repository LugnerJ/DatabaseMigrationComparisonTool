DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by_user_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to_user_id INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_user', 'dev@example.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('guest_user', 'guest@example.com', 'guest');

INSERT INTO projects (title, description, budget, status) VALUES ('Alpha Project', 'Initial development phase', 50000.00, 'active');
INSERT INTO projects (title, description, budget, status) VALUES ('Beta Project', 'Research and integration', 75000.00, 'planning');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup Database', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Create API endpoints', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Draft architecture', 1, 40);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Database schema finalized.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on the authentication flow.');

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_user_id ON tasks(assigned_to_user_id);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);

GRANT SELECT, INSERT, UPDATE ON users TO public;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO public;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO public;
GRANT SELECT, INSERT ON task_comments TO public;
GRANT SELECT ON project_assignments TO public;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'normal';
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'in_progress' WHERE status = 'active';
UPDATE tasks SET priority = 3 WHERE priority = 1 AND estimated_hours > 15;

CREATE OR REPLACE VIEW active_tasks AS 
SELECT t.task_id, t.title, p.title as project_name 
FROM tasks t 
JOIN projects p ON t.project_id = p.project_id 
WHERE t.completed = FALSE;

COMMIT;