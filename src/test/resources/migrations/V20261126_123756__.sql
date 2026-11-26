DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    preferred_lang VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    birth_date DATE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    theme_preference VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES app_users(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT TRUE,
    priority_level INTEGER,
    category VARCHAR(100),
    metadata_info TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    progress_percent INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(255)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;

GRANT SELECT, INSERT, UPDATE ON projects TO app_editor;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_editor;
GRANT SELECT ON app_users TO app_editor;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('editor_user', 'editor@example.com');

INSERT INTO projects (owner_id, name, budget) VALUES (1, 'Alpha Project', 10000.50);
INSERT INTO projects (owner_id, name, budget) VALUES (1, 'Beta Project', 50000.00);

INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Initial Setup', 'in_progress');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Design Phase', 'todo');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (2, 2, 'Database Schema', 'completed');

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS permissions_json TEXT;

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Editor', 'User');

CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_user_email ON app_users(email);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

UPDATE projects SET budget = budget * 1.1 WHERE priority_level > 5;
UPDATE project_tasks SET status = 'archived' WHERE due_date < CURRENT_DATE - INTERVAL '1 year';
UPDATE app_users SET status = 'suspended' WHERE failed_attempts > 10;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'contributor');

DELETE FROM project_tasks WHERE status = 'deleted';
DELETE FROM projects WHERE name LIKE 'Temporary%';
DELETE FROM app_users WHERE username = 'test_dummy';

COMMENT ON TABLE app_users IS 'Core users for the application';
COMMENT ON COLUMN app_users.username IS 'Unique login identifier';
COMMENT ON TABLE projects IS 'Active projects container';
COMMENT ON COLUMN projects.budget IS 'Financial allocation for project';

ANALYZE app_users;
ANALYZE projects;
ANALYZE project_tasks;