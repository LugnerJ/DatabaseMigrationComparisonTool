DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS app_user_role;
DROP USER IF EXISTS app_migration_user;

CREATE USER app_migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user_role;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data TEXT,
    preferences TEXT,
    phone_number TEXT,
    auth_token TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    project_description TEXT,
    owner_id INTEGER REFERENCES users_auth(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER,
    tags TEXT[],
    metadata_info TEXT,
    internal_notes TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name TEXT,
    joined_date DATE,
    contribution_weight FLOAT,
    is_admin BOOLEAN DEFAULT FALSE,
    access_level TEXT,
    notifications_enabled BOOLEAN,
    history_log TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_auth(user_id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    completion_percentage INTEGER,
    severity_level TEXT,
    category TEXT,
    dependency_task_id INTEGER,
    blocking_status TEXT,
    resolution_details TEXT,
    quality_assurance_flag BOOLEAN,
    workflow_state TEXT,
    custom_attribute_a TEXT,
    custom_attribute_b TEXT,
    custom_attribute_c TEXT,
    custom_attribute_d TEXT,
    custom_attribute_e TEXT
);

GRANT SELECT, INSERT, UPDATE ON users_auth TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_role;

ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS middle_name TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS language_pref TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS timezone TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_recurring BOOLEAN DEFAULT FALSE;

INSERT INTO users_auth (username, email, profile_data) VALUES ('admin_user', 'admin@example.com', 'admin_profile');
INSERT INTO projects (project_name, owner_id) SELECT 'Default Project', user_id FROM users_auth WHERE username = 'admin_user';

CREATE INDEX idx_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_members_user_id ON project_members(user_id);
CREATE INDEX idx_projects_owner ON projects(owner_id);

GRANT app_user_role TO app_migration_user;

COMMENT ON TABLE users_auth IS 'Table containing core authentication credentials and profile information';
COMMENT ON TABLE projects IS 'Main registry for all company projects';
COMMENT ON TABLE project_tasks IS 'Granular task management for projects';
COMMENT ON TABLE project_members IS 'Link table between projects and users';