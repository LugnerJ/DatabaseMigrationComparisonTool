DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read_write;
DROP USER IF EXISTS app_user_read_only;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    user_metadata TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    description TEXT,
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    project_code CHAR(10)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE USER app_user_read_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_read_write;

GRANT SELECT ON users TO app_user_read_only;
GRANT SELECT ON projects TO app_user_read_only;
GRANT SELECT ON project_members TO app_user_read_only;
GRANT SELECT ON tasks TO app_user_read_only;
GRANT SELECT ON task_comments TO app_user_read_only;
GRANT SELECT ON project_assignments TO app_user_read_only;

ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN salary_level INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN backup_email VARCHAR(255);

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(255);
ALTER TABLE projects ADD COLUMN location_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT;

ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN verification_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN category_label VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (project_name, priority) VALUES ('Migration Project', 1);
INSERT INTO tasks (title, project_id) VALUES ('Initial Database Schema Setup', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration completed successfully.');
INSERT INTO project_assignments (user_id, task_id, notes) VALUES (1, 1, 'Lead Assignment');

ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_updated_at TIMESTAMP;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);