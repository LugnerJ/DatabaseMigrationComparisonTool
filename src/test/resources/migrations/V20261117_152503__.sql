DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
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
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    deadline DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    tags TEXT,
    metadata_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    work_hours INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title TEXT NOT NULL,
    details TEXT,
    status TEXT DEFAULT 'open',
    estimated_days INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER DEFAULT 1,
    audit_log TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
INSERT INTO users (username, email, full_name, bio) VALUES ('admin', 'admin@sys.local', 'System Admin', 'Root account');
INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'Initial database setup', 10000.00);
INSERT INTO projects (name, description, budget) VALUES ('Migration Beta', 'Secondary schema expansion', 25000.50);
INSERT INTO projects (name, description, budget) VALUES ('Migration Gamma', 'Optimization phase', 5000.75);
INSERT INTO projects (name, description, budget) VALUES ('Migration Delta', 'Data cleanup', 1500.00);
INSERT INTO projects (name, description, budget) VALUES ('Migration Epsilon', 'Final verification', 99999.99);
INSERT INTO project_members (project_id, user_id, role, is_admin) VALUES (1, 1, 'Owner', TRUE);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initialize Schema', 'done');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Create Users', 'done');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Apply Permissions', 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Setup Indexes', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Constraint Validation', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Performance Tuning', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (4, 'Purge Logs', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (5, 'Release Build', 'pending');
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN language_pref TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_tag TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN external_reference TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE users SET department = 'Operations' WHERE username != 'admin';
UPDATE projects SET version_tag = 'v1.0.0' WHERE status = 'planned';
UPDATE projects SET risk_level = 1 WHERE budget < 5000;
UPDATE projects SET risk_level = 2 WHERE budget >= 5000 AND budget < 20000;
UPDATE projects SET risk_level = 3 WHERE budget >= 20000;
UPDATE project_tasks SET effort_estimate = complexity_score * 8;
UPDATE project_tasks SET resolution_notes = 'N/A' WHERE status = 'pending';
UPDATE project_tasks SET status = 'in-progress' WHERE title LIKE '%Migration%';
ALTER TABLE users ALTER COLUMN language_pref SET DEFAULT 'en-US';
ALTER TABLE users ALTER COLUMN timezone SET DEFAULT 'UTC';
ALTER TABLE projects ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
COMMIT;