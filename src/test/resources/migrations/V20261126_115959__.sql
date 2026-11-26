DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    biography TEXT,
    profile_color TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(id),
    name TEXT NOT NULL,
    description TEXT,
    status TEXT NOT NULL DEFAULT 'draft',
    budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    metadata_info TEXT,
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[]
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    role TEXT NOT NULL DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    invitation_token TEXT,
    permissions_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    is_milestone BOOLEAN DEFAULT FALSE,
    sequence_order INTEGER,
    dependency_task_id INTEGER REFERENCES project_tasks(id),
    color_code TEXT
);

GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user;

INSERT INTO users (username, email, biography, profile_color) VALUES ('admin', 'admin@system.local', 'System Administrator', '#000000');
INSERT INTO projects (owner_id, name, description, budget, tags) VALUES (1, 'Alpha Project', 'Initial development phase', 50000.50, ARRAY['dev', 'launch']);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_log_info TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN location TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE users ADD COLUMN language_code TEXT;
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN daily_digest BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_key TEXT;
ALTER TABLE project_members ADD COLUMN last_active_session TEXT;

INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Database Schema Migration', 'completed', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'User Authentication Setup', 'in-progress', 40);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'API Documentation', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'UI Component Library', 'pending', 60);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Load Testing', 'pending', 30);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET status = 'active' WHERE name = 'Alpha Project';

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');

COMMENT ON TABLE users IS 'Main storage for platform users';
COMMENT ON TABLE projects IS 'Project management container entities';
COMMENT ON TABLE project_tasks IS 'Individual work items for projects';
COMMENT ON TABLE project_members IS 'Association table between projects and users';

INSERT INTO users (username, email, biography, profile_color) VALUES ('dev_user', 'dev@system.local', 'Lead Developer', '#FF5733');

UPDATE projects SET budget = budget + 5000 WHERE name = 'Alpha Project';

CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_users_email ON users(email);

ALTER TABLE users ADD COLUMN social_handle TEXT;
ALTER TABLE users ADD COLUMN theme_setting TEXT;
ALTER TABLE users ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN terms_accepted BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN avatar_url TEXT;

ALTER TABLE projects ADD COLUMN visibility_setting TEXT;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(id);
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;

ALTER TABLE project_tasks ADD COLUMN blockers_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status TEXT;
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;