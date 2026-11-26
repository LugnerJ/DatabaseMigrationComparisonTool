DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    phone_number VARCHAR(20),
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(100) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20) DEFAULT 'medium',
    dependency_task_id INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_code INTEGER,
    event_description TEXT,
    severity VARCHAR(20),
    source_component VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_triggered INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_affected VARCHAR(100),
    record_id INTEGER,
    action_performed VARCHAR(50),
    performed_by INTEGER REFERENCES user_profiles(user_id),
    timestamp_recorded TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data_snapshot TEXT,
    new_data_snapshot TEXT,
    remote_ip_address VARCHAR(45)
);

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@system.local', 'Primary system administrator account.');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Initial Setup', 'Migration project for system infrastructure', 50000.00);
INSERT INTO project_tasks (project_id, title, details, priority_level) VALUES (1, 'Schema Creation', 'Define base tables', 'high');
INSERT INTO system_logs (event_code, event_description, severity, source_component) VALUES (1001, 'Migration script executed successfully', 'INFO', 'DB_MIGRATOR');

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE system_logs ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);

-- Adding dummy data records to ensure table capacity and performance checks
INSERT INTO user_profiles (username, email, bio) SELECT 'user_' || i, 'user' || i || '@example.com', 'Bio for user ' || i FROM generate_series(1, 20) AS i;
INSERT INTO projects (owner_id, title, description) SELECT (random() * 20 + 1)::INTEGER, 'Project ' || i, 'Desc ' || i FROM generate_series(1, 10) AS i;
INSERT INTO project_tasks (project_id, title, priority_level) SELECT (random() * 10 + 1)::INTEGER, 'Task ' || i, 'low' FROM generate_series(1, 50) AS i;
INSERT INTO audit_trails (table_affected, action_performed) SELECT 'projects', 'CREATE' FROM generate_series(1, 10);

-- Finalizing structural index requirements
CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_logs_severity ON system_logs(severity);
CREATE INDEX idx_audit_table ON audit_trails(table_affected);

-- Final permission adjustment
GRANT SELECT ON user_profiles TO app_user;
REVOKE ALL ON audit_trails FROM app_user;