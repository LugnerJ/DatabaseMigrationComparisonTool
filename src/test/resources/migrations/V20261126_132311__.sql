DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    account_status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    internal_notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assigned_date DATE,
    role_in_project VARCHAR(100)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    actor_id INTEGER,
    target_id INTEGER,
    event_message TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT, INSERT ON system_logs TO service_app;
INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Development and Infrastructure');
INSERT INTO departments (name, code, description) VALUES ('Marketing', 'MKT', 'Campaigns and Outreach');
INSERT INTO users_profiles (username, email, first_name, last_name, role) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin', 'SUPERUSER');
INSERT INTO projects (project_name, status, priority) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, title, severity_level) VALUES (1, 'Setup DB Cluster', 'CRITICAL');
INSERT INTO system_logs (event_type, event_message) VALUES ('INIT', 'Database schema migration initialized');
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE system_logs ADD COLUMN severity VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE users_profiles SET preferences_theme = 'dark' WHERE role = 'SUPERUSER';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Legacy Cleanup';
UPDATE project_tasks SET actual_hours = estimated_hours WHERE completed = TRUE;
UPDATE system_logs SET severity = 'INFO' WHERE event_type IS NOT NULL;
INSERT INTO system_logs (event_type, event_message, severity) VALUES ('MAINTENANCE', 'Schema expansion completed', 'INFO');
INSERT INTO system_logs (event_type, event_message, severity) VALUES ('SECURITY', 'User service_app permissions granted', 'WARN');
INSERT INTO departments (name, code, description, parent_dept_id) VALUES ('DevOps', 'DOPS', 'Operations', 1);
INSERT INTO users_profiles (username, email, first_name, last_name, role) VALUES ('svc_user', 'svc@corp.com', 'Service', 'Account', 'SERVICE');
UPDATE users_profiles SET account_status = 'active' WHERE username = 'svc_user';
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_budget_spent NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE;
INSERT INTO system_logs (event_type, event_message, severity) VALUES ('AUDIT', 'Final migration cleanup steps performed', 'INFO');
UPDATE projects SET is_archived = TRUE WHERE status = 'CANCELLED';
UPDATE project_tasks SET severity_level = 'LOW' WHERE severity_level IS NULL;
UPDATE users_profiles SET last_updated_by = 'migration_script' WHERE username = 'admin_user';
ALTER TABLE system_logs ADD COLUMN actor_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
INSERT INTO system_logs (event_type, event_message, severity) VALUES ('SYNC', 'Project data reconciliation started', 'INFO');
UPDATE projects SET total_budget_spent = 5000.50 WHERE project_id = 1;
UPDATE project_tasks SET is_flagged = FALSE WHERE completed = TRUE;
UPDATE users_profiles SET phone_number = '555-0199' WHERE username = 'admin_user';
UPDATE departments SET contact_email = 'eng@corp.com' WHERE code = 'ENG';
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN editor_id INTEGER;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
UPDATE system_logs SET actor_ip = '127.0.0.1' WHERE event_type = 'INIT';
UPDATE project_assignments SET hourly_rate = 150.00 WHERE role_in_project = 'Lead';
UPDATE projects SET category = 'Infrastructure' WHERE project_name = 'Cloud Migration';
UPDATE users_profiles SET mfa_enabled = TRUE WHERE role = 'SUPERUSER';
INSERT INTO system_logs (event_type, event_message, severity) VALUES ('FINALIZE', 'Migration completed successfully', 'INFO');