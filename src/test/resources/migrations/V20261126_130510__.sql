DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash TEXT NOT NULL
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    location TEXT,
    profile_picture_url TEXT,
    website_url TEXT,
    preferences TEXT,
    birth_date DATE,
    department TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES system_users(user_id),
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    effort_estimate INTEGER,
    severity TEXT,
    category TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    reply_to_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER DEFAULT 1
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_handle TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS time_zone TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
INSERT INTO system_users (username, email, password_hash) VALUES ('admin', 'admin@system.local', 'iAmAHighlySecure!Password!1');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Database schema overhaul', 50000.00);
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Super', 'Admin' FROM system_users WHERE username = 'admin';
UPDATE system_users SET login_count = 1 WHERE username = 'admin';
INSERT INTO projects (project_name, description) VALUES ('Legacy Cleanup', 'Removing old tables');
INSERT INTO project_tasks (project_id, title) SELECT project_id, 'Delete old logs' FROM projects WHERE project_name = 'Legacy Cleanup';
INSERT INTO task_comments (task_id, author_id, content) SELECT task_id, 1, 'Starting cleanup' FROM project_tasks LIMIT 1;
INSERT INTO project_assignments (project_id, user_id, role) SELECT p.project_id, u.user_id, 'Lead' FROM projects p, system_users u WHERE p.project_name = 'Migration Project' AND u.username = 'admin';
UPDATE project_tasks SET completed = TRUE WHERE title = 'Delete old logs';
INSERT INTO system_users (username, email, password_hash) VALUES ('manager', 'manager@system.local', 'iAmAHighlySecure!Password!1');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Project', 'Manager' FROM system_users WHERE username = 'manager';
INSERT INTO system_users (username, email, password_hash) VALUES ('viewer', 'viewer@system.local', 'iAmAHighlySecure!Password!1');
INSERT INTO projects (project_name, budget) VALUES ('New UI', 25000.00);
INSERT INTO project_tasks (project_id, title) SELECT project_id, 'Design mockup' FROM projects WHERE project_name = 'New UI';
INSERT INTO project_tasks (project_id, title) SELECT project_id, 'Implement CSS' FROM projects WHERE project_name = 'New UI';
UPDATE projects SET status = 'active' WHERE project_name = 'Migration Project';
UPDATE projects SET status = 'active' WHERE project_name = 'New UI';
UPDATE system_users SET is_active = TRUE WHERE username = 'admin';
UPDATE system_users SET is_active = TRUE WHERE username = 'manager';
UPDATE system_users SET is_active = TRUE WHERE username = 'viewer';
INSERT INTO task_comments (task_id, author_id, content) SELECT task_id, 2, 'Design approved' FROM project_tasks WHERE title = 'Design mockup';
UPDATE project_tasks SET severity = 'high' WHERE title = 'Implement CSS';
INSERT INTO project_assignments (project_id, user_id, role) SELECT p.project_id, u.user_id, 'Contributor' FROM projects p, system_users u WHERE p.project_name = 'New UI' AND u.username = 'viewer';
UPDATE user_profiles SET department = 'IT' WHERE user_id = 1;
UPDATE user_profiles SET department = 'Management' WHERE user_id = 2;
UPDATE user_profiles SET department = 'Auditing' WHERE user_id = 3;