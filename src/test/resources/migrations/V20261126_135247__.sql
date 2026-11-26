DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INT DEFAULT 0,
    security_level INT DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    date_of_birth DATE,
    avatar_url VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL REFERENCES application_users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INT,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    version_number INT DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES application_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    progress_percentage INT DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(task_id),
    user_id INT NOT NULL REFERENCES application_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(1000)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES application_users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON application_users TO service_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_manager;

GRANT SELECT ON application_users TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO application_users (username, email) VALUES ('admin_root', 'admin@internal.corp');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

INSERT INTO projects (owner_id, project_name, description, status, budget) VALUES (1, 'Legacy Migration', 'Migrating core modules to Postgres', 'IN_PROGRESS', 50000.00);

INSERT INTO project_tasks (project_id, task_name, assigned_user_id) VALUES (1, 'Setup Database Schema', 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial schema definition completed.');

INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE application_users ADD COLUMN mfa_secret VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN category_id INT;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);

INSERT INTO application_users (username, email) VALUES ('dev_user', 'dev@internal.corp');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'User');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Backend Developer');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Reviewing the migration scripts now.');

UPDATE application_users SET security_level = 5 WHERE username = 'admin_root';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Legacy Migration';
UPDATE project_tasks SET progress_percentage = 100, is_completed = TRUE WHERE task_name = 'Setup Database Schema';

ALTER TABLE user_profiles ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE user_profiles ALTER COLUMN last_name TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(500);

INSERT INTO project_tasks (project_id, task_name, assigned_user_id) VALUES (1, 'Cleanup legacy constraints', 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Found some redundant keys, will clean them up.');

ALTER TABLE application_users ADD COLUMN failed_auth_cooldown TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN preferences_json TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_user';
UPDATE project_tasks SET actual_hours = 4 WHERE task_name = 'Setup Database Schema';

INSERT INTO projects (owner_id, project_name, status) VALUES (2, 'Security Hardening', 'PLANNED');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Security Lead');