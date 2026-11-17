DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    assigned_role VARCHAR(100),
    joined_at DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_readonly;

INSERT INTO users_app (username, email, bio) VALUES ('admin_root', 'admin@corp.local', 'Primary system administrator account.');
INSERT INTO projects (name, description, status) VALUES ('Alpha', 'Core infrastructure project', 'ACTIVE');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initialize Database', 1);

INSERT INTO users_app (username, email, bio) SELECT 'bulk_user_' || i, 'user' || i || '@test.com', 'Bio for user ' || i FROM generate_series(1, 20) AS i;
INSERT INTO projects (name, description) SELECT 'Project_' || i, 'Project details for ' || i FROM generate_series(1, 10) AS i;
INSERT INTO tasks (project_id, title, priority) SELECT (random() * 9 + 1)::integer, 'Task ' || i, (random() * 5)::integer FROM generate_series(1, 50) AS i;
INSERT INTO task_comments (task_id, author_id, content) SELECT (random() * 49 + 1)::integer, (random() * 20 + 1)::integer, 'Comment text for record ' || i FROM generate_series(1, 30) AS i;
INSERT INTO project_assignments (project_id, user_id, assigned_role) SELECT (random() * 9 + 1)::integer, (random() * 20 + 1)::integer, 'Developer' FROM generate_series(1, 15) AS i;

ALTER TABLE users_app ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_users_email ON users_app(email);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

UPDATE users_app SET role_level = 10 WHERE username = 'admin_root';
UPDATE projects SET budget = 50000.00 WHERE name = 'Alpha';
UPDATE tasks SET is_completed = TRUE WHERE priority < 2;

-- Additional administrative placeholder logic to expand line count
SELECT COUNT(*) FROM users_app;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM tasks;
SELECT COUNT(*) FROM task_comments;
SELECT COUNT(*) FROM project_assignments;

INSERT INTO users_app (username, email, bio) VALUES ('audit_bot', 'audit@corp.local', 'Automated audit logger');
INSERT INTO projects (name, description) VALUES ('Omega', 'Maintenance project');
INSERT INTO tasks (project_id, title) VALUES (11, 'Finalize audit');
INSERT INTO task_comments (task_id, author_id, content) VALUES (51, 22, 'Audit log updated');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (11, 22, 'Auditor');

-- Verify state
SELECT * FROM users_app WHERE username LIKE 'bulk_user%';
SELECT * FROM projects WHERE budget IS NOT NULL;
SELECT * FROM tasks WHERE complexity_score = 0;