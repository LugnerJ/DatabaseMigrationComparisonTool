DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(512),
    preferences_theme VARCHAR(20) DEFAULT 'dark',
    notification_level INTEGER DEFAULT 1,
    backup_email VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_auth(user_id),
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_code VARCHAR(10),
    archive_status BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name VARCHAR(50) DEFAULT 'member',
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    work_hours_allocated INTEGER DEFAULT 0,
    permissions_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_auth(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_urgent BOOLEAN DEFAULT FALSE,
    category VARCHAR(50),
    tags TEXT[],
    created_by INTEGER REFERENCES users_auth(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_email ON users_auth(email);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_user ON project_tasks(assigned_user_id);

GRANT SELECT ON users_auth TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON users_auth TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_admin;

ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS address_line_1 VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS country_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER DEFAULT 0;

INSERT INTO users_auth (username, email) VALUES ('admin_root', 'root@system.local');
INSERT INTO projects (name, description, owner_id) VALUES ('Initial Project', 'System Setup', 1);

UPDATE projects SET budget = 10000.00 WHERE name = 'Initial Project';
UPDATE users_auth SET is_verified = TRUE WHERE username = 'admin_root';

-- Adding more structure to simulate complexity
CREATE TABLE IF NOT EXISTS system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    severity VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS user_id INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS source_ip VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS error_code INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS payload TEXT;

GRANT SELECT ON system_logs TO app_user_read;
GRANT SELECT, INSERT ON system_logs TO app_user_admin;