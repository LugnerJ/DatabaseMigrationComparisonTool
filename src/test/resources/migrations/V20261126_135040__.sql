DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS editor_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_data TEXT
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role_title TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(id),
    access_level TEXT
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users TO admin_user;
GRANT ALL PRIVILEGES ON TABLE team_members TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO editor_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO editor_user;
GRANT SELECT ON TABLE projects TO editor_user;

GRANT SELECT ON TABLE projects TO viewer_user;
GRANT SELECT ON TABLE tasks TO viewer_user;
GRANT SELECT ON TABLE task_comments TO viewer_user;

INSERT INTO users (username, email, profile_data) VALUES ('admin_root', 'admin@sys.local', 'superuser profile');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 10000.50, 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 1);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_log TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_by TEXT;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE team_members ADD COLUMN office_location TEXT;
ALTER TABLE team_members ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode TEXT;
ALTER TABLE tasks ADD COLUMN milestone_marker TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN invited_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN notification_pref TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN status_flag TEXT;
ALTER TABLE project_assignments ADD COLUMN access_granted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE tasks ADD COLUMN verify_status TEXT;
ALTER TABLE task_comments ADD COLUMN view_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE users ADD COLUMN social_handle TEXT;
ALTER TABLE projects ADD COLUMN location_scope TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN work_log TEXT;
ALTER TABLE task_comments ADD COLUMN edit_reason TEXT;
ALTER TABLE task_comments ADD COLUMN deleted_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_active TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN compliance_check TEXT;