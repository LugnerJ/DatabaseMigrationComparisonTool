DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_auth(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'pending',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_auth(id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_auth(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users_auth (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Project Alpha', 'Cloud migration', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Setup DB', 'Initialize schema', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Setup API', 'REST endpoint', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Testing', 'Unit tests', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Deployment', 'CI/CD pipeline', 5);

ALTER TABLE projects ADD COLUMN complexity_index INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN last_modified_by TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;

UPDATE projects SET complexity_index = 5, internal_code = 'PX-001', tags = ARRAY['cloud', 'migration'] WHERE id = 1;

ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_units TEXT DEFAULT 'hours';
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;

UPDATE project_tasks SET priority_level = 3, category = 'backend' WHERE id = 1;
UPDATE project_tasks SET priority_level = 2, category = 'backend' WHERE id = 2;
UPDATE project_tasks SET priority_level = 4, category = 'qa' WHERE id = 3;
UPDATE project_tasks SET priority_level = 1, category = 'devops' WHERE id = 4;

ALTER TABLE users_auth ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_auth ADD COLUMN authentication_method TEXT DEFAULT 'password';
ALTER TABLE users_auth ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN region TEXT;
ALTER TABLE users_auth ADD COLUMN department TEXT;

ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN workload_percentage INTEGER DEFAULT 100;
ALTER TABLE project_members ADD COLUMN security_clearance TEXT DEFAULT 'low';
ALTER TABLE project_members ADD COLUMN office_location TEXT;
ALTER TABLE project_members ADD COLUMN preferred_language TEXT DEFAULT 'en';

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name TEXT,
    affected_table TEXT,
    actor_id INTEGER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    key TEXT PRIMARY KEY,
    value TEXT,
    description TEXT,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO system_settings (key, value) VALUES ('env', 'prod');
INSERT INTO system_settings (key, value) VALUES ('retention_days', '30');
INSERT INTO system_settings (key, value) VALUES ('max_connections', '100');
INSERT INTO system_settings (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (key, value) VALUES ('default_timezone', 'UTC');

ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id TEXT;
ALTER TABLE audit_logs ADD COLUMN http_method TEXT;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;

ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE users_auth ALTER COLUMN email SET NOT NULL;

INSERT INTO audit_logs (event_name, affected_table) VALUES ('TABLE_CREATION', 'project_tasks');
INSERT INTO audit_logs (event_name, affected_table) VALUES ('USER_CREATION', 'users_auth');
INSERT INTO audit_logs (event_name, affected_table) VALUES ('GRANT_PERMISSIONS', 'public');
INSERT INTO audit_logs (event_name, affected_table) VALUES ('INSERT_DATA', 'projects');
INSERT INTO audit_logs (event_name, affected_table) VALUES ('ALTER_TABLE', 'projects');