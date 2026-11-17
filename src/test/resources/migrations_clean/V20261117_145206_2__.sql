DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS team_memberships;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_account_app;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    security_clearance_level INT DEFAULT 1,
    department_code VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    budget_allocation DECIMAL(15, 2),
    project_status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    config_key VARCHAR(255),
    config_value VARCHAR(255),
    last_updated TIMESTAMP WITH TIME ZONE
);

CREATE TABLE team_memberships (
    membership_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users_profiles(user_id),
    project_id INT REFERENCES projects(project_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority_rank INT,
    estimated_hours INT,
    created_by_user_id INT REFERENCES users_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES system_tasks(task_id),
    author_id INT REFERENCES users_profiles(user_id),
    comment_body TEXT,
    is_internal_note BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users_profiles(user_id),
    task_id INT REFERENCES system_tasks(task_id),
    assigned_on DATE DEFAULT CURRENT_DATE
);

CREATE USER service_account_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON team_memberships TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON system_tasks TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO service_account_app;

GRANT SELECT ON users_profiles TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON team_memberships TO data_analyst_user;
GRANT SELECT ON system_tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT ON project_metadata TO data_analyst_user;

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS login_attempt_count INT DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS last_login_ip VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_contact VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deadline_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INT;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS completion_percentage INT DEFAULT 0;
ALTER TABLE system_tasks ADD COLUMN IF NOT EXISTS tags_list TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate_override DECIMAL(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead_role BOOLEAN DEFAULT FALSE;

INSERT INTO users_profiles (username, email_address, department_code) VALUES ('admin_root', 'admin@internal.system', 'IT');
INSERT INTO projects (project_name, start_date, budget_allocation, project_status) VALUES ('Migration_Alpha', '2023-01-01', 50000.00, 'active');
INSERT INTO system_tasks (project_id, task_description, priority_rank, estimated_hours, created_by_user_id) VALUES (1, 'Initial Database Schema Setup', 1, 40, 1);
INSERT INTO task_comments (task_id, author_id, comment_body, is_internal_note) VALUES (1, 1, 'Setup complete, proceed to testing.', TRUE);
INSERT INTO project_metadata (project_id, config_key, config_value, last_updated) VALUES (1, 'Environment', 'Production', CURRENT_TIMESTAMP);
INSERT INTO team_memberships (user_id, project_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (user_id, task_id, assigned_on) VALUES (1, 1, CURRENT_DATE);

UPDATE users_profiles SET is_active = TRUE WHERE username = 'admin_root';
UPDATE projects SET project_status = 'in_progress' WHERE project_name = 'Migration_Alpha';
UPDATE system_tasks SET completion_percentage = 100 WHERE task_description = 'Initial Database Schema Setup';
UPDATE project_metadata SET config_value = 'Production_Locked' WHERE config_key = 'Environment';
UPDATE task_comments SET reaction_code = 'thumbs_up' WHERE comment_id = 1;
UPDATE project_assignments SET is_lead_role = TRUE WHERE assignment_id = 1;

INSERT INTO users_profiles (username, email_address, department_code) VALUES ('analyst_01', 'analyst@internal.system', 'DA');
INSERT INTO team_memberships (user_id, project_id, role_title) VALUES (2, 1, 'Data Auditor');
INSERT INTO system_tasks (project_id, task_description, priority_rank, estimated_hours, created_by_user_id) VALUES (1, 'Audit Log Generation', 2, 20, 1);
INSERT INTO project_assignments (user_id, task_id, assigned_on) VALUES (2, 2, CURRENT_DATE);
INSERT INTO project_metadata (project_id, config_key, config_value, last_updated) VALUES (1, 'LogLevel', 'Verbose', CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, author_id, comment_body, is_internal_note) VALUES (2, 2, 'Starting audit of records', FALSE);

UPDATE users_profiles SET security_clearance_level = 2 WHERE username = 'analyst_01';
UPDATE system_tasks SET priority_rank = 3 WHERE task_description = 'Audit Log Generation';
UPDATE projects SET budget_allocation = 55000.00 WHERE project_name = 'Migration_Alpha';
UPDATE task_comments SET comment_body = 'Reviewing logs now...' WHERE comment_id = 2;
UPDATE project_metadata SET config_value = 'Debug' WHERE config_key = 'LogLevel';
UPDATE project_assignments SET hourly_rate_override = 150.00 WHERE assignment_id = 2;