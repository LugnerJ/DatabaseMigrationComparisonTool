DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    deadline TIMESTAMP WITH TIME ZONE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    title VARCHAR(250) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_name VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE task_assignments (
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, user_id)
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO app_user;

INSERT INTO users (username, email, preferences) VALUES ('admin', 'admin@system.local', 'theme: dark');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha Project', 'Initial migration data', 50000.00);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Setup Database', 'Configure initial schema', 10);

INSERT INTO users (username, email) VALUES ('dev1', 'dev1@system.local');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@system.local');
INSERT INTO users (username, email) VALUES ('manager', 'mgr@system.local');

INSERT INTO projects (owner_id, name, description) VALUES (2, 'Beta Project', 'Research phase');
INSERT INTO projects (owner_id, name, description) VALUES (3, 'Gamma Project', 'Testing phase');

INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Requirements Analysis', 5);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Architecture Design', 8);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Load Testing', 9);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Documentation', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Refactor Queries', 7);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'owner');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'owner');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'manager');

INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (4, 3);
INSERT INTO task_assignments (task_id, user_id) VALUES (5, 3);
INSERT INTO task_assignments (task_id, user_id) VALUES (6, 4);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

UPDATE users SET department = 'IT' WHERE id = 1;
UPDATE users SET department = 'Dev' WHERE id = 2;
UPDATE users SET department = 'QA' WHERE id = 3;
UPDATE users SET department = 'Management' WHERE id = 4;

UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE projects SET priority_level = 2 WHERE id = 2;
UPDATE projects SET priority_level = 3 WHERE id = 3;

UPDATE tasks SET complexity_score = 5 WHERE id = 1;
UPDATE tasks SET complexity_score = 8 WHERE id = 2;
UPDATE tasks SET complexity_score = 3 WHERE id = 3;
UPDATE tasks SET complexity_score = 4 WHERE id = 4;
UPDATE tasks SET complexity_score = 6 WHERE id = 5;
UPDATE tasks SET complexity_score = 2 WHERE id = 6;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_assignments_user ON task_assignments(user_id);

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;