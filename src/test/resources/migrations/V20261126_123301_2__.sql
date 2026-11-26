DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_bio TEXT,
    phone_number TEXT,
    timezone TEXT DEFAULT 'UTC',
    preferred_language TEXT DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_archived BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    project_code TEXT UNIQUE,
    priority_level INTEGER DEFAULT 1,
    status TEXT DEFAULT 'draft',
    tags TEXT[],
    category TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    department TEXT,
    access_level INTEGER DEFAULT 1,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    task_type TEXT,
    complexity_score INTEGER,
    feedback TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

INSERT INTO users (username, email, profile_bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (title, project_code, budget) VALUES ('Cloud Migration', 'PROJ-001', 50000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'admin');

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema Setup', 12.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Auth Implementation', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Logging Service', 5.5);

ALTER TABLE users ADD COLUMN IF NOT EXISTS last_ip_address TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS security_token TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS metadata_json TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_department TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor NUMERIC(3, 2);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS status_history TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived_date TIMESTAMP WITH TIME ZONE;

INSERT INTO users (username, email, profile_bio) VALUES ('dev_user_1', 'dev1@corp.com', 'Backend Developer');
INSERT INTO users (username, email, profile_bio) VALUES ('dev_user_2', 'dev2@corp.com', 'Frontend Developer');
INSERT INTO users (username, email, profile_bio) VALUES ('dev_user_3', 'dev3@corp.com', 'DevOps Engineer');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'developer');

UPDATE projects SET status = 'active', priority_level = 5 WHERE project_code = 'PROJ-001';
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial CI/CD Pipeline', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Unit Testing Suite', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Integration Tests', 8.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Docs Generation', 2.0);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO users (username, email, profile_bio) VALUES ('guest_user', 'guest@corp.com', 'Guest account');
INSERT INTO projects (title, project_code, budget) VALUES ('Internal Wiki', 'WIKI-001', 1000.00);

UPDATE users SET timezone = 'America/New_York' WHERE username = 'admin_user';
UPDATE projects SET description = 'Migration of all legacy DBs' WHERE project_code = 'PROJ-001';

INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Setup Wiki Engine', 4.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Write Policy Docs', 10.0);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_app;

ALTER TABLE users ADD COLUMN IF NOT EXISTS audit_trail TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS assigned_location TEXT;

COMMIT;