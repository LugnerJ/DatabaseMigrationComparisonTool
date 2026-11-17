DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users_auth(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    description TEXT,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name VARCHAR(50) NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    task_notes TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN category_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);

ALTER TABLE users_auth ADD COLUMN full_name VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_auth ADD COLUMN security_question TEXT;

INSERT INTO users_auth (username, password_hash, email, full_name) VALUES ('admin_user', 'iAmAHighlySecure!Password!1', 'admin@example.com', 'System Admin');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Database Migration Project', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Schema Definition', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Data Import', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Permission Setup', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Validation', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Security Audit', FALSE);

ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN label_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN source_module VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);

CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_user_email ON users_auth(email);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_task_completed ON project_tasks(is_completed);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_user_username ON users_auth(username);
CREATE INDEX idx_project_priority ON projects(priority_level);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_project_version ON projects(version_tag);
CREATE INDEX idx_user_job ON users_auth(job_title);
CREATE INDEX idx_task_blocker ON project_tasks(blocker_status);
CREATE INDEX idx_project_risk ON projects(risk_level);
CREATE INDEX idx_user_last_login ON users_auth(last_login);
CREATE INDEX idx_project_department ON projects(department_id);
CREATE INDEX idx_task_sync ON project_tasks(sync_status);
CREATE INDEX idx_user_active ON users_auth(is_active);
CREATE INDEX idx_project_archived ON projects(is_archived);
CREATE INDEX idx_task_effort ON project_tasks(effort_estimate)