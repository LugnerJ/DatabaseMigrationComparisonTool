DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    user_settings TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft',
    budget REAL DEFAULT 0.0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT DEFAULT 0,
    difficulty_level INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    member_id INT REFERENCES project_members(member_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT DEFAULT 0.0;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
INSERT INTO users (username, email, bio, department) VALUES ('admin_user', 'admin@corp.com', 'System administrator', 'IT');
INSERT INTO projects (owner_id, name, description, category) VALUES (1, 'Alpha Project', 'Initial development phase', 'Research');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Database Setup', 'Initialize production schema');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting schema migration...');
INSERT INTO users (username, email, bio, department) VALUES ('dev_user', 'dev@corp.com', 'Senior Developer', 'Engineering');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Migration Scripts', 'Write complex SQL for migration');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on long script');
INSERT INTO project_assignments (task_id, member_id, notes) VALUES (1, 1, 'Primary assignment');
INSERT INTO project_assignments (task_id, member_id, notes) VALUES (2, 1, 'Secondary assignment');
UPDATE users SET login_count = 1 WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE name = 'Alpha Project';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Database Setup';
UPDATE task_comments SET visibility = 'private' WHERE comment_text LIKE '%schema%';
DELETE FROM task_comments WHERE comment_id > 1000;
DELETE FROM project_assignments WHERE assignment_id > 1000;
DELETE FROM project_tasks WHERE task_id > 1000;
DELETE FROM project_members WHERE member_id > 1000;
DELETE FROM projects WHERE project_id > 1000;
DELETE FROM users WHERE user_id > 1000;
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_members;
SELECT count(*) FROM project_assignments;
SELECT username, email FROM users WHERE is_active = TRUE;
SELECT name, status FROM projects WHERE is_archived = FALSE;
SELECT title, due_date FROM project_tasks WHERE is_completed = FALSE;
SELECT comment_text FROM task_comments WHERE visibility = 'public';
SELECT role FROM project_members WHERE project_id = 1;
SELECT notes FROM project_assignments WHERE assigned_date > '2023-01-01';
ANALYZE users;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE task_comments;
ANALYZE project_members;
ANALYZE project_assignments;