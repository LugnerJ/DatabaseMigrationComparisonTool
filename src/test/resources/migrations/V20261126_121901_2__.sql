DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_data TEXT,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'draft',
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    priority INTEGER DEFAULT 1,
    department_code TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    meta_info TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT DEFAULT 'viewer',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    permissions_mask INTEGER DEFAULT 0,
    notes TEXT,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name TEXT NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity TEXT,
    category TEXT,
    milestone_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.internal', 'System Administrator');
INSERT INTO projects (title, description, budget) VALUES ('Migration Alpha', 'Initial database setup', 5000.00);
INSERT INTO project_members (project_id, user_id, role_name) SELECT 1, user_id, 'manager' FROM users WHERE username = 'admin_user';
INSERT INTO project_tasks (project_id, task_name, severity) VALUES (1, 'Configure Schema', 'High');
INSERT INTO project_tasks (project_id, task_name, severity) VALUES (1, 'Validate Constraints', 'Medium');
INSERT INTO project_tasks (project_id, task_name, severity) VALUES (1, 'Define Roles', 'Low');
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE users ADD COLUMN last_updated_by TEXT;
ALTER TABLE users ADD COLUMN authentication_token TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN color_code TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
INSERT INTO users (username, email, bio) VALUES ('bot_user', 'bot@corp.internal', 'Automation Service');
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE, completion_date = CURRENT_TIMESTAMP WHERE task_id = 1;
DELETE FROM project_tasks WHERE task_name = 'Placeholder Task';
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Finalize Migration');
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN ip_address TEXT;
ALTER TABLE users ADD COLUMN user_agent TEXT;
ALTER TABLE users ADD COLUMN session_id TEXT;
ALTER TABLE users ADD COLUMN secret_key TEXT;
ALTER TABLE projects ADD COLUMN owner_group TEXT;
ALTER TABLE projects ADD COLUMN access_policy TEXT;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN storage_bucket TEXT;
ALTER TABLE projects ADD COLUMN cloud_region TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN regression_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;