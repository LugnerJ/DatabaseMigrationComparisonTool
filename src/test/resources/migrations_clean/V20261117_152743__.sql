DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_theme VARCHAR(50) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Main Project', 'The primary system migration project', 50000.00);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize database tables', 5);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Configure Roles', 'Set up user roles and permissions', 5);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Cleanup', 'Remove temporary data', 1);

-- Adding extensions of table structure
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percent INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

-- Finalizing indices
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);

-- Adding dummy logging/history logic
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Extended configuration
INSERT INTO audit_logs (action_type, table_name, record_id) VALUES ('CREATE', 'projects', 1);
INSERT INTO audit_logs (action_type, table_name, record_id) VALUES ('CREATE', 'users', 1);
INSERT INTO audit_logs (action_type, table_name, record_id) VALUES ('UPDATE', 'projects', 1);

-- Cleanup/Maintenance simulation entries
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Migration Validation', 'Verify all data integrity constraints');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'User Verification', 'Check app_user_read permissions');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Role Verification', 'Check app_user_write permissions');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Index Check', 'Validate efficiency of indices');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Logging Check', 'Ensure audit_logs capture activity');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Final Cleanup', 'Delete temporary staging files');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Deployment', 'Release to production');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Post-Deployment', 'Initial smoke tests');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Monitoring', 'Setup active monitoring');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Backups', 'Initiate backup procedures');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Docs', 'Update schema documentation');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Slack Notification', 'Notify stakeholders');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Email Notification', 'Send confirmation emails');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Reporting', 'Set up automated reports');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Security Review', 'Conduct final security audit');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Load Testing', 'Run performance stress test');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Scaling', 'Configure auto-scaling');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Failover Test', 'Simulate DB failure');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Backup Recovery', 'Test restore from backup');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Cache Setup', 'Initialize redis layer');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'CDN Sync', 'Upload static assets');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'SSL Cert', 'Renew TLS certificates');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Log Rotation', 'Configure logrotate');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'DB Vacuuming', 'Schedule analyze tasks');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Cleanup Temp', 'Remove dangling records');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Final Review', 'Management sign-off');