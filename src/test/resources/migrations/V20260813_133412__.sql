DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'pending',
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON tasks, task_comments, project_assignments TO app_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (name, budget, owner_id) VALUES ('Alpha', 50000.00, 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 5);

INSERT INTO users (username, email) SELECT 'user_' || i, 'user_' || i || '@test.com' FROM generate_series(1, 20) AS i;
INSERT INTO projects (name, budget, owner_id) SELECT 'Project_' || i, i * 1000, 1 FROM generate_series(2, 21) AS i;
INSERT INTO tasks (project_id, title, priority) SELECT (i % 20) + 1, 'Task_' || i, (i % 5) + 1 FROM generate_series(1, 50) AS i;
INSERT INTO task_comments (task_id, user_id, content) SELECT (i % 50) + 1, (i % 20) + 1, 'Comment text number ' || i FROM generate_series(1, 100) AS i;
INSERT INTO project_assignments (project_id, user_id, role) SELECT (i % 20) + 1, (i % 20) + 1, 'Developer' FROM generate_series(1, 30) AS i;

UPDATE tasks SET status = 'completed' WHERE priority > 3;
UPDATE projects SET budget = budget * 1.1 WHERE name LIKE 'Project%';
DELETE FROM task_comments WHERE content LIKE '%50';

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'active';

INSERT INTO users (username, email) VALUES ('audit_bot', 'audit@corp.com');
INSERT INTO projects (name, budget) VALUES ('Maintenance', 1000.00);
INSERT INTO tasks (project_id, title) VALUES (22, 'System Cleanup');
INSERT INTO task_comments (task_id, user_id, content) VALUES (51, 22, 'Cleaned logs');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (22, 22, 'Manager');

UPDATE users SET is_active = FALSE WHERE username LIKE 'user_1_';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE budget > 10000;
UPDATE tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE status = 'pending';

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;

INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Legacy task', 1);

UPDATE tasks SET title = 'Urgent' WHERE priority = 5;
UPDATE tasks SET title = 'Routine' WHERE priority = 1;

DROP TABLE IF EXISTS audit_logs;
CREATE TABLE audit_logs (log_id SERIAL PRIMARY KEY, action VARCHAR(50), log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action) VALUES ('Migration Completed');