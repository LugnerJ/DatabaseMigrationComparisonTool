DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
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
    status VARCHAR(50) DEFAULT 'open',
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES users(user_id),
    change_description TEXT,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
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
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_history TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE task_history_history_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE task_comments_comment_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_assignments_assignment_id_seq TO application_user;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (project_name, description, manager_id) VALUES ('Core System Refactor', 'Migration and cleanup of base services', 1);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Setup DB', 'Initialize base schemas', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration initialized successfully.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Project Lead');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_history ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET status = 'in_progress' WHERE project_name = 'Core System Refactor';
UPDATE tasks SET status = 'completed' WHERE title = 'Setup DB';
UPDATE task_history SET severity_level = 'low' WHERE change_description LIKE '%initial%';
UPDATE task_comments SET is_private = TRUE WHERE comment_text LIKE '%secret%';
UPDATE project_assignments SET is_lead = TRUE WHERE role_name = 'Project Lead';
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_project_assignments_user ON project_assignments(user_id);
INSERT INTO users (username, email, full_name) VALUES ('dev_user_01', 'dev01@corp.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev_user_02', 'dev02@corp.com', 'Developer Two');
INSERT INTO users (username, email, full_name) VALUES ('dev_user_03', 'dev03@corp.com', 'Developer Three');
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'UI Component Library', 'Design system implementation', 2);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'API Gateway', 'Setup Kong or Nginx', 3);
INSERT INTO task_history (task_id, changed_by, change_description, severity_level) VALUES (1, 1, 'Project status updated', 'medium');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Starting the UI work.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'API endpoint configuration required.');
ALTER TABLE users ALTER COLUMN full_name SET DEFAULT 'Unknown';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'backlog';
ALTER TABLE task_history ALTER COLUMN severity_level SET DEFAULT 'info';
ALTER TABLE task_comments ALTER COLUMN comment_text SET DEFAULT '';
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'member';
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT * FROM users WHERE is_active = TRUE;
SELECT * FROM tasks WHERE status = 'open';
SELECT * FROM projects WHERE budget > 0;
COMMIT;