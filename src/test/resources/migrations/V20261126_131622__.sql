DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_v1;

CREATE USER application_user_v1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    biography TEXT,
    profile_color VARCHAR(7),
    preferences_theme TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user_v1;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user_v1;

INSERT INTO users (username, email) VALUES ('admin_dev', 'admin@corp.local');
INSERT INTO users (username, email) VALUES ('manager_user', 'mgr@corp.local');

INSERT INTO projects (owner_id, project_name, budget, priority_level) 
VALUES (1, 'Cloud Migration', 50000.00, 1);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'Database Schema Setup', 20);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'User Auth Implementation', 40);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'API Gateway Deployment', 15);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'Frontend Hookup', 30);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'QA Testing Phase 1', 50);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'Performance Tuning', 10);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'Security Audit', 25);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'Documentation Draft', 5);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'Final Review', 10);

INSERT INTO project_tasks (project_id, task_title, estimated_hours)
VALUES (1, 'Production Rollout', 8);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE users ADD COLUMN department_code TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN access_level INTEGER;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN;

ALTER TABLE projects ADD COLUMN status_code TEXT;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN currency_type TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;

ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_label TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;

ALTER TABLE users_metadata ADD COLUMN avatar_url TEXT;
ALTER TABLE users_metadata ADD COLUMN timezone TEXT;
ALTER TABLE users_metadata ADD COLUMN language_code TEXT;
ALTER TABLE users_metadata ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE users_metadata ADD COLUMN social_links TEXT;
ALTER TABLE users_metadata ADD COLUMN bio_length INTEGER;
ALTER TABLE users_metadata ADD COLUMN last_ip_address TEXT;
ALTER TABLE users_metadata ADD COLUMN session_token TEXT;
ALTER TABLE users_metadata ADD COLUMN emergency_contact TEXT;
ALTER TABLE users_metadata ADD COLUMN verification_status TEXT;

ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_members ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN exit_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN project_access_group TEXT;
ALTER TABLE project_members ADD COLUMN weekly_hours_limit INTEGER;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_members ADD COLUMN feedback_score INTEGER;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN last_updated SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status_code SET DEFAULT 'OPEN';
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE users_metadata ALTER COLUMN login_count SET DEFAULT 0;