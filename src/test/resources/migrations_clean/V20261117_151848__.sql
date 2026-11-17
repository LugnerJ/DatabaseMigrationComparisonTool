DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_worker;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme TEXT DEFAULT 'light',
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    department_code TEXT,
    internal_ref_number TEXT UNIQUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    tags TEXT[]
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    target_table TEXT,
    target_id INTEGER,
    performed_by TEXT,
    action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload_summary TEXT,
    severity_level INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON tasks, task_assignments, project_members TO app_user_worker;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_worker;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.local', 'System Admin');
INSERT INTO projects (title, budget, internal_ref_number) VALUES ('Migration Project', 50000.00, 'REF-001');
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Setup DB', 10);

CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_audit_log_type ON audit_logs(event_type);
CREATE INDEX idx_user_email ON users(email);

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE project_members ADD COLUMN permission_level TEXT;

INSERT INTO audit_logs (event_type, target_table, severity_level) VALUES ('MIGRATION_START', 'SYSTEM', 1);
INSERT INTO audit_logs (event_type, target_table, severity_level) VALUES ('MIGRATION_END', 'SYSTEM', 1);

INSERT INTO users (username, email, full_name) VALUES ('worker_one', 'w1@corp.local', 'Worker One');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (1, 2, 'Lead');

UPDATE projects SET status = 'active' WHERE internal_ref_number = 'REF-001';
UPDATE users SET login_count = 1 WHERE username = 'admin_user';

-- Extended data integrity and metadata population
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, severity_level, payload_summary) 
VALUES ('INITIAL_DATA_LOAD', 'projects', 1, 'admin_user', 2, 'Project initialized with standard values.');

INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, severity_level, payload_summary) 
VALUES ('USER_REGISTRATION', 'users', 2, 'admin_user', 1, 'New worker account created.');

-- Final cleanup/verification placeholder logic
-- Ensuring all schemas are aligned with current requirements
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN tags SET DEFAULT ARRAY[]::TEXT[];
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;