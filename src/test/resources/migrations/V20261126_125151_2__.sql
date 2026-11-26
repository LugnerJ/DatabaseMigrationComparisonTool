DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(200),
    date_of_birth DATE,
    profile_picture_url VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(150) NOT NULL,
    description TEXT,
    status VARCHAR(20) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE users ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email, password_hash) VALUES ('admin_root', 'admin@sys.local', 'dummy_hash_001');
INSERT INTO users (username, email, password_hash) VALUES ('regular_user', 'user@sys.local', 'dummy_hash_002');

INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'Initial database setup', 50000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Beta', 'Phase two implementation', 75000.00);

INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initialize Schema', 'done');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Create Indexes', 'in_progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Setup Security', 'todo');

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Developer');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration completed successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Still working on the index optimization.');

INSERT INTO project_assignments (user_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (user_id, task_id) VALUES (2, 2);

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(250);
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_tasks_status ON project_tasks(status);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Waiting for credentials.');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Audit Log', 'todo');
INSERT INTO project_assignments (user_id, task_id) VALUES (1, 3);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Consultant');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_projects_active ON projects(is_archived);
CREATE INDEX idx_users_status ON users(account_locked);
CREATE INDEX idx_tasks_flagged ON project_tasks(is_flagged);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Looks good.');
INSERT INTO project_assignments (user_id, task_id) VALUES (2, 4);

ALTER TABLE users RENAME TO system_users;
ALTER TABLE system_users RENAME COLUMN username TO login_name;
ALTER TABLE system_users RENAME COLUMN password_hash TO security_key;
ALTER TABLE system_users RENAME COLUMN is_active TO status_active;

ALTER TABLE system_users RENAME TO users;
ALTER TABLE users RENAME COLUMN login_name TO username;
ALTER TABLE users RENAME COLUMN security_key TO password_hash;
ALTER TABLE users RENAME COLUMN status_active TO is_active;