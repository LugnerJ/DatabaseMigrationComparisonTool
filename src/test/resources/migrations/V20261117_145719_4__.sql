DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    full_name TEXT,
    bio TEXT,
    date_of_birth DATE,
    department TEXT,
    office_location TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_in_project TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    progress_percentage INTEGER DEFAULT 0,
    tags TEXT[]
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO manager_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON user_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO users (username, email) VALUES ('admin_one', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_one', 'dev@example.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Alpha migration', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Beta enhancement', '2023-06-01', 75000.00);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Initial Setup', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Data Migration', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (2, 'API Design', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (2, 'Frontend Integration', 2);
INSERT INTO user_profiles (user_id, full_name, department) VALUES (1, 'Admin User', 'IT');
INSERT INTO user_profiles (user_id, full_name, department) VALUES (2, 'Dev User', 'Development');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level TEXT DEFAULT 'medium';
ALTER TABLE projects ADD COLUMN security_classification TEXT DEFAULT 'public';
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE users ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE users ADD COLUMN time_zone TEXT DEFAULT 'UTC';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT DEFAULT 'pending';

UPDATE users SET preferred_language = 'en' WHERE user_id > 0;
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE projects SET budget = 80000.00 WHERE project_id = 2;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 10 WHERE task_id = 2;
UPDATE project_tasks SET verification_status = 'approved' WHERE task_id = 1;
UPDATE user_profiles SET bio = 'Senior Systems Architect' WHERE user_id = 1;
UPDATE user_profiles SET bio = 'Frontend Engineer' WHERE user_id = 2;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_user_id);
CREATE INDEX idx_profile_user ON user_profiles(user_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_users_email ON users(email);