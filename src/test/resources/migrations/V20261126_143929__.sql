DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    metadata JSON
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP,
    tags VARCHAR(100)[],
    audit_log JSON
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users, projects, project_members, project_tasks TO service_app;
GRANT SELECT ON users, projects, project_members, project_tasks TO report_viewer;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Alpha Initiative', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Setup', 5, 20);

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;

INSERT INTO users (username, email, bio) VALUES ('dev_user', 'dev@corp.com', 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backend Refactor', 3);

CREATE TABLE audit_trail (
    event_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_trail ADD COLUMN payload JSON;
ALTER TABLE project_tasks ADD COLUMN status_history JSON;

INSERT INTO audit_trail (table_name, action_type, performed_by) VALUES ('projects', 'CREATE', 'admin');
INSERT INTO audit_trail (table_name, action_type, performed_by) VALUES ('project_tasks', 'UPDATE', 'dev_user');

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    severity VARCHAR(20),
    message TEXT,
    trace_id UUID,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE system_logs ADD COLUMN component_name VARCHAR(100);

INSERT INTO system_logs (severity, message) VALUES ('INFO', 'Migration sequence completed successfully.');

CREATE TABLE application_settings (
    key VARCHAR(100) PRIMARY KEY,
    value JSON NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO application_settings (key, value) VALUES ('theme', '{"mode": "dark", "accent": "blue"}');
INSERT INTO application_settings (key, value) VALUES ('retention_policy', '{"days": 30}');

ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;

COMMIT;