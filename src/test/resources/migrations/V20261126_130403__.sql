DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users_system;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS client_organizations;
DROP TABLE IF EXISTS api_access_keys;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE client_organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry_sector VARCHAR(100),
    contact_email VARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_system (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    email_address VARCHAR(255) NOT NULL,
    account_level INTEGER DEFAULT 1,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id_ref INTEGER REFERENCES users_system(user_id),
    bio_text TEXT,
    date_of_birth DATE,
    department_name VARCHAR(100)
);
CREATE TABLE project_members (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    lead_user_id INTEGER REFERENCES users_system(user_id),
    budget_allocated NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id_ref INTEGER REFERENCES project_members(project_id),
    task_description TEXT,
    assigned_to_user_id INTEGER REFERENCES users_system(user_id),
    priority_level INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id_ref INTEGER REFERENCES project_tasks(task_id),
    comment_content TEXT,
    author_user_id INTEGER REFERENCES users_system(user_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id_ref INTEGER REFERENCES project_members(project_id),
    milestone_name VARCHAR(255),
    completion_target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE system_logs (
    log_entry_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    event_message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_module VARCHAR(100)
);
CREATE TABLE api_access_keys (
    key_id INTEGER PRIMARY KEY,
    key_value VARCHAR(512) NOT NULL,
    owner_user_id INTEGER REFERENCES users_system(user_id),
    expiry_date TIMESTAMP,
    is_revoked BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON client_organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON users_system TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO service_app_user;
GRANT SELECT, INSERT ON system_logs TO service_app_user;
GRANT SELECT ON api_access_keys TO service_app_user;
INSERT INTO users_system (user_id, username, email_address, account_level) VALUES (1, 'admin_user', 'admin@internal.corp', 10);
INSERT INTO client_organizations (org_id, org_name, industry_sector, contact_email) VALUES (101, 'Global Tech Solutions', 'Software', 'contact@globaltech.example');
INSERT INTO project_members (project_id, project_name, lead_user_id, budget_allocated, start_date) VALUES (5001, 'Migration Alpha', 1, 50000.00, '2023-01-01');
INSERT INTO project_tasks (task_id, project_id_ref, task_description, assigned_to_user_id, priority_level) VALUES (9001, 5001, 'Database schema normalization', 1, 1);
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('INFO', 'System initialization complete', 'CoreEngine');
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('INFO', 'User permissions mapped for service_app_user', 'AuthService');
INSERT INTO user_profiles (profile_id, user_id_ref, bio_text, department_name) VALUES (1, 1, 'Chief System Architect', 'IT Operations');
INSERT INTO task_comments (comment_id, task_id_ref, comment_content, author_user_id) VALUES (1, 9001, 'Phase one documentation completed', 1);
ALTER TABLE users_system ADD COLUMN status_code INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN security_classification VARCHAR(50) DEFAULT 'PUBLIC';
ALTER TABLE client_organizations ADD COLUMN internal_code VARCHAR(20) DEFAULT 'NONE';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_rating INTEGER DEFAULT 0;
ALTER TABLE api_access_keys ADD COLUMN scope_permissions VARCHAR(255) DEFAULT 'READ_ONLY';
INSERT INTO users_system (user_id, username, email_address, account_level, status_code) VALUES (2, 'support_bot', 'bot@internal.corp', 2, 1);
INSERT INTO client_organizations (org_id, org_name, industry_sector, contact_email, internal_code) VALUES (102, 'Alpha Logistics', 'Transport', 'support@logistics.example', 'LG-001');
INSERT INTO project_members (project_id, project_name, lead_user_id, budget_allocated, start_date, security_classification) VALUES (5002, 'Cloud Sync', 1, 75000.00, '2023-06-01', 'RESTRICTED');
INSERT INTO project_tasks (task_id, project_id_ref, task_description, assigned_to_user_id, priority_level, estimated_hours) VALUES (9002, 5002, 'Implement OAuth flow', 2, 2, 40);
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('WARN', 'Low disk space detected on nodes', 'Monitoring');
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('DEBUG', 'Refactoring queries in module 4', 'DevTools');
INSERT INTO task_comments (comment_id, task_id_ref, comment_content, author_user_id) VALUES (2, 9002, 'OAuth implementation pending review', 2);
INSERT INTO user_profiles (profile_id, user_id_ref, bio_text, department_name, internal_rating) VALUES (2, 2, 'Automated Support Agent', 'Automation', 5);
INSERT INTO api_access_keys (key_id, key_value, owner_user_id, expiry_date, scope_permissions) VALUES (1, 'K-999-SECURE-ABC-123', 1, '2025-12-31', 'READ_WRITE');
INSERT INTO project_milestones (milestone_id, project_id_ref, milestone_name, completion_target_date, is_completed) VALUES (1, 5001, 'Baseline Setup', '2023-02-15', TRUE);
INSERT INTO project_milestones (milestone_id, project_id_ref, milestone_name, completion_target_date, is_completed) VALUES (2, 5001, 'Load Test', '2023-03-01', FALSE);
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('INFO', 'Finalizing schema deployment', 'DatabaseController');
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('INFO', 'Migration sequence completed', 'CoreEngine');
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('INFO', 'All system objects verified', 'VerifyService');
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('INFO', 'Permissions audit performed', 'SecurityAudit');
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('INFO', 'Database integrity check passed', 'DataEngine');
INSERT INTO system_logs (log_level, event_message, source_module) VALUES ('INFO', 'System state set to READY', 'ControlPanel');