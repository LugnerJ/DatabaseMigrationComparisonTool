DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS data_analyst_role;
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    full_name VARCHAR(250),
    bio TEXT,
    location VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    task_description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_by INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    key_name VARCHAR(50),
    key_value TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_projects TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO application_admin;
GRANT SELECT ON system_users TO data_analyst_role;
GRANT SELECT ON system_projects TO data_analyst_role;
GRANT SELECT ON user_profiles TO data_analyst_role;
GRANT SELECT ON project_tasks TO data_analyst_role;
GRANT SELECT ON task_comments TO data_analyst_role;
GRANT SELECT ON project_assignments TO data_analyst_role;
GRANT SELECT ON project_metadata TO data_analyst_role;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_projects (project_name, start_date) VALUES ('Core Migration', '2024-01-01');
INSERT INTO user_profiles (user_id, full_name) VALUES (1, 'System Administrator');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Initial Schema Setup', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Migration script executed successfully', 1);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'environment', 'production');
INSERT INTO system_users (username, email) VALUES ('analyst_01', 'analyst@example.com');
INSERT INTO system_projects (project_name, start_date) VALUES ('Data Warehouse', '2024-02-01');
INSERT INTO user_profiles (user_id, full_name) VALUES (2, 'Lead Analyst');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (2, 'Data Cleaning', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Cleaning step initiated', 2);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Lead');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (2, 'version', '1.0.0');
INSERT INTO system_users (username, email) VALUES ('dev_01', 'dev@example.com');
INSERT INTO system_projects (project_name, start_date) VALUES ('Frontend Revamp', '2024-03-01');
INSERT INTO user_profiles (user_id, full_name) VALUES (3, 'Frontend Dev');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (3, 'UI Components', 3);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Component library updated', 3);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'Contributor');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (3, 'framework', 'react');
INSERT INTO system_users (username, email) VALUES ('qa_01', 'qa@example.com');
INSERT INTO system_projects (project_name, start_date) VALUES ('Load Testing', '2024-04-01');
INSERT INTO user_profiles (user_id, full_name) VALUES (4, 'QA Lead');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (4, 'Stress Test', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Stress test running', 4);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 4, 'Tester');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (4, 'status', 'pending');
INSERT INTO system_users (username, email) VALUES ('sec_01', 'sec@example.com');
INSERT INTO system_projects (project_name, start_date) VALUES ('Audit Logs', '2024-05-01');
INSERT INTO user_profiles (user_id, full_name) VALUES (5, 'Security Officer');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (5, 'Logging Setup', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (5, 'Auditing enabled', 5);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 5, 'Auditor');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (5, 'compliance', 'iso27001');
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS status_tag VARCHAR(50) DEFAULT 'ACTIVE';
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;