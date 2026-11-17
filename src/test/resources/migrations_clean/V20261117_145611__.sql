DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    priority INTEGER,
    deadline DATE,
    manager_name VARCHAR(100),
    department_code VARCHAR(20),
    internal_ref_id UUID,
    client_contact VARCHAR(255),
    estimated_hours INTEGER,
    tags TEXT[]
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    assigned_to VARCHAR(100),
    start_date TIMESTAMP WITH TIME ZONE,
    end_date TIMESTAMP WITH TIME ZONE,
    complexity_score SMALLINT,
    is_blocked BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_by VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    dependency_task_id INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_body TEXT NOT NULL,
    author_id VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    version_number INTEGER DEFAULT 1
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    preferred_language VARCHAR(10),
    theme_setting VARCHAR(20),
    profile_data TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON users_profiles TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(status, notes) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS status_label VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_trail TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS migration_version INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS effort_estimate INTERVAL;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS external_provider_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(1024);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score REAL;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS password_hash TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_level INTEGER;

CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_users_username ON users_profiles(username);
CREATE INDEX idx_assignments_user_id ON project_assignments(user_id);

INSERT INTO projects (name, budget, status_label) VALUES ('Alpha', 100000.00, 'in-progress');
INSERT INTO projects (name, budget, status_label) VALUES ('Beta', 50000.00, 'planning');
INSERT INTO users_profiles (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO tasks (title, project_id, status) VALUES ('Database Schema Migration', 1, 'in-progress');
INSERT INTO task_comments (task_id, comment_body, author_id) VALUES (1, 'Initial migration started', 'admin_user');

ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE users_profiles ALTER COLUMN is_verified SET DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS time_spent INTERVAL;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS original_estimate INTERVAL;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS bio_text TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS profile_picture_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assigned_by VARCHAR(100)