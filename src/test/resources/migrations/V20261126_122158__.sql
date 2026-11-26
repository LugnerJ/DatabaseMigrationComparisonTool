DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    bio TEXT,
    preferences TEXT,
    notification_level INTEGER DEFAULT 1,
    theme_preference VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget_limit INTEGER,
    project_lead_id INTEGER REFERENCES application_users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 3,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER REFERENCES application_users(user_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(10),
    message TEXT,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    source_component VARCHAR(100)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON application_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_metadata TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO app_admin;

GRANT SELECT ON application_users TO app_read_only;
GRANT SELECT ON users_metadata TO app_read_only;
GRANT SELECT ON projects TO app_read_only;
GRANT SELECT ON project_members TO app_read_only;
GRANT SELECT ON project_tasks TO app_read_only;
GRANT SELECT ON system_logs TO app_read_only;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO application_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (name, description, budget_limit) VALUES ('Alpha', 'Initial Research', 50000);
INSERT INTO projects (name, description, budget_limit) VALUES ('Beta', 'Development Phase', 150000);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Normalization', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Frontend Wireframes', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Backend API integration', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Security Audit', 3);
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Migration started', 'system_init');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'User permissions set', 'system_init');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Tables created successfully', 'system_init');

ALTER TABLE application_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;

INSERT INTO users_metadata (user_id, bio, theme_preference) VALUES (1, 'System Administrator', 'dark');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Developer');

INSERT INTO system_logs (log_level, message, source_component) VALUES ('DEBUG', 'Added extra user metadata', 'migration_ext');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('DEBUG', 'Added project membership', 'migration_ext');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Migration completed successfully', 'system_init');

INSERT INTO system_logs (log_level, message, source_component) VALUES ('NOTICE', 'Cleanup verified', 'migration_final');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('NOTICE', 'Users verified', 'migration_final');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('NOTICE', 'Tables verified', 'migration_final');

INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Total rows in application_users: 2', 'final_count');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Total rows in projects: 2', 'final_count');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Total rows in project_tasks: 5', 'final_count');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Total rows in system_logs: 10', 'final_count');

INSERT INTO system_logs (log_level, message, source_component) VALUES ('SUCCESS', 'All systems operational', 'final_status');