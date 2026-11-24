DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    account_balance INTEGER DEFAULT 0,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users_system(user_id),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'planned',
    deadline DATE,
    department_code VARCHAR(20),
    is_public BOOLEAN DEFAULT FALSE,
    project_metadata TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    completion_percentage INTEGER DEFAULT 0,
    task_notes TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users_system TO app_read_user;
GRANT SELECT ON projects TO app_read_user;
GRANT SELECT ON tasks TO app_read_user;
GRANT SELECT ON task_comments TO app_read_user;
GRANT SELECT ON project_assignments TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON users_system TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_write_user;

INSERT INTO users_system (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, manager_id, budget) VALUES ('Alpha Phase', 1, 50000);
INSERT INTO tasks (project_id, task_title, priority) VALUES (1, 'Initial Setup', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting project migration');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;

INSERT INTO users_system (username, email) SELECT 'user_' || i, 'user_' || i || '@test.com' FROM generate_series(1, 10) AS i;
INSERT INTO projects (project_name, budget) SELECT 'Project_' || i, i * 1000 FROM generate_series(2, 5) AS i;

UPDATE projects SET status = 'active' WHERE project_name LIKE 'Project%';
UPDATE tasks SET completion_percentage = 50 WHERE priority > 1;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocation_percent INTEGER DEFAULT 100;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;

DELETE FROM task_comments WHERE author_id IS NULL;

-- Ensure constraints and indices exist
CREATE INDEX IF NOT EXISTS idx_tasks_project ON tasks(project_id);
CREATE INDEX IF NOT EXISTS idx_projects_manager ON projects(manager_id);
CREATE INDEX IF NOT EXISTS idx_comments_task ON task_comments(task_id);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_write_user;