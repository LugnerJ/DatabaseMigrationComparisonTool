DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    due_date TIMESTAMP,
    created_by INT REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role_name) VALUES ('pm_user', 'pm@corp.com', 'manager');
INSERT INTO users (username, email, role_name) VALUES ('dev_user', 'dev@corp.com', 'developer');

INSERT INTO projects (project_name, budget, status, manager_id) VALUES ('Alpha Platform', 50000.00, 'active', 2);
INSERT INTO projects (project_name, budget, status, manager_id) VALUES ('Beta Migration', 75000.00, 'planned', 2);

INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by) VALUES (1, 'Database Schema Setup', 1, 10, 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by) VALUES (1, 'API Integration', 2, 20, 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by) VALUES (2, 'Data Cleaning', 3, 40, 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Initial setup started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Schema normalization applied');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Blocked by external dependency');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Ensure backup before running');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'System Administrator');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';

UPDATE projects SET priority_level = 1 WHERE status = 'active';
UPDATE projects SET priority_level = 2 WHERE status = 'planned';

UPDATE tasks SET is_completed = TRUE WHERE priority = 1;

ALTER TABLE users ADD COLUMN department_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_score INT;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);

UPDATE users SET department_name = 'Engineering';
UPDATE projects SET client_name = 'Acme Corp';
UPDATE tasks SET severity_score = 5;

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_users_email ON users(email);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

INSERT INTO users (username, email, role_name, department_name) VALUES ('guest_account', 'guest@corp.com', 'viewer', 'Operations');

ANALYZE users;
ANALYZE projects;
ANALYZE tasks;
ANALYZE task_comments;
ANALYZE project_assignments;