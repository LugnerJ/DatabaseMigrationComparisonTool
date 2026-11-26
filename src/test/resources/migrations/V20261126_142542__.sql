DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_reporter;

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
    project_name TEXT NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'active'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT DEFAULT 'contributor'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    allocated_hours INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_manager;

GRANT SELECT ON users TO app_user_reporter;
GRANT SELECT ON projects TO app_user_reporter;
GRANT SELECT ON project_members TO app_user_reporter;
GRANT SELECT ON project_tasks TO app_user_reporter;
GRANT SELECT ON task_comments TO app_user_reporter;
GRANT SELECT ON project_assignments TO app_user_reporter;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');

INSERT INTO projects (project_name, owner_id, budget, start_date) VALUES ('Alpha Project', 1, 10000.00, '2023-01-01');
INSERT INTO projects (project_name, owner_id, budget, start_date) VALUES ('Beta Project', 1, 25000.50, '2023-06-01');

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Database Design', 'Create schema', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'API Development', 'Build endpoints', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Frontend Setup', 'Setup React', 1);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Design looks solid.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'API progress is 50%.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 1, 'Frontend needs more work.');

INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (1, 2, 40);
INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (2, 2, 80);
INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (3, 1, 120);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email, bio) VALUES ('guest', 'guest@example.com', 'Temporary user');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Internal Tools', 2, 5000.00, 'in_progress');
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (3, 'Documentation', 'Write docs', 3);
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 1, 'Drafting initial docs.');
INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (4, 2, 10);

INSERT INTO users (username, email) VALUES ('tester', 'tester@example.com');
INSERT INTO projects (project_name, owner_id, status) VALUES ('Beta Test', 2, 'on_hold');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Unit testing');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 2, 'Pending QA.');
INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (5, 2, 20);

INSERT INTO users (username, email) VALUES ('project_lead', 'lead@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Infrastructure', 3);
INSERT INTO project_tasks (project_id, title) VALUES (5, 'Provisioning');
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 3, 'Servers are ready.');
INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (6, 3, 50);

INSERT INTO users (username, email) VALUES ('intern', 'intern@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Research', 3);
INSERT INTO project_tasks (project_id, title) VALUES (6, 'Literature review');
INSERT INTO task_comments (task_id, user_id, content) VALUES (7, 4, 'Researching best practices.');
INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (7, 4, 30);

INSERT INTO users (username, email) VALUES ('hr_admin', 'hr@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Onboarding', 5);
INSERT INTO project_tasks (project_id, title) VALUES (7, 'Prepare documents');
INSERT INTO task_comments (task_id, user_id, content) VALUES (8, 5, 'Waiting for signature.');
INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (8, 5, 5);

INSERT INTO users (username, email) VALUES ('finance_admin', 'finance@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Budgeting', 6);
INSERT INTO project_tasks (project_id, title) VALUES (8, 'Audit');
INSERT INTO task_comments (task_id, user_id, content) VALUES (9, 6, 'Audit in progress.');
INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (9, 6, 20);

INSERT INTO users (username, email) VALUES ('security_admin', 'sec@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('PenTest', 7);
INSERT INTO project_tasks (project_id, title) VALUES (9, 'Scanning');
INSERT INTO task_comments (task_id, user_id, content) VALUES (10, 7, 'Vulnerabilities detected.');
INSERT INTO project_assignments (task_id, user_id, allocated_hours) VALUES (10, 7, 60)