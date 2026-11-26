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
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    status TEXT DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    complexity_score INTEGER DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_app;

INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO users (username, email) VALUES ('manager', 'manager@system.local');

INSERT INTO projects (owner_id, title, description, budget, start_date) 
VALUES (1, 'Alpha Project', 'Initial development phase', 50000.00, '2023-01-01');

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'Database Schema Setup', 'completed', 10);

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'API Integration', 'in-progress', 40);

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'Frontend Layout', 'todo', 60);

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'Security Review', 'todo', 20);

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'Load Testing', 'todo', 15);

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'Documentation', 'todo', 30);

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'CI/CD Pipeline', 'todo', 25);

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'User Auth Implementation', 'todo', 35);

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'Payment Gateway Integration', 'todo', 50);

INSERT INTO project_tasks (project_id, title, status, estimated_hours) 
VALUES (1, 'Email Notification System', 'todo', 20);

ALTER TABLE users ADD COLUMN last_ip TEXT;
ALTER TABLE projects ADD COLUMN version_tag TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE users ADD COLUMN theme_preference TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE users ADD COLUMN recovery_email TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN display_name TEXT;
ALTER TABLE projects ADD COLUMN launch_phase TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN stakeholder_info TEXT;
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN api_key TEXT;
ALTER TABLE projects ADD COLUMN external_id TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN language_preference TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN label TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN severity TEXT;
ALTER TABLE users ADD COLUMN profile_visibility TEXT;
ALTER TABLE projects ADD COLUMN contract_id TEXT;
ALTER TABLE project_tasks ADD COLUMN custom_tags TEXT[];
ALTER TABLE users ADD COLUMN signup_ip TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN workflow_stage TEXT;