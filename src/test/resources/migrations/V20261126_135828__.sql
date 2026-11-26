DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_editor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT ON users TO app_editor;
GRANT SELECT, INSERT, UPDATE ON projects TO app_editor;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_editor;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_editor;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 'Admin', 'User');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Migration Project', 'Complex Database Migration', 1, 50000.00, 'Active');
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Initialize Schema', 1, 1);
INSERT INTO audit_logs (table_name, action_type, user_id) VALUES ('projects', 'INSERT', 1);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE users ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ALTER COLUMN action_type SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;
INSERT INTO users (username, email, first_name, last_name) VALUES ('editor_user', 'editor@example.com', 'Editor', 'User');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Maintenance Project', 'Regular Upkeep', 2, 10000.00, 'Planning');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Initial comment on migration task');
INSERT INTO audit_logs (table_name, action_type, user_id, ip_address) VALUES ('users', 'INSERT', 2, '127.0.0.1');
ALTER TABLE users RENAME COLUMN last_login TO last_access_time;
ALTER TABLE projects RENAME COLUMN budget TO allocated_budget;
ALTER TABLE tasks RENAME COLUMN complexity_level TO task_complexity;
ALTER TABLE task_comments RENAME COLUMN content TO comment_text;
ALTER TABLE audit_logs RENAME COLUMN log_id TO entry_id;
ALTER TABLE project_assignments RENAME COLUMN assignment_id TO record_id;
ALTER TABLE project_members RENAME COLUMN member_id TO membership_id;
UPDATE projects SET status = 'Completed' WHERE name = 'Migration Project';
UPDATE tasks SET priority = 1 WHERE title = 'Initialize Schema';
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE task_comments SET is_flagged = FALSE WHERE comment_text LIKE '%migration%';
UPDATE audit_logs SET action_type = 'UPDATE' WHERE table_name = 'projects';
UPDATE project_assignments SET is_primary = TRUE WHERE user_id = 1;
UPDATE project_members SET role = 'Lead' WHERE project_id = 1;
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Review Logs', 2, 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Reviewing the audit trail');
INSERT INTO audit_logs (table_name, action_type, user_id) VALUES ('tasks', 'INSERT', 2);
INSERT INTO audit_logs (table_name, action_type, user_id) VALUES ('task_comments', 'INSERT', 2);
INSERT INTO audit_logs (table_name, action_type, user_id) VALUES ('project_members', 'INSERT', 1);
INSERT INTO audit_logs (table_name, action_type, user_id) VALUES ('project_assignments', 'INSERT', 2);
UPDATE users SET last_access_time = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE users SET last_access_time = CURRENT_TIMESTAMP WHERE username = 'editor_user';
UPDATE projects SET progress_percentage = 100 WHERE name = 'Migration Project';
UPDATE projects SET progress_percentage = 10 WHERE name = 'Maintenance Project';
UPDATE tasks SET task_complexity = 'High' WHERE title = 'Initialize Schema';
UPDATE tasks SET task_complexity = 'Low' WHERE title = 'Review Logs';
UPDATE audit_logs SET ip_address = '192.168.1.1' WHERE action_type = 'INSERT';
UPDATE project_assignments SET assignment_date = CURRENT_DATE WHERE record_id = 1;
UPDATE project_members SET role = 'Maintainer' WHERE membership_id = 2;
INSERT INTO users (username, email, first_name, last_name) VALUES ('guest_user', 'guest@example.com', 'Guest', 'User');
INSERT INTO projects (name, description, owner_id, allocated_budget, status) VALUES ('Test Project', 'Testing permissions', 3, 0, 'Planning');
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Simple Task', 5, 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Testing system');
INSERT INTO audit_logs (table_name, action_type, user_id) VALUES ('users', 'INSERT', 3);
INSERT INTO audit_logs (table_name, action_type, user_id) VALUES ('projects', 'INSERT', 3);
INSERT INTO audit_logs (table_name, action_type, user_id) VALUES ('tasks', 'INSERT', 3);
INSERT INTO audit_logs (table_name, action_type, user_id) VALUES ('task_comments', 'INSERT', 3);
UPDATE users SET is_active = FALSE WHERE username = 'guest_user';
UPDATE projects SET status = 'Cancelled' WHERE name = 'Test Project';
UPDATE tasks SET priority = 10 WHERE title = 'Simple Task';
UPDATE task_comments SET is_flagged = TRUE WHERE comment_text = 'Testing system';
UPDATE audit_logs SET ip_address = '10.0.0.1' WHERE user_id = 3;
UPDATE project_assignments SET is_primary = FALSE WHERE user_id = 3;
UPDATE project_members SET role = 'Viewer' WHERE membership_id = 3;
COMMIT;