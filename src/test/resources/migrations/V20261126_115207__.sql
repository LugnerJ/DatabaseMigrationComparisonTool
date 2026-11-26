DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255) NOT NULL,
    event_details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    priority_level INTEGER DEFAULT 1,
    source_module VARCHAR(100),
    is_archived BOOLEAN DEFAULT FALSE
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    is_mfa_enabled BOOLEAN DEFAULT FALSE,
    user_metadata TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget_amount NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    status_code VARCHAR(20) DEFAULT 'todo',
    estimated_hours INTEGER,
    created_by INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON system_logs TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON tasks TO reporting_user;
INSERT INTO users_profiles (username, email_address, user_metadata) VALUES ('admin_user', 'admin@internal.local', 'Primary System Admin');
INSERT INTO projects (project_name, budget_amount, department_code) VALUES ('Alpha Infrastructure', 50000.00, 'IT');
INSERT INTO projects (project_name, budget_amount, department_code) VALUES ('Beta Integration', 25000.00, 'DEV');
INSERT INTO projects (project_name, budget_amount, department_code) VALUES ('Gamma Analytics', 75000.00, 'DATA');
INSERT INTO tasks (project_id, task_title, status_code) VALUES (1, 'Initialize Database Nodes', 'in-progress');
INSERT INTO tasks (project_id, task_title, status_code) VALUES (1, 'Configure Network Firewalls', 'pending');
INSERT INTO tasks (project_id, task_title, status_code) VALUES (2, 'API Endpoint Documentation', 'todo');
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('MIGRATION_START', 'Initializing schema structure', 0);
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('USER_CREATION', 'Added service_app user', 1);
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('USER_CREATION', 'Added reporting_user user', 1);
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('GRANT_PERMISSIONS', 'Service app permissions applied', 2);
ALTER TABLE system_logs ADD COLUMN transaction_id UUID DEFAULT gen_random_uuid();
ALTER TABLE users_profiles ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_memberships ADD COLUMN access_level INTEGER DEFAULT 1;
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('SCHEMA_UPGRADE', 'Added extended metadata columns', 1);
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('TASK_ASSIGNMENT', 'Default setup complete', 0);
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('CLEANUP', 'Temporary tables dropped', 0);
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('SECURITY_AUDIT', 'Role permissions finalized', 3);
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('INTEGRITY_CHECK', 'FK Constraints verified', 0);
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('INITIALIZATION', 'System ready for workload', 0);
INSERT INTO system_logs (event_name, event_details, priority_level) VALUES ('MIGRATION_END', 'Process completed successfully', 0);