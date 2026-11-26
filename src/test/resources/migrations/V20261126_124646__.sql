DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferred_language TEXT DEFAULT 'en',
    timezone TEXT DEFAULT 'UTC',
    account_status TEXT DEFAULT 'pending'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planning',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours REAL,
    actual_hours REAL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility TEXT DEFAULT 'internal'
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT TRUE
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev_user', 'dev@example.com', 'Development Lead');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers', 50000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'manager');
INSERT INTO project_tasks (project_id, title, details, due_date) VALUES (1, 'Define Architecture', 'Detailed document', '2024-12-31 23:59:59');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial task assigned');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Acknowledged, starting work');
INSERT INTO project_assignments (task_id, member_id) VALUES (1, 1);
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage REAL DEFAULT 0.0;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_members ADD COLUMN skills TEXT[];
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name, department) VALUES ('qa_tester', 'qa@example.com', 'Quality Assurance', 'QA');
INSERT INTO projects (owner_id, name, budget, category) VALUES (1, 'Legacy Cleanup', 15000.00, 'Maintenance');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'tester');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Manual Test', 40.5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Found bugs in login');
INSERT INTO project_assignments (task_id, member_id) VALUES (2, 2);
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET progress_percentage = 25.0 WHERE project_id = 1;
UPDATE project_tasks SET difficulty_score = 5 WHERE task_id = 1;
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Closing task as completed');
INSERT INTO users (username, email, full_name, department) VALUES ('intern_user', 'intern@example.com', 'New Intern', 'Engineering');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'intern');
UPDATE project_tasks SET actual_hours = 10.0 WHERE task_id = 1;
UPDATE projects SET budget = 55000.00 WHERE name = 'Cloud Migration';
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Please prioritize');
INSERT INTO projects (owner_id, name, budget, category) VALUES (2, 'Client Portal', 100000.00, 'Frontend');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 1, 'manager');
UPDATE users SET account_status = 'active' WHERE username IN ('admin_user', 'dev_user', 'qa_tester');
ALTER TABLE users ADD COLUMN authentication_method TEXT DEFAULT 'password';
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Design UI', 20.0);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Mockups ready');
INSERT INTO project_assignments (task_id, member_id) VALUES (3, 3);
UPDATE project_tasks SET tags = ARRAY['frontend', 'ui'] WHERE task_id = 3;
UPDATE project_tasks SET difficulty_score = 3 WHERE task_id = 3;
UPDATE projects SET status = 'in-progress' WHERE project_id = 3;
UPDATE users SET timezone = 'America/New_York' WHERE username = 'dev_user';
UPDATE users SET preferred_language = 'fr' WHERE username = 'qa_tester';
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Looks good');
INSERT INTO project_assignments (task_id, member_id, note) VALUES (3, 1, 'Primary Reviewer');