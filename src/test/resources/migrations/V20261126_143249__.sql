DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN postal_code TEXT;
ALTER TABLE users ADD COLUMN city TEXT;
ALTER TABLE users ADD COLUMN country TEXT;

ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;

ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE tasks ADD COLUMN phase TEXT;

ALTER TABLE project_members ADD COLUMN assigned_hours_budget INTEGER;
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN;
ALTER TABLE project_members ADD COLUMN reporting_line TEXT;

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;

GRANT SELECT ON users TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON tasks TO report_generator;
GRANT SELECT ON project_members TO report_generator;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (project_name, status) VALUES ('Migration Project', 'active');
INSERT INTO tasks (title, project_id, priority) VALUES ('Implement Schema', 1, 5);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Migration Project';
UPDATE tasks SET actual_hours = 10 WHERE title = 'Implement Schema';
UPDATE project_members SET assigned_hours_budget = 100 WHERE role = 'Lead';

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_members_project_id ON project_members(project_id);
CREATE INDEX idx_members_user_id ON project_members(user_id);

INSERT INTO users (username, email, bio) VALUES ('dev_user', 'dev@example.com', 'Developer');
INSERT INTO users (username, email, bio) VALUES ('manager_user', 'manager@example.com', 'Project Manager');
INSERT INTO users (username, email, bio) VALUES ('viewer_user', 'viewer@example.com', 'Viewer');
INSERT INTO projects (project_name, status) VALUES ('Alpha', 'completed');
INSERT INTO projects (project_name, status) VALUES ('Beta', 'ongoing');
INSERT INTO tasks (title, project_id) VALUES ('Design', 2);
INSERT INTO tasks (title, project_id) VALUES ('Build', 2);
INSERT INTO tasks (title, project_id) VALUES ('Test', 2);
INSERT INTO tasks (title, project_id) VALUES ('Deploy', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Dev');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 2, 'Dev');

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(255);
ALTER TABLE project_members ALTER COLUMN role SET DATA TYPE VARCHAR(50);