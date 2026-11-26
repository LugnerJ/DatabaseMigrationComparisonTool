DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON application_users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON application_users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT FALSE;
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'Active');
INSERT INTO projects (project_name, status) VALUES ('Migration Beta', 'Planning');
INSERT INTO projects (project_name, status) VALUES ('Migration Gamma', 'Completed');
INSERT INTO projects (project_name, status) VALUES ('Migration Delta', 'Active');
INSERT INTO projects (project_name, status) VALUES ('Migration Epsilon', 'Hold');
INSERT INTO projects (project_name, status) VALUES ('Migration Zeta', 'Active');
INSERT INTO projects (project_name, status) VALUES ('Migration Eta', 'Planning');
INSERT INTO projects (project_name, status) VALUES ('Migration Theta', 'Active');
INSERT INTO projects (project_name, status) VALUES ('Migration Iota', 'Completed');
INSERT INTO projects (project_name, status) VALUES ('Migration Kappa', 'Active');
INSERT INTO tasks (project_id, title) VALUES (1, 'Setup DB');
INSERT INTO tasks (project_id, title) VALUES (1, 'Configure Roles');
INSERT INTO tasks (project_id, title) VALUES (2, 'Design Schema');
INSERT INTO tasks (project_id, title) VALUES (3, 'Performance Tuning');
INSERT INTO tasks (project_id, title) VALUES (4, 'Security Audit');
INSERT INTO tasks (project_id, title) VALUES (4, 'Patching');
INSERT INTO tasks (project_id, title) VALUES (5, 'Documentation');
INSERT INTO tasks (project_id, title) VALUES (6, 'Cloud Migration');
INSERT INTO tasks (project_id, title) VALUES (7, 'Backup Tests');
INSERT INTO tasks (project_id, title) VALUES (8, 'Reporting');
INSERT INTO tasks (project_id, title) VALUES (9, 'Cleanup');
INSERT INTO tasks (project_id, title) VALUES (10, 'Monitoring');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial phase completed');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Roles defined successfully');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 1, 'Design looks good');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 1, 'Performance metrics updated');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 1, 'Audit passed');
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 1, 'Applied patches');
INSERT INTO task_comments (task_id, user_id, content) VALUES (7, 1, 'Doc draft created');
INSERT INTO task_comments (task_id, user_id, content) VALUES (8, 1, 'Infrastructure ready');
INSERT INTO task_comments (task_id, user_id, content) VALUES (9, 1, 'Backup verified');
INSERT INTO task_comments (task_id, user_id, content) VALUES (10, 1, 'Reports generated');
INSERT INTO task_comments (task_id, user_id, content) VALUES (11, 1, 'Old data purged');
INSERT INTO task_comments (task_id, user_id, content) VALUES (12, 1, 'Monitor online');