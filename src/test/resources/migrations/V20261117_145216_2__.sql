DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(50)
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_description VARCHAR(255),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO system_users (username, email, access_level) VALUES ('admin_root', 'admin@sys.local', 10);
INSERT INTO system_users (username, email, access_level) VALUES ('reporter_01', 'rep1@sys.local', 1);
INSERT INTO system_projects (project_name, status, budget) VALUES ('Alpha Dynamics', 'ACTIVE', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initialize Database', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration started successfully');
GRANT SELECT ON system_users TO app_reporter;
GRANT SELECT ON system_projects TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_admin;
GRANT ALL PRIVILEGES ON system_users TO app_admin;
GRANT ALL PRIVILEGES ON system_projects TO app_admin;
GRANT ALL PRIVILEGES ON project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON task_comments TO app_admin;
GRANT ALL PRIVILEGES ON project_assignments TO app_admin;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN secret_token VARCHAR(512);
ALTER TABLE system_projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE system_projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(128);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE system_users RENAME COLUMN access_level TO permission_group;
ALTER TABLE project_tasks RENAME COLUMN task_name TO title;
ALTER TABLE project_tasks RENAME COLUMN priority TO severity;
ALTER TABLE system_projects RENAME COLUMN project_name TO name;
ALTER TABLE project_assignments RENAME COLUMN role_description TO job_title;
INSERT INTO system_users (username, email, permission_group) VALUES ('dev_user', 'dev@sys.local', 5);
INSERT INTO system_projects (name, status, budget, region_code) VALUES ('Beta Core', 'PLANNING', 25000.00, 'US-EAST');
INSERT INTO project_tasks (project_id, title, severity) VALUES (2, 'Setup Infrastructure', 2);
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_root';
UPDATE system_projects SET priority_level = 1 WHERE status = 'ACTIVE';
UPDATE project_tasks SET verification_hash = 'sha256:abc123456789' WHERE severity = 1;
UPDATE project_assignments SET job_title = 'Lead Architect' WHERE assignment_id = 1;
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Starting infrastructure deployment');
ALTER TABLE system_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE system_projects ALTER COLUMN status SET DEFAULT 'PENDING';
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN custom_theme VARCHAR(50) DEFAULT 'default';
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN password_last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE system_users RENAME TO users;
ALTER TABLE system_projects RENAME TO projects;
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE task_comments RENAME TO comments;
ALTER TABLE project_assignments RENAME TO assignments;
INSERT INTO users (username, email, permission_group) VALUES ('guest_user', 'guest@sys.local', 0);
INSERT INTO projects (name, status, budget) VALUES ('Gamma System', 'CLOSED', 0.00);
INSERT INTO tasks (project_id, title, severity) VALUES (3, 'Finalizing docs', 3);
UPDATE users SET is_active = FALSE WHERE username = 'guest_user';
UPDATE projects SET status = 'ARCHIVED' WHERE status = 'CLOSED';
UPDATE tasks SET is_completed = TRUE WHERE title = 'Finalizing docs';
GRANT SELECT ON users TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON tasks TO app_reporter;