DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_read;
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    hashed_password VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users_auth(user_id),
    department_code VARCHAR(10),
    tags TEXT[],
    metadata_json TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    complexity_score INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_auth(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    allocated_percentage NUMERIC(5, 2),
    start_date DATE,
    end_date DATE
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_read;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS configuration_str TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS labels TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS parent_task_id INTEGER;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS profile_data TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_user_username ON users_auth(username);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
INSERT INTO users_auth (username, hashed_password, email) VALUES ('admin', 'iAmAHighlySecure!Password!1', 'admin@corp.com');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Base infrastructure setup', 10000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup DB', 'completed');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup verified');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');
INSERT INTO project_assignments (project_id, user_id, allocated_percentage) VALUES (1, 1, 100.00);
UPDATE projects SET status = 'active' WHERE name = 'Migration Project';
UPDATE project_tasks SET status = 'in_progress' WHERE title = 'Setup DB';
UPDATE users_auth SET is_active = TRUE WHERE username = 'admin';
DELETE FROM task_comments WHERE content = 'dummy';
DELETE FROM project_assignments WHERE allocated_percentage = 0.00;
DELETE FROM project_members WHERE role = 'guest';
DELETE FROM project_tasks WHERE status = 'cancelled';
DELETE FROM projects WHERE budget < 0;