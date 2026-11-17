DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_worker;
DROP USER IF EXISTS report_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(1024),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    failed_login_attempts INTEGER DEFAULT 0,
    is_mfa_enabled BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(512)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_by INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department VARCHAR(100),
    priority INTEGER,
    is_archived BOOLEAN DEFAULT FALSE,
    tags VARCHAR(255)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    priority VARCHAR(20),
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    status VARCHAR(50),
    category VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    action VARCHAR(255),
    table_name VARCHAR(100),
    row_id INTEGER,
    ip_address VARCHAR(45),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT,
    severity VARCHAR(20),
    request_id VARCHAR(100)
);

CREATE USER service_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_worker;
GRANT SELECT, INSERT, UPDATE ON projects TO service_worker;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_worker;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_worker;
GRANT SELECT, INSERT ON audit_logs TO service_worker;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN log_id SET DEFAULT nextval('audit_logs_log_id_seq');
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN is_archived SET DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ALTER COLUMN timestamp SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN failed_login_attempts SET DEFAULT 0;
ALTER TABLE users ALTER COLUMN is_mfa_enabled SET DEFAULT FALSE;

COMMENT ON TABLE users IS 'Storage for system users';
COMMENT ON TABLE projects IS 'Project tracking entity';
COMMENT ON TABLE tasks IS 'Individual task breakdown';
COMMENT ON TABLE audit_logs IS 'System activity records';

INSERT INTO users (username, email, password_hash) VALUES ('admin', 'admin@sys.local', 'iAmAHighlySecure!Password!1');
INSERT INTO projects (name, description, status) VALUES ('Initial Project', 'System migration phase 1', 'active');
INSERT INTO tasks (title, status, project_id) VALUES ('Set up tables', 'in-progress', 1);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_project_members_project ON project_members(project_id);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);