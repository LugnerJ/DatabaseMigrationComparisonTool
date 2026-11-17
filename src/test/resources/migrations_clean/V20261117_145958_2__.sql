DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    first_name TEXT,
    last_name TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    bio TEXT,
    phone_number TEXT,
    account_level INTEGER DEFAULT 1,
    preferences_theme TEXT DEFAULT 'light',
    preferences_notifications BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(id),
    name TEXT NOT NULL,
    description TEXT,
    status TEXT DEFAULT 'pending',
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITHOUT TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_logs (
    id SERIAL PRIMARY KEY,
    event_type TEXT,
    source TEXT,
    details TEXT,
    severity TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    table_name TEXT,
    record_id INTEGER,
    action_type TEXT,
    changed_by TEXT,
    change_summary TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_logs_event ON system_logs(event_type);
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user;
GRANT SELECT, INSERT ON system_logs TO app_user;
GRANT SELECT ON audit_trails TO app_user;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS middle_name TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone TEXT DEFAULT 'UTC';
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_code TEXT DEFAULT 'en';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_tasks TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level TEXT;
INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('admin_user', 'admin@system.local', 'System', 'Admin');
INSERT INTO projects (name, description, status, budget) VALUES ('System Migration', 'Database migration project', 'active', 50000.00);
INSERT INTO system_logs (event_type, source, details, severity) VALUES ('INFO', 'migration_script', 'Initial tables created successfully', 'LOW');
INSERT INTO audit_trails (table_name, record_id, action_type, changed_by, change_summary) VALUES ('projects', 1, 'INSERT', 'admin_user', 'Created initial project');
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Documentation', 'Write docs', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Backup', 'Backup old data', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Validation', 'Verify data integrity', 3);
UPDATE user_profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'in_progress' WHERE name = 'System Migration';
INSERT INTO system_logs (event_type, source, details, severity) VALUES ('AUDIT', 'admin_user', 'Updated project status to in_progress', 'MEDIUM');
COMMIT;