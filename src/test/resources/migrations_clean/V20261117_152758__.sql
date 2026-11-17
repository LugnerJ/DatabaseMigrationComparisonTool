DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO team_member;
GRANT SELECT ON projects TO team_member;
GRANT SELECT, INSERT ON tasks TO team_member;
GRANT SELECT, INSERT ON task_comments TO team_member;
GRANT SELECT ON project_assignments TO team_member;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Alpha Phase', 'Core engine development', 50000.00, 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize schema', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Refactor', 'Clean code base', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Testing', 'Unit tests', 3);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial task assigned');

INSERT INTO users (username, email, full_name) SELECT 'u' || i, 'u' || i || '@test.com', 'User ' || i FROM generate_series(1, 20) AS i;
INSERT INTO projects (project_name, budget) SELECT 'Project ' || i, i * 1000.50 FROM generate_series(2, 10) AS i;
INSERT INTO tasks (project_id, title) SELECT (i % 9) + 1, 'Task ' || i FROM generate_series(4, 50) AS i;
INSERT INTO task_comments (task_id, user_id, content) SELECT (i % 47) + 1, (i % 20) + 1, 'Comment detail ' || i FROM generate_series(2, 50) AS i;
INSERT INTO project_assignments (project_id, user_id, role) SELECT (i % 9) + 1, (i % 20) + 1, 'Contributor' FROM generate_series(1, 30) AS i;

UPDATE projects SET status = 'active' WHERE budget > 5000;
UPDATE tasks SET priority = 5 WHERE title LIKE '%Refactor%';
UPDATE users SET is_active = FALSE WHERE username LIKE 'u1%';

INSERT INTO task_comments (task_id, user_id, content) 
SELECT task_id, 1, 'Batch automated note' FROM tasks WHERE priority > 3;

INSERT INTO project_assignments (project_id, user_id, role) 
SELECT project_id, 1, 'Supervisor' FROM projects WHERE budget > 8000;

UPDATE projects SET description = 'Extended project scope with high budget allocation' WHERE budget > 7000;

INSERT INTO task_comments (task_id, user_id, content) 
SELECT t.task_id, u.user_id, 'Cross-ref note' 
FROM tasks t, users u 
WHERE t.title = 'Setup DB' AND u.username = 'admin_user';

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;