DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_worker;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    avatar_url TEXT,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    status TEXT DEFAULT 'open',
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    active BOOLEAN DEFAULT TRUE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_worker;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO system_users (username, email) VALUES ('worker_user', 'worker@corp.com');

INSERT INTO projects (project_name, description, budget) VALUES ('Alpha Project', 'Core System Upgrade', 50000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Beta Project', 'Mobile App Refactor', 75000.00);

INSERT INTO project_tasks (project_id, title, status) SELECT project_id, 'Initialize Repo', 'done' FROM projects WHERE project_name = 'Alpha Project';
INSERT INTO project_tasks (project_id, title, status) SELECT project_id, 'Design DB', 'in_progress' FROM projects WHERE project_name = 'Alpha Project';
INSERT INTO project_tasks (project_id, title, status) SELECT project_id, 'Setup CI/CD', 'todo' FROM projects WHERE project_name = 'Alpha Project';

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Repository successfully initialized.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Working on ER diagrams.');

ALTER TABLE system_users ADD COLUMN department TEXT DEFAULT 'General';
ALTER TABLE projects ADD COLUMN status_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE user_profiles ADD COLUMN phone_number TEXT;
ALTER TABLE user_profiles ADD COLUMN office_location TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN password_expiry_date TIMESTAMP;
ALTER TABLE system_users ADD COLUMN timezone TEXT DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;

ALTER TABLE system_users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE system_users ALTER COLUMN email TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(200);

UPDATE projects SET budget = budget * 1.10 WHERE budget < 60000;
UPDATE project_tasks SET status = 'blocked' WHERE priority > 8;
UPDATE system_users SET is_active = FALSE WHERE last_login < CURRENT_DATE - INTERVAL '90 days';

DELETE FROM task_comments WHERE is_flagged = TRUE;
DELETE FROM project_members WHERE vacation_mode = TRUE AND role_name = 'temporary';

VACUUM ANALYZE system_users;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;