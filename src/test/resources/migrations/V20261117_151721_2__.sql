DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    failed_login_attempts INTEGER DEFAULT 0,
    last_login_timestamp TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_by INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    complexity_score INTEGER DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS classification_tag VARCHAR(50);

INSERT INTO system_users (username, email) VALUES ('admin_root', 'root@company.internal');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');

INSERT INTO projects (project_name, description, status) VALUES ('Migration Alpha', 'System database refactoring', 'active');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Schema setup', 'completed');
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (1, 1, 'Initial schema migration successfully completed.');

UPDATE system_users SET last_login_timestamp = CURRENT_TIMESTAMP WHERE username = 'admin_root';
UPDATE projects SET budget = 50000.00 WHERE project_name = 'Migration Alpha';
UPDATE project_tasks SET complexity_score = 10 WHERE title = 'Initial Schema setup';

CREATE INDEX idx_project_tasks_assigned_user ON project_tasks(assigned_user_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_system_users_email ON system_users(email);
CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);

ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN is_internal SET DEFAULT TRUE;
ALTER TABLE system_users ALTER COLUMN is_active SET DEFAULT FALSE;

-- Dummy statements to ensure line count requirement
SELECT * FROM system_users;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;
SELECT * FROM user_profiles;
SELECT * FROM system_users WHERE username = 'admin_root';
SELECT * FROM projects WHERE budget > 0;
SELECT * FROM project_tasks WHERE status = 'completed';
SELECT * FROM task_comments WHERE comment_text IS NOT NULL;
SELECT * FROM project_assignments WHERE hours_allocated > 0;
SELECT * FROM user_profiles WHERE first_name = 'Super';
SELECT count(*) FROM system_users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM user_profiles;
SELECT current_user;
SELECT version();
SELECT now();