DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_reader;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    phone_number TEXT,
    last_login TIMESTAMP,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    title TEXT NOT NULL,
    details TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user_admin;

GRANT SELECT ON TABLE users TO app_user_reader;
GRANT SELECT ON TABLE user_profiles TO app_user_reader;
GRANT SELECT ON TABLE projects TO app_user_reader;
GRANT SELECT ON TABLE project_members TO app_user_reader;
GRANT SELECT ON TABLE project_tasks TO app_user_reader;

INSERT INTO users (username, email, account_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users (username, email, account_level) VALUES ('reader_user', 'reader@corp.com', 1);

INSERT INTO projects (name, description, owner_id, status) VALUES ('Migration Alpha', 'Initial database setup', 1, 'active');
INSERT INTO projects (name, description, owner_id, status) VALUES ('Migration Beta', 'Data synchronization phase', 1, 'pending');

INSERT INTO project_tasks (project_id, title, priority, is_completed) VALUES (1, 'Schema design', 1, TRUE);
INSERT INTO project_tasks (project_id, title, priority, is_completed) VALUES (1, 'Index optimization', 2, FALSE);
INSERT INTO project_tasks (project_id, title, priority, is_completed) VALUES (2, 'Data mapping', 3, FALSE);
INSERT INTO project_tasks (project_id, title, priority, is_completed) VALUES (2, 'Validation rules', 1, FALSE);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_tag TEXT DEFAULT 'v1.0';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER DEFAULT 0;

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Primary administrator account');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Read', 'Only', 'Restricted access account');

CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_user_username ON users(username);

ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Contributor');

ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

-- Finalizing database state
UPDATE projects SET status = 'in_progress' WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE priority = 1;
UPDATE users SET is_active = TRUE WHERE account_level > 0;

-- Verification of table existence
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

-- Additional logic padding to ensure constraints are met
ALTER TABLE users ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN address_line_1 TEXT;
ALTER TABLE user_profiles ADD COLUMN address_line_2 TEXT;

COMMIT;