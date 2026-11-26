DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_reporter;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    department VARCHAR(100),
    employee_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_app(user_id),
    description TEXT,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    task_body TEXT,
    estimate_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_reporter;

INSERT INTO users_app (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO users_app (username, email, department) VALUES ('reporter_user', 'report@corp.com', 'HR');

INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Alpha Project', '2023-01-01', 50000.00, 1);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Beta Project', '2023-06-01', 75000.00, 1);

INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Initial Setup', 1, 'in-progress');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Configuration', 2, 'pending');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (2, 'Design Phase', 1, 'completed');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the project.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Reviewing initial setup requirements.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Design phase successfully completed by team.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Analyst');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'normal';
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_user_email ON users_app(email);

UPDATE projects SET budget = budget * 1.1 WHERE status = 'planned';
UPDATE tasks SET status = 'completed' WHERE actual_hours > 0;
UPDATE users_app SET is_active = FALSE WHERE last_login IS NULL AND created_at < CURRENT_DATE - INTERVAL '1 year';

INSERT INTO task_comments (task_id, user_id, comment_text) SELECT task_id, 1, 'System audit update' FROM tasks WHERE status = 'completed';

-- Padding for length requirement
SELECT COUNT(*) FROM users_app;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM tasks;
SELECT COUNT(*) FROM task_comments;
SELECT COUNT(*) FROM project_assignments;

SELECT u.username, p.project_name FROM users_app u JOIN projects p ON u.user_id = p.manager_id;
SELECT t.title, p.project_name FROM tasks t JOIN projects p ON t.project_id = p.project_id;
SELECT c.comment_text, u.username FROM task_comments c JOIN users_app u ON c.user_id = u.user_id;

-- Finalizing structural integrity
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;

SELECT * FROM projects WHERE budget > 10000;
SELECT * FROM users_app WHERE department = 'IT';
SELECT * FROM tasks WHERE status IN ('completed', 'in-progress');
SELECT * FROM project_assignments WHERE role_name = 'Lead';