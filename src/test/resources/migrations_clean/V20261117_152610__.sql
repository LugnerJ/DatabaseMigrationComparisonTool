DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE users_app (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_app(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users_app(id),
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users_app(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_app(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_admin;

GRANT SELECT ON users_app TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

ALTER TABLE users_app ADD COLUMN IF NOT EXISTS internal_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimation_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_level INTEGER DEFAULT 1;

INSERT INTO users_app (username, email, bio) VALUES ('admin_sys', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (name, description, status) VALUES ('Migration Alpha', 'Initial database migration phase', 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup Schema', 'COMPLETED');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Schema created successfully');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Owner');

CREATE INDEX idx_users_username ON users_app(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);

ALTER TABLE users_app RENAME COLUMN preferred_language TO lang_pref;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE tasks RENAME COLUMN description TO notes;
ALTER TABLE task_comments RENAME COLUMN comment_text TO content;
ALTER TABLE project_assignments RENAME COLUMN role_name TO job_role;

INSERT INTO users_app (username, email, bio) VALUES ('dev_user', 'dev@corp.com', 'Senior Developer');
INSERT INTO projects (name, details, status) VALUES ('Cloud Shift', 'Moving infrastructure to cloud', 'PLANNED');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Load Balance Config', 'PLANNED');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Pending review');
INSERT INTO project_assignments (project_id, user_id, job_role) VALUES (2, 2, 'Lead');

UPDATE users_app SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_sys';
UPDATE projects SET status = 'ACTIVE' WHERE name = 'Cloud Shift';
UPDATE tasks SET estimation_hours = 40 WHERE title = 'Load Balance Config';
UPDATE task_comments SET is_public = TRUE WHERE content = 'Pending review';
UPDATE project_assignments SET access_level = 5 WHERE job_role = 'Owner';

INSERT INTO users_app (username, email, bio) VALUES ('support_user', 'support@corp.com', 'Support Staff');
INSERT INTO projects (name, details, status) VALUES ('Maintenance', 'Routine patching', 'ACTIVE');
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Patch SQL engine', 'PLANNED');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Scheduled for midnight');
INSERT INTO project_assignments (project_id, user_id, job_role) VALUES (3, 3, 'Support Lead');

UPDATE users_app SET internal_code = 'ADM-001' WHERE username = 'admin_sys';
UPDATE users_app SET internal_code = 'DEV-001' WHERE username = 'dev_user';
UPDATE users_app SET internal_code = 'SUP-001' WHERE username = 'support_user';
UPDATE projects SET department_id = 101 WHERE name = 'Migration Alpha';
UPDATE projects SET department_id = 202 WHERE name = 'Cloud Shift';
UPDATE projects SET department_id = 303 WHERE name = 'Maintenance';

ALTER TABLE users_app ALTER COLUMN username TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN content TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN job_role TYPE VARCHAR(200);

DELETE FROM project_assignments WHERE job_role = 'Lead';
DELETE FROM task_comments WHERE content = 'Pending review';
DELETE FROM tasks WHERE title = 'Load Balance Config';
DELETE FROM projects WHERE name = 'Cloud Shift'