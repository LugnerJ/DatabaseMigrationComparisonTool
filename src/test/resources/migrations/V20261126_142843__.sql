DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'pending'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Core Project', 'Initial System Setup', 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Database Migration', 'Perform complex migration tasks', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Migration started successfully');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 1, 'admin');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Secondary Project', 'Secondary system', 2);
INSERT INTO tasks (project_id, title, details, priority) VALUES (2, 'API Design', 'Design REST endpoints', 3);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'API design phase 1');
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (2, 2, 'member');
INSERT INTO users (username, email) VALUES ('tester_user', 'test@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Testing Project', 'QA Suite', 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (3, 'Regression Test', 'Execute full test suite', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Regression started');
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 3);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (3, 3, 'tester');
INSERT INTO users (username, email) VALUES ('manager_user', 'mgr@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Management', 'Operations', 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (4, 'Q4 Planning', 'Outline next quarter', 4);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Planning session scheduled');
INSERT INTO task_assignments (task_id, user_id) VALUES (4, 4);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (4, 4, 'manager');
INSERT INTO users (username, email) VALUES ('support_user', 'sup@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Support', 'Customer Service', 2);
INSERT INTO tasks (project_id, title, details, priority) VALUES (5, 'Ticket Review', 'Analyze tickets', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Review ongoing');
INSERT INTO task_assignments (task_id, user_id) VALUES (5, 5);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (5, 5, 'support');
INSERT INTO users (username, email) VALUES ('intern_user', 'int@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Training', 'Onboarding', 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (6, 'Learning', 'Read documentation', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 6, 'Reading');
INSERT INTO task_assignments (task_id, user_id) VALUES (6, 6);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (6, 6, 'intern');
INSERT INTO users (username, email) VALUES ('arch_user', 'arch@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Architecture', 'System Design', 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (7, 'Cloud Setup', 'AWS environment', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 7, 'Architecture design started');
INSERT INTO task_assignments (task_id, user_id) VALUES (7, 7);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (7, 7, 'architect');
INSERT INTO users (username, email) VALUES ('sec_user', 'sec@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Security', 'Audits', 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (8, 'Audit', 'Security audit', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (8, 8, 'Audit started');
INSERT INTO task_assignments (task_id, user_id) VALUES (8, 8);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (8, 8, 'auditor');
INSERT INTO users (username, email) VALUES ('ops_user', 'ops@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('Ops', 'Deployment', 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (9, 'Deploy', 'Production rollout', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (9, 9, 'Deployment pending');
INSERT INTO task_assignments (task_id, user_id) VALUES (9, 9);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (9, 9, 'operator');
INSERT INTO users (username, email) VALUES ('hr_user', 'hr@example.com');
INSERT INTO projects (name, description, owner_id) VALUES ('HR', 'Employee Relations', 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (10, 'Hire', 'New recruit onboarding', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (10, 10, 'Interviewing');
INSERT INTO task_assignments (task_id, user_id) VALUES (10, 10);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (10, 10, 'hr');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN budget NUMERIC;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN complexity INTEGER;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE users ADD COLUMN language_preference TEXT;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN;