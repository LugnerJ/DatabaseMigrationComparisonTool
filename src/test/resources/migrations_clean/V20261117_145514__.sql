DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS metadata;
DROP TABLE IF EXISTS configurations;
DROP TABLE IF EXISTS session_tokens;
DROP TABLE IF EXISTS preferences;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    head_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    user_id INTEGER,
    details TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE metadata (
    id SERIAL PRIMARY KEY,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    key VARCHAR(100),
    value VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configurations (
    id SERIAL PRIMARY KEY,
    key VARCHAR(100) UNIQUE,
    value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE session_tokens (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    token_hash VARCHAR(255),
    expires_at TIMESTAMP
);

CREATE TABLE preferences (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    theme VARCHAR(50),
    notifications_enabled BOOLEAN DEFAULT TRUE,
    language_code VARCHAR(10)
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON users TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE metadata ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE configurations ADD COLUMN description TEXT;
ALTER TABLE session_tokens ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE preferences ADD COLUMN timezone VARCHAR(100);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_audit_created ON audit_logs(created_at);
CREATE INDEX idx_tokens_user ON session_tokens(user_id);
CREATE INDEX idx_metadata_entity ON metadata(entity_type, entity_id);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO configurations (key, value) VALUES ('version', '1.0.0');
INSERT INTO configurations (key, value) VALUES ('env', 'prod');

ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20);
ALTER TABLE metadata ADD COLUMN created_by VARCHAR(100);
ALTER TABLE preferences ADD COLUMN font_size INTEGER;
ALTER TABLE project_assignments ADD COLUMN comment TEXT;
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;