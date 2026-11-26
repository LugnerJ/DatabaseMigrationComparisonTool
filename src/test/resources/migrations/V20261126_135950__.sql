DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code VARCHAR(10),
    preferences_data TEXT,
    last_login TIMESTAMP,
    internal_notes TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget_limit INTEGER,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    priority_level INTEGER,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    permission_mask INTEGER,
    last_audit TIMESTAMP,
    comments TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    tags TEXT,
    reviewer_id INTEGER REFERENCES users(user_id),
    audit_log TEXT,
    priority_score FLOAT,
    dependency_task_id INTEGER
);
INSERT INTO users (user_id, username, email, department_code) VALUES (1, 'admin', 'admin@sys.local', 'HR');
INSERT INTO users (user_id, username, email, department_code) VALUES (2, 'manager', 'mgr@sys.local', 'OPS');
INSERT INTO projects (project_id, owner_id, name, budget_limit, status_code) VALUES (101, 1, 'Alpha Pipeline', 50000, 'ACTIVE');
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5001, 101, 'Initialize Database', 9.5);
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5002, 101, 'Setup Network', 8.2);
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5003, 101, 'Configure Auth', 7.9);
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5004, 101, 'Design UI', 6.5);
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5005, 101, 'Write Docs', 5.0);
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5006, 101, 'Test Integration', 9.9);
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5007, 101, 'Final Review', 4.0);
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5008, 101, 'Deploy App', 8.8);
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5009, 101, 'Post Mortem', 3.5);
INSERT INTO project_tasks (task_id, project_id, title, priority_score) VALUES (5010, 101, 'User Training', 6.0);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN suffix VARCHAR(10);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE users ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN storage_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE projects ADD COLUMN backup_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_file_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN environment_info VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN platform_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_error_message TEXT;
ALTER TABLE project_tasks ADD COLUMN performance_metric FLOAT;
ALTER TABLE project_tasks ADD COLUMN concurrency_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN batch_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
CREATE TABLE system_logs (log_id INTEGER, event_type VARCHAR(50), detail TEXT, created_at TIMESTAMP);
CREATE TABLE audit_trail (audit_id INTEGER, table_name VARCHAR(50), user_id INTEGER, action VARCHAR(20), timestamp TIMESTAMP);
CREATE TABLE configuration (config_key VARCHAR(100), config_value VARCHAR(100), description TEXT);
CREATE TABLE app_settings (key_name VARCHAR(100), val_text VARCHAR(1000), is_encrypted BOOLEAN);
CREATE TABLE feature_flags (flag_id INTEGER, flag_name VARCHAR(100), is_enabled BOOLEAN);
CREATE TABLE api_keys (key_id INTEGER, owner_id INTEGER, token_hash VARCHAR(255), expires_at TIMESTAMP);
CREATE TABLE department_stats (dept_code VARCHAR(10), total_employees INTEGER, total_projects INTEGER);
CREATE TABLE node_registry (node_id INTEGER, host_name VARCHAR(100), ip_address VARCHAR(45), is_online BOOLEAN);
CREATE TABLE data_warehouse_sync (sync_id INTEGER, last_run TIMESTAMP, status VARCHAR(20));
CREATE TABLE error_reports (error_id INTEGER, severity INTEGER, message TEXT, stack_trace TEXT);
ALTER TABLE system_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_trail ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE configuration ADD COLUMN env_scope VARCHAR(20);
ALTER TABLE app_settings ADD COLUMN created_by_user INTEGER;
ALTER TABLE feature_flags ADD COLUMN rollout_percentage INTEGER;
ALTER TABLE api_keys ADD COLUMN scope_permission VARCHAR(50);
ALTER TABLE department_stats ADD COLUMN quarterly_budget FLOAT;
ALTER TABLE node_registry ADD COLUMN last_heartbeat TIMESTAMP;
ALTER TABLE data_warehouse_sync ADD COLUMN rows_affected INTEGER;
ALTER TABLE error_reports ADD COLUMN handled_by_id INTEGER;