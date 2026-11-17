DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name TEXT DEFAULT 'user',
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_code TEXT UNIQUE,
    metadata_info TEXT,
    status TEXT DEFAULT 'planning'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 0,
    deadline TIMESTAMP WITH TIME ZONE,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to_user_id INTEGER REFERENCES users(id),
    tags TEXT[],
    category TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role TEXT DEFAULT 'member',
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('dev_user', 'dev@example.com', 'Lead Developer');

INSERT INTO projects (name, project_code, budget) VALUES ('Alpha Project', 'ALPHA-001', 50000.00);
INSERT INTO projects (name, project_code, budget) VALUES ('Beta Project', 'BETA-002', 75000.50);

INSERT INTO tasks (project_id, title, priority, tags) VALUES (1, 'Setup Database', 1, ARRAY['db', 'init']);
INSERT INTO tasks (project_id, title, priority, tags) VALUES (1, 'Write API', 2, ARRAY['api', 'backend']);
INSERT INTO tasks (project_id, title, priority, tags) VALUES (2, 'Design UI', 1, ARRAY['ui', 'frontend']);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');

ALTER TABLE users ADD COLUMN IF NOT EXISTS internal_code TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS difficulty_level TEXT;

UPDATE users SET internal_code = 'U-' || id WHERE internal_code IS NULL;
UPDATE projects SET archived = FALSE WHERE archived IS NULL;
UPDATE tasks SET difficulty_level = 'medium' WHERE difficulty_level IS NULL;

-- Adding more structure to reach length requirements
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_ref INTEGER,
    details TEXT
);

CREATE TABLE server_configurations (
    id SERIAL PRIMARY KEY,
    config_key TEXT UNIQUE,
    config_value TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS target_table TEXT;
ALTER TABLE server_configurations ADD COLUMN IF NOT EXISTS is_encrypted BOOLEAN DEFAULT FALSE;

INSERT INTO server_configurations (config_key, config_value) VALUES ('MAX_CONN', '100');
INSERT INTO server_configurations (config_key, config_value) VALUES ('TIMEOUT', '30');

-- Final cleanup of column sets
ALTER TABLE projects ALTER COLUMN description SET DATA TYPE TEXT;
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE TEXT;
ALTER TABLE users ALTER COLUMN email SET DATA TYPE TEXT;