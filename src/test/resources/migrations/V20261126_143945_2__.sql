DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_write;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO projects (project_name, owner_id, budget) VALUES ('Main System Migration', 1, 50000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Database Schema Setup', 'completed');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Permission Configuration', 'in_progress');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Schema created successfully');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Setting up role permissions for app users');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN deadline DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;

INSERT INTO users (username, email, bio) VALUES ('dev_user_01', 'dev01@system.local', 'Backend developer');
INSERT INTO users (username, email, bio) VALUES ('dev_user_02', 'dev02@system.local', 'Frontend developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'developer');

UPDATE tasks SET complexity_score = 5, tags = ARRAY['backend', 'db'] WHERE title = 'Initial Database Schema Setup';
UPDATE tasks SET complexity_score = 3, tags = ARRAY['security', 'admin'] WHERE title = 'Permission Configuration';

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Good work on the schema');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Refining the read access');

-- Finalizing infrastructure
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;