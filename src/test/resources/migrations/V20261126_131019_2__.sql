DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_web_user;
DROP USER IF EXISTS app_admin_user;

CREATE USER app_web_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES app_users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    birth_date DATE,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role_name TEXT NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('web_user', 'web@example.com');

GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO app_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin_user;

GRANT SELECT ON app_users TO app_web_user;
GRANT SELECT ON projects TO app_web_user;
GRANT SELECT ON project_tasks TO app_web_user;
GRANT SELECT, INSERT ON task_comments TO app_web_user;
GRANT SELECT ON project_assignments TO app_web_user;

CREATE INDEX idx_user_username ON app_users(username);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_comment_task_id ON task_comments(task_id);
CREATE INDEX idx_assignment_user_id ON project_assignments(user_id);
CREATE INDEX idx_user_email ON app_users(email);
CREATE INDEX idx_task_project_id ON project_tasks(project_id);
CREATE INDEX idx_comment_user_id ON task_comments(user_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_assignment_project_id ON project_assignments(project_id);
CREATE INDEX idx_user_active ON app_users(is_active);
CREATE INDEX idx_profile_user_id ON user_profiles(user_id);

ALTER TABLE app_users ADD COLUMN session_token TEXT;
ALTER TABLE app_users ADD COLUMN theme_preference TEXT DEFAULT 'light';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN department TEXT;
ALTER TABLE app_users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE app_users ADD COLUMN timezone TEXT DEFAULT 'UTC';
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES app_users(user_id);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES app_users(user_id);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE app_users ADD COLUMN avatar_path TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;