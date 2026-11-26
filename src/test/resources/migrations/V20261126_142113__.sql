DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT developer_role TO app_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    category VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(250) NOT NULL,
    task_details TEXT,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE,
    status_code VARCHAR(20),
    severity_level VARCHAR(20),
    milestone_id INTEGER
);

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN department_name VARCHAR(100);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository VARCHAR(500);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(255);

INSERT INTO users_profiles (username, email, bio, account_status, internal_code) VALUES ('admin_user', 'admin@corp.internal', 'Superuser account', 'ACTIVE', 'ADM-001');
INSERT INTO projects (owner_id, name, description, budget, category) VALUES (1, 'Alpha Project', 'Core infrastructure migration', 50000.00, 'SYSTEM');

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_role;

INSERT INTO project_tasks (project_id, title, task_details, status_code) VALUES (1, 'Initialize Database', 'Run initial schema setup', 'TODO');
INSERT INTO project_tasks (project_id, title, task_details, status_code) VALUES (1, 'Setup Permissions', 'Define roles and grants', 'TODO');
INSERT INTO project_tasks (project_id, title, task_details, status_code) VALUES (1, 'Configure Networking', 'Configure VPN access', 'TODO');
INSERT INTO project_tasks (project_id, title, task_details, status_code) VALUES (1, 'Audit Logs', 'Enable PG audit logging', 'TODO');
INSERT INTO project_tasks (project_id, title, task_details, status_code) VALUES (1, 'Backup Strategy', 'Set up point in time recovery', 'TODO');
INSERT INTO project_tasks (project_id, title, task_details, status_code) VALUES (1, 'Cleanup', 'Purge temp tables', 'TODO');
INSERT INTO project_tasks (project_id, title, task_details, status_code) VALUES (1, 'Finalize', 'Release candidate v1', 'TODO');

UPDATE users_profiles SET account_status = 'VERIFIED' WHERE username = 'admin_user';
UPDATE projects SET compliance_flag = TRUE WHERE name = 'Alpha Project';

CREATE TABLE temp_log (id SERIAL, log_message TEXT);
DROP TABLE temp_log;

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_trail ADD COLUMN target_table VARCHAR(100);
ALTER TABLE audit_trail ADD COLUMN record_id INTEGER;
ALTER TABLE audit_trail ADD COLUMN application_version VARCHAR(20);
ALTER TABLE audit_trail ADD COLUMN metadata_info TEXT;

INSERT INTO audit_trail (action_type, changed_by, target_table, record_id) VALUES ('CREATE', 'admin_user', 'projects', 1);

CREATE TABLE system_metrics (
    metric_id SERIAL PRIMARY KEY,
    metric_name VARCHAR(100),
    metric_value FLOAT,
    captured_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE system_metrics ADD COLUMN server_node VARCHAR(50);
ALTER TABLE system_metrics ADD COLUMN environment VARCHAR(20);
ALTER TABLE system_metrics ADD COLUMN is_healthy BOOLEAN DEFAULT TRUE;

INSERT INTO system_metrics (metric_name, metric_value, server_node) VALUES ('CPU_USAGE', 12.5, 'NODE-01');
INSERT INTO system_metrics (metric_name, metric_value, server_node) VALUES ('MEM_USAGE', 45.2, 'NODE-01');

ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

UPDATE projects SET budget_currency = 'USD' WHERE project_id = 1;

CREATE TABLE notification_queue (
    queue_id SERIAL PRIMARY KEY,
    recipient_id INTEGER,
    message_body TEXT,
    is_sent BOOLEAN DEFAULT FALSE,
    attempts INTEGER DEFAULT 0
);

ALTER TABLE notification_queue ADD COLUMN retry_count INTEGER;
ALTER TABLE notification_queue ADD COLUMN priority_level INTEGER;
ALTER TABLE notification_queue ADD COLUMN notification_type VARCHAR(50);

INSERT INTO notification_queue (recipient_id, message_body, notification_type) VALUES (1, 'Welcome to the system', 'EMAIL');

ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN profile_picture_url VARCHAR(500);

UPDATE users_profiles SET preferred_language = 'en-US' WHERE user_id = 1;

CREATE TABLE session_history (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    login_time TIMESTAMP WITH TIME ZONE,
    ip_address VARCHAR(45)
);

ALTER TABLE session_history ADD COLUMN logout_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE session_history ADD COLUMN device_info VARCHAR(255);
ALTER TABLE session_history ADD COLUMN user_agent VARCHAR(500);

INSERT INTO session_history (user_id, login_time, ip_address) VALUES (1, CURRENT_TIMESTAMP, '127.0.0.1');

CREATE TABLE feature_toggles (
    toggle_id SERIAL PRIMARY KEY,
    toggle_name VARCHAR(100),
    is_enabled BOOLEAN
);

INSERT INTO feature_toggles (toggle_name, is_enabled) VALUES ('new_dashboard', TRUE);
INSERT INTO feature_toggles (toggle_name, is_enabled) VALUES ('beta_api', FALSE);

ALTER TABLE projects ADD COLUMN start_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN end_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;

UPDATE projects SET is_locked = FALSE WHERE project_id = 1;

CREATE TABLE tags (
    tag_id SERIAL PRIMARY KEY,
    tag_name VARCHAR(50)
);

CREATE TABLE project_tags (
    mapping_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    tag_id INTEGER
);

INSERT INTO tags (tag_name) VALUES ('URGENT');
INSERT INTO tags (tag_name) VALUES ('INTERNAL');

INSERT INTO project_tags (project_id, tag_id) VALUES (1, 1);
INSERT INTO project_tags (project_id, tag_id) VALUES (1, 2);

ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);

UPDATE project_tasks SET estimated_cost = 100.00 WHERE task_id = 1;

CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    comments TEXT,
    rating INTEGER
);

INSERT INTO feedback (user_id, comments, rating) VALUES (1, 'System is stable', 5);

ALTER TABLE feedback ADD COLUMN processed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE feedback ADD COLUMN resolution_notes TEXT;

COMMIT;