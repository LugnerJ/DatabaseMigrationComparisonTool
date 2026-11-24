DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporting_user;
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    bio TEXT,
    timezone VARCHAR(50),
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES app_users(user_id),
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES app_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_metadata TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_admin;
GRANT SELECT ON app_users TO reporting_user;
GRANT SELECT ON users_metadata TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@internal.local');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Schema Setup', 1);
INSERT INTO users_metadata (user_id, bio, timezone) VALUES (1, 'System Administrator', 'UTC');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Started migration process');
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE app_users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES app_users(user_id);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE users_metadata ADD COLUMN avatar_url TEXT;
ALTER TABLE users_metadata ADD COLUMN signature TEXT;
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
INSERT INTO app_users (username, email) VALUES ('reporting_bot', 'bot@internal.local');
INSERT INTO projects (project_name, budget, status) VALUES ('Analytics Sync', 12000.00, 'pending');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Define data streams', 2);
INSERT INTO users_metadata (user_id, bio, timezone) VALUES (2, 'Automation Bot', 'UTC');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Viewer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Sync cycle initiated');
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 2);