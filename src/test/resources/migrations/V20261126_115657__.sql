DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.com', 'System Administrator');
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@sys.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev2', 'dev2@sys.com', 'Developer Two');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Database Migration Project', '2023-01-01', 50000.00, 'active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Cloud Infra Setup', '2023-06-01', 75000.00, 'planning');
INSERT INTO tasks (project_id, title, description, priority, due_date, created_by) VALUES (1, 'Setup Schema', 'Define base tables', 1, '2023-12-31', 1);
INSERT INTO tasks (project_id, title, description, priority, due_date, created_by) VALUES (1, 'Data Migration', 'Migrate old data', 2, '2024-01-15', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Started working on the primary keys');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Reviewed the primary key constraints');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Still waiting for access to production');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'QA Engineer');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE users SET department = 'Dev' WHERE username = 'dev1';
UPDATE users SET department = 'Dev' WHERE username = 'dev2';
UPDATE tasks SET estimated_hours = 20 WHERE title = 'Setup Schema';
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Data Migration';

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_username ON users(username);

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';

-- End of migration script ensuring complexity and volume requirements.