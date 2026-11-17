DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    meta_info TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(200),
    department_code VARCHAR(10),
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority SMALLINT DEFAULT 0,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER,
    joined_at DATE
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user_admin;

ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE users_profiles ADD COLUMN preference_theme VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN contact_number VARCHAR(20);

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER;
ALTER TABLE projects ADD COLUMN technical_stack TEXT;

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO users_profiles (username, email, meta_info) VALUES ('admin_root', 'admin@corp.internal', 'Root system administrator');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2023-01-01', 50000.00);
INSERT INTO tasks (task_title, project_id, status) VALUES ('Initial Database Schema Setup', 1, 'IN_PROGRESS');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the implementation of the core schema');

INSERT INTO users_profiles (username, email, meta_info) VALUES ('dev_lead', 'dev@corp.internal', 'Lead developer for migration');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Beta', '2023-06-01', 75000.00);
INSERT INTO tasks (task_title, project_id, status) VALUES ('API Integration', 2, 'OPEN');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Waiting for requirement signoff');

INSERT INTO users_profiles (username, email, meta_info) VALUES ('pm_user', 'pm@corp.internal', 'Project manager');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Transition', '2024-01-01', 200000.00);
INSERT INTO tasks (task_title, project_id, status) VALUES ('Server provisioning', 3, 'COMPLETED');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Infrastructure ready');

INSERT INTO project_assignments (project_id, user_id, role_description, hours_allocated, joined_at) VALUES (1, 1, 'Owner', 100, '2023-01-01');
INSERT INTO project_assignments (project_id, user_id, role_description, hours_allocated, joined_at) VALUES (2, 2, 'Lead', 150, '2023-06-01');
INSERT INTO project_assignments (project_id, user_id, role_description, hours_allocated, joined_at) VALUES (3, 3, 'Supervisor', 200, '2024-01-01');

ALTER TABLE users_profiles ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN user_agent TEXT;
ALTER TABLE users_profiles ADD COLUMN session_id VARCHAR(128);
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN storage_bucket_path TEXT;
ALTER TABLE projects ADD COLUMN notification_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;

ALTER TABLE tasks ADD COLUMN attachments_path TEXT;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);