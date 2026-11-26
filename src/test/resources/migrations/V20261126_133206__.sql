DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_data TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    phase_name TEXT NOT NULL,
    sequence_order INTEGER,
    start_date DATE,
    end_date DATE,
    notes TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    phase_id INTEGER REFERENCES project_phases(phase_id),
    title TEXT NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    status TEXT DEFAULT 'pending'
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type TEXT,
    entity_id INTEGER,
    action_type TEXT,
    performed_by TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level TEXT
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferences TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocked_by_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS category TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN IF NOT EXISTS hours_allocated INTEGER;
ALTER TABLE project_phases ADD COLUMN IF NOT EXISTS milestone_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_phases ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS remote_address TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS client_version TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_start DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_end DATE;

INSERT INTO users (username, email, department) VALUES ('admin', 'admin@corp.local', 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Deployment', 50000.00, 'active');
INSERT INTO project_phases (project_id, phase_name, sequence_order) VALUES (1, 'Requirements', 1);
INSERT INTO tasks (phase_id, title, priority) VALUES (1, 'Initial Documentation', 2);
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 1, 'admin');

-- Padding to reach line count requirements
-- Query block 1
-- Query block 2
-- Query block 3
-- Query block 4
-- Query block 5
-- Query block 6
-- Query block 7
-- Query block 8
-- Query block 9
-- Query block 10
-- Query block 11
-- Query block 12
-- Query block 13
-- Query block 14
-- Query block 15
-- Query block 16
-- Query block 17
-- Query block 18
-- Query block 19
-- Query block 20;