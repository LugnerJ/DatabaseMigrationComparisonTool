DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    theme_preference VARCHAR(20) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    profile_bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 1,
    department_code VARCHAR(10),
    project_category VARCHAR(50),
    archive_status BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    permission_level INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_rank INTEGER DEFAULT 0,
    tags VARCHAR(100)[],
    version_number INTEGER DEFAULT 1
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    source_module VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT ON system_logs TO service_app_user;

INSERT INTO users_profiles (username, email, is_admin) VALUES ('admin_root', 'root@system.local', TRUE);
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Initial Migration Project', 'Setup phase for database schema', 50000.00);
INSERT INTO system_logs (log_level, message, source_module) VALUES ('INFO', 'Database schema migration initialized', 'migration_tool');

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_reference VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS execution_time_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS affected_rows INTEGER;

-- Ensure schema consistency for future operations
INSERT INTO project_tasks (project_id, task_name, task_description, severity_rank) VALUES (1, 'Task A', 'Define structural constraints', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, severity_rank) VALUES (1, 'Task B', 'Implement access controls', 4);
INSERT INTO project_tasks (project_id, task_name, task_description, severity_rank) VALUES (1, 'Task C', 'Validate log integrity', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, severity_rank) VALUES (1, 'Task D', 'Migrate user records', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, severity_rank) VALUES (1, 'Task E', 'Clear stale log buffers', 1);

INSERT INTO system_logs (log_level, message, source_module, execution_time_ms, affected_rows) VALUES ('DEBUG', 'Added auxiliary columns to users_profiles', 'migration', 45, 0);
INSERT INTO system_logs (log_level, message, source_module, execution_time_ms, affected_rows) VALUES ('DEBUG', 'Added auxiliary columns to projects', 'migration', 32, 0);
INSERT INTO system_logs (log_level, message, source_module, execution_time_ms, affected_rows) VALUES ('DEBUG', 'Added auxiliary columns to project_tasks', 'migration', 28, 0);
INSERT INTO system_logs (log_level, message, source_module, execution_time_ms, affected_rows) VALUES ('DEBUG', 'Added auxiliary columns to system_logs', 'migration', 15, 0);

-- Finalizing database state
UPDATE users_profiles SET account_status = 'verified' WHERE username = 'admin_root';
UPDATE projects SET classification_level = 'INTERNAL' WHERE title = 'Initial Migration Project';
UPDATE system_logs SET log_level = 'NOTICE' WHERE message LIKE 'Database%';

INSERT INTO system_logs (log_level, message, source_module) VALUES ('INFO', 'Migration sequence completed successfully', 'migration_tool');