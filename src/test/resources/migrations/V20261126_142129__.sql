DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name TEXT,
    account_status TEXT DEFAULT 'pending'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    status TEXT DEFAULT 'todo',
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date TIMESTAMP WITH TIME ZONE,
    notes TEXT
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@company.com', 'System Administrator');
INSERT INTO projects (name, description, owner_id) VALUES ('Migration Project', 'Database schema overhaul', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initialize Schema', 5);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Test Migration', 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting initial schema migration');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'First phase complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Waiting for QA approval');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'owner');
INSERT INTO project_assignments (project_id, assigned_date, notes) VALUES (1, CURRENT_TIMESTAMP, 'Initial assignment');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN update_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN security_clearance TEXT;
INSERT INTO users (username, email, full_name) VALUES ('tester_one', 'tester1@company.com', 'QA Specialist');
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@company.com', 'Lead Developer');
INSERT INTO projects (name, description, owner_id) VALUES ('Cloud Transition', 'Migrating to cloud infrastructure', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Audit Current Server', 4);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Setup VPC', 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Checking current hardware specs');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 3, 'VPC configuration initialized');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'developer');
INSERT INTO project_assignments (project_id, assigned_date, notes) VALUES (2, CURRENT_TIMESTAMP, 'Phase 1 development');
ALTER TABLE tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN region TEXT;
ALTER TABLE users ADD COLUMN language_code TEXT DEFAULT 'en';
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN severity_level TEXT;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN region_code TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name) VALUES ('guest_user', 'guest@company.com', 'Temporary Guest');
INSERT INTO projects (name, description, owner_id) VALUES ('Data Cleanup', 'Cleaning legacy tables', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Remove duplicates', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 1, 'Script prepared for duplicate removal');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'guest');
INSERT INTO project_assignments (project_id, assigned_date, notes) VALUES (3, CURRENT_TIMESTAMP, 'Temporary task');
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
INSERT INTO users (username, email, full_name) VALUES ('bot_service', 'bot@system.com', 'Automated Agent');
INSERT INTO projects (name, description, owner_id) VALUES ('Log Analysis', 'Centralized log aggregation', 5);
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Deploy ELK', 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 5, 'Elasticsearch cluster spinning up');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 5, 'admin');
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE tasks ADD COLUMN review_status TEXT;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE project_members ADD COLUMN expiration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN lead_owner_id INTEGER;
ALTER TABLE users ADD COLUMN notification_preference TEXT;
ALTER TABLE projects ADD COLUMN organization_unit TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;