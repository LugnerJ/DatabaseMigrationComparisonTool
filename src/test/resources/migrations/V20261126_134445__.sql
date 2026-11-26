DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role_name) VALUES ('dev_one', 'dev1@corp.com', 'dev');

INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Database Migration Phase 1', '2023-10-01', 50000.00, 'in_progress');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Cloud Infrastructure', '2023-11-15', 75000.00, 'planned');

INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Schema Design', 'completed', 10);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Data Import', 'in_progress', 20);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema finalized successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Still mapping fields.');

GRANT SELECT, INSERT, UPDATE ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;

GRANT ALL PRIVILEGES ON TABLE users TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE tasks TO project_manager;
GRANT ALL PRIVILEGES ON TABLE task_comments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO project_manager;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

COMMENT ON TABLE users IS 'Master table for all system users';
COMMENT ON TABLE projects IS 'Stores high-level project metadata';
COMMENT ON TABLE tasks IS 'Tracks individual work items per project';
COMMENT ON TABLE task_comments IS 'Communication logs for specific tasks';
COMMENT ON TABLE project_assignments IS 'Links users to projects with specific roles';

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_assignments_user_id ON project_assignments(user_id);
CREATE INDEX idx_users_username ON users(username);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;

UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE tasks SET status = 'completed' WHERE task_id = 1;
UPDATE users SET is_active = TRUE WHERE username = 'dev_one';
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE user_id = 1;

VACUUM ANALYZE users;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE task_comments;
VACUUM ANALYZE project_assignments;