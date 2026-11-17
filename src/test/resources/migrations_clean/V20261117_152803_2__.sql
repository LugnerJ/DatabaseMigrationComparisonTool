DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_developer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login_date DATE,
    department TEXT,
    office_code INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_code TEXT UNIQUE,
    priority_level INTEGER
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    description TEXT,
    documentation_url TEXT,
    tags TEXT[],
    review_cycle_days INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    status TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER REFERENCES users(user_id),
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_type TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON users TO project_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO project_developer;
GRANT SELECT ON project_metadata TO project_developer;
GRANT SELECT ON project_members TO project_developer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_developer;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN nickname TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE users ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE users ADD COLUMN time_zone TEXT;
ALTER TABLE users ADD COLUMN user_rank INTEGER;
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE users ADD COLUMN entry_date DATE;

ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN approval_status TEXT;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE projects ADD COLUMN site_location TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;

ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_type TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_text TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_code TEXT;
ALTER TABLE project_tasks ADD COLUMN update_frequency INTEGER;

INSERT INTO users (username, email, department) VALUES ('admin', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, start_date, project_code) VALUES ('Alpha', '2023-01-01', 'PROJ001');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'OPEN');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');

UPDATE users SET department = 'Operations' WHERE username = 'admin';
UPDATE projects SET budget = 50000.00 WHERE project_code = 'PROJ001';
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE title = 'Initial Setup';
UPDATE project_members SET is_lead = TRUE WHERE role_name = 'Manager';

DELETE FROM project_tasks WHERE title = 'Cleanup';
DELETE FROM project_members WHERE role_name = 'Inactive';
DELETE FROM projects WHERE budget < 0;
DELETE FROM users WHERE is_active = FALSE;