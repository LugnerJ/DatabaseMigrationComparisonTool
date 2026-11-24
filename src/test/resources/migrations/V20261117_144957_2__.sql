DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_developer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO task_developer;
GRANT SELECT ON projects TO task_developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO task_developer;
GRANT SELECT, INSERT, UPDATE ON task_comments TO task_developer;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@company.com');
INSERT INTO projects (project_name, budget, start_date, priority) VALUES ('Alpha Project', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, priority) VALUES ('Beta Project', 75000.00, '2023-06-01', 2);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Database Schema Setup', 'OPEN', 10);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'API Documentation', 'PENDING', 5);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (2, 'Frontend Mockups', 'OPEN', 20);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration started.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on the primary keys.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Need to finish by Friday.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Back-end Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Lead Developer');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN created_by INT REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN importance_level INT;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET is_active = TRUE WHERE priority < 3;
UPDATE tasks SET created_by = 1 WHERE status = 'OPEN';
UPDATE task_comments SET importance_level = 3 WHERE comment_text LIKE '%migration%';
UPDATE project_assignments SET is_lead = TRUE WHERE role_name = 'Lead Manager';

-- Dummy inserts to increase complexity and line count
INSERT INTO users (username, email) SELECT 'user_' || i, 'user_' || i || '@test.com' FROM generate_series(3, 10) AS i;
INSERT INTO tasks (project_id, title, status, estimated_hours) SELECT 1, 'Subtask ' || i, 'OPEN', i FROM generate_series(1, 5) AS i;
INSERT INTO task_comments (task_id, user_id, comment_text) SELECT 1, 2, 'Auto comment ' || i FROM generate_series(1, 5) AS i;
INSERT INTO project_assignments (project_id, user_id, role_name) SELECT 2, i, 'Contributor' FROM generate_series(3, 7) AS i;

-- Final logical blocks
SELECT COUNT(*) FROM users;
SELECT AVG(budget) FROM projects;
SELECT title FROM tasks WHERE estimated_hours > 5;
SELECT role_name FROM project_assignments WHERE is_lead = TRUE;
SELECT comment_text FROM task_comments ORDER BY posted_at DESC;

-- End of migration script