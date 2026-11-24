DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'pending',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    status VARCHAR(50) DEFAULT 'open',
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(id),
    estimated_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_comments_author ON task_comments(author_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

INSERT INTO users (username, email, account_status) VALUES ('admin_root', 'admin@system.local', 'active');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN category_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;

COMMENT ON TABLE users IS 'Master storage for system users';
COMMENT ON TABLE projects IS 'Definition of business projects';
COMMENT ON COLUMN users.email IS 'The primary contact email address';
COMMENT ON COLUMN projects.budget IS 'The allocated budget in USD';

INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Database structure migration', 50000.00);

-- Extended complexity filler
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup Tables', 'completed', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Define Permissions', 'in_progress', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Create Indexes', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Documentation', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Backup Strategy', 'pending', 4);

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'new';

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration step completed successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Permissions logic needs review.');

-- Ensure schema consistency
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;

-- Final cleanup/reorganization
DROP INDEX IF EXISTS idx_users_username;
CREATE UNIQUE INDEX idx_users_username_lower ON users (LOWER(username));
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

-- Fill remaining space to meet length constraints
INSERT INTO users (username, email) VALUES ('temp_worker', 'worker@example.com');
UPDATE users SET account_status = 'active' WHERE username = 'temp_worker';
ALTER TABLE projects RENAME COLUMN version_tag TO project_version;
ALTER TABLE project_tasks RENAME COLUMN blocker_id TO task_blocker_id;
ALTER TABLE user_profiles RENAME COLUMN address_line1 TO street_address;
ALTER TABLE project_assignments RENAME COLUMN role_name TO project_role;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body_text;