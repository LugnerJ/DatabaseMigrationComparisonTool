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
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    status VARCHAR(50),
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    assigned_role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_admin;

GRANT SELECT ON users_app TO app_user_reporter;
GRANT SELECT ON projects TO app_user_reporter;
GRANT SELECT ON tasks TO app_user_reporter;
GRANT SELECT ON task_comments TO app_user_reporter;
GRANT SELECT ON project_assignments TO app_user_reporter;

INSERT INTO users_app (username, email, role_level) VALUES ('admin_sys', 'admin@corp.com', 10);
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'Initial Schema Design', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial design finalized');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 1, 'Lead Architect');

ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_app ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_user_email ON users_app(email);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_deadline ON tasks(deadline);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);

INSERT INTO users_app (username, email, role_level, department) VALUES ('reporter_01', 'rep@corp.com', 1, 'Analytics');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 12000.00, 'In Progress');
INSERT INTO tasks (project_id, task_name, priority, status) VALUES (2, 'Setup Infrastructure', 3, 'Open');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Pending approval');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (2, 2, 'Developer');

ALTER TABLE users_app ALTER COLUMN username SET DATA TYPE VARCHAR(512);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(512);
ALTER TABLE tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(512);
ALTER TABLE tasks ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE project_assignments ALTER COLUMN assigned_role SET DATA TYPE VARCHAR(255);

COMMIT;