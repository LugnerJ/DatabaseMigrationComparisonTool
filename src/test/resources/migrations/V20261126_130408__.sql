DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences TEXT,
    profile_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    status TEXT DEFAULT 'open',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    tags TEXT[],
    metadata TEXT,
    version INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'todo',
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    completed_at TIMESTAMP WITH TIME ZONE,
    notes TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    table_name TEXT,
    action TEXT,
    row_id INTEGER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address TEXT,
    user_agent TEXT,
    request_id TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT USAGE ON SCHEMA public TO read_only_user;

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE tasks ADD COLUMN color_code TEXT;
ALTER TABLE project_members ADD COLUMN invitation_sent_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN invitation_accepted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN status_note TEXT;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE audit_logs ADD COLUMN browser_fingerprint TEXT;
ALTER TABLE audit_logs ADD COLUMN system_event_code TEXT;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO projects (title, owner_id, status) VALUES ('Initial Project', 1, 'active');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup Database', 'in-progress');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');

COMMENT ON TABLE users IS 'Core user information';
COMMENT ON TABLE projects IS 'Project management container';
COMMENT ON TABLE tasks IS 'Individual task items';
COMMENT ON TABLE project_members IS 'Link between users and projects';
COMMENT ON TABLE audit_logs IS 'Tracking system changes';

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;