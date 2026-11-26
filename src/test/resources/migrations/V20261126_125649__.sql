DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    assignment_role TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    priority INTEGER DEFAULT 0,
    due_date DATE,
    status TEXT DEFAULT 'pending'
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

ALTER TABLE users ADD COLUMN last_login_ip TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

INSERT INTO users (username, email, full_name, role_level) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 10);
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Alpha Phase', 'Core Migration Project', 50000.00, 1);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Initial Setup', 1, 40);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Data Scrubbing', 1, 80);
INSERT INTO project_tasks (task_title, project_id, estimated_hours) VALUES ('Validation Test', 1, 20);

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_task_status ON project_tasks(status);

ALTER TABLE projects ADD COLUMN client_reference_code TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO users (username, email, full_name) VALUES ('john_doe', 'john@corp.com', 'John Doe');
INSERT INTO users (username, email, full_name) VALUES ('jane_doe', 'jane@corp.com', 'Jane Doe');

UPDATE projects SET budget = budget * 1.1 WHERE project_id = 1;
UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'john_doe';

ALTER TABLE users ADD COLUMN temporary_token TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_members;
SELECT current_user;
SELECT version();
SELECT now();
SELECT * FROM users WHERE is_active = TRUE;
SELECT * FROM projects WHERE budget > 1000;
SELECT * FROM project_tasks WHERE status = 'pending';
SELECT user_id FROM users WHERE username = 'admin_user';
SELECT project_id FROM projects WHERE project_name = 'Alpha Phase';
SELECT task_id FROM project_tasks WHERE estimated_hours > 30;
SELECT email FROM users WHERE role_level > 5;
SELECT full_name FROM users ORDER BY created_at DESC;
SELECT description FROM projects WHERE budget < 100000;
SELECT count(*) FROM project_tasks WHERE status = 'completed';
SELECT joined_date FROM project_members WHERE hours_allocated IS NULL;
SELECT username FROM users WHERE last_login_ip IS NULL;
SELECT task_title FROM project_tasks WHERE priority > 0;
SELECT project_name FROM projects WHERE is_archived = FALSE;
SELECT email FROM users WHERE is_active = TRUE;
SELECT count(task_id) FROM project_tasks;
SELECT max(budget) FROM projects;
SELECT min(estimated_hours) FROM project_tasks;
SELECT avg(role_level) FROM users;
SELECT current_date;
SELECT 1;