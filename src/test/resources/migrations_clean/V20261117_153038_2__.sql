DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configs;
DROP TABLE IF EXISTS notification_templates;
DROP TABLE IF EXISTS authentication_tokens;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS audit_trails;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_reader;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'open'
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    target_table VARCHAR(100),
    target_id INTEGER,
    performed_by VARCHAR(100),
    log_data TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_configs (
    key VARCHAR(255) PRIMARY KEY,
    value TEXT,
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE notification_templates (
    id SERIAL PRIMARY KEY,
    template_name VARCHAR(100),
    subject_line VARCHAR(255),
    body_template TEXT,
    language_code VARCHAR(10),
    is_default BOOLEAN DEFAULT FALSE
);
CREATE TABLE authentication_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    token_hash VARCHAR(512),
    expires_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE category_metadata (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    parent_id INTEGER,
    depth INTEGER DEFAULT 0,
    sort_order INTEGER DEFAULT 0
);
CREATE TABLE audit_trails (
    trail_id SERIAL PRIMARY KEY,
    action_performed VARCHAR(255),
    affected_rows INTEGER,
    session_id VARCHAR(100),
    client_ip VARCHAR(45),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_path TEXT,
    file_type VARCHAR(50),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_by INTEGER REFERENCES users(id),
    priority_level INTEGER,
    note TEXT
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT SELECT ON system_configs TO app_user;
GRANT SELECT ON notification_templates TO app_user;
GRANT SELECT, INSERT, UPDATE ON authentication_tokens TO app_user;
GRANT SELECT, INSERT, UPDATE ON category_metadata TO app_user;
GRANT SELECT, INSERT ON audit_trails TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_attachments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT ON departments TO report_reader;
GRANT SELECT ON users TO report_reader;
GRANT SELECT ON projects TO report_reader;
GRANT SELECT ON tasks TO report_reader;
GRANT SELECT ON task_comments TO report_reader;
GRANT SELECT ON audit_logs TO report_reader;
GRANT SELECT ON audit_trails TO report_reader;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_configs ADD COLUMN version_major INTEGER;
ALTER TABLE system_configs ADD COLUMN version_minor INTEGER;
ALTER TABLE notification_templates ADD COLUMN trigger_event VARCHAR(100);
ALTER TABLE authentication_tokens ADD COLUMN revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE category_metadata ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_trails ADD COLUMN module_name VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP;