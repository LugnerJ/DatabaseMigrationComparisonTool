DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES project_categories(category_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(50) DEFAULT 'member'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    file_path VARCHAR(500) NOT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_editor;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@sys.local', 'System Administrator');
INSERT INTO users (username, email, full_name) VALUES ('editor_user', 'editor@sys.local', 'Content Editor');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'Initial database migration project', 50000.00);
INSERT INTO project_categories (name) VALUES ('Infrastructure');
INSERT INTO project_categories (name, parent_category_id) VALUES ('Database', 1);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Setup Schema', 10, 'done');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Schema migration completed successfully');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name) VALUES ('guest_one', 'guest1@test.com', 'Temporary Guest');
INSERT INTO users (username, email, full_name) VALUES ('guest_two', 'guest2@test.com', 'Temporary Guest');
INSERT INTO projects (project_name, budget) VALUES ('Beta Project', 10000.00);
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Drafting documentation');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Review meeting');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Finalizing constraints');
INSERT INTO task_attachments (task_id, file_path) VALUES (1, '/storage/docs/v1.pdf');
INSERT INTO task_attachments (task_id, file_path) VALUES (2, '/storage/docs/meeting_notes.txt');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'member');
UPDATE projects SET is_public = TRUE WHERE project_name = 'Beta Project';
UPDATE project_tasks SET status = 'in-progress' WHERE title = 'Review meeting';
UPDATE project_tasks SET priority = 5 WHERE title = 'Drafting documentation';
ALTER TABLE task_attachments ADD COLUMN file_size_kb INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
INSERT INTO users (username, email, full_name) VALUES ('auditor', 'audit@corp.com', 'Security Auditor');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Please review the draft.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 2, 'Working on this task now.');
ALTER TABLE project_categories ADD COLUMN category_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN comment TEXT;
INSERT INTO projects (project_name, budget) VALUES ('Maintenance', 5000.00);
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Backup Database');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Log analysis');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'auditor');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 3, 'Audit trail check initiated.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 3, 'No issues found in logs.');
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_categories ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES users(user_id);
INSERT INTO users (username, email, full_name) VALUES ('lead_dev', 'lead@corp.com', 'Lead Developer');
UPDATE projects SET owner_id = 1 WHERE project_id = 1;
UPDATE projects SET owner_id = 2 WHERE project_id = 2;
UPDATE projects SET owner_id = 4 WHERE project_id = 3;
INSERT INTO project_categories (name, category_code) VALUES ('DevOps', 'DO');
INSERT INTO project_categories (name, category_code) VALUES ('Security', 'SEC');
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE task_attachments ADD COLUMN uploaded_by INTEGER REFERENCES users(user_id);
UPDATE task_attachments SET uploaded_by = 1 WHERE attachment_id = 1;
UPDATE task_attachments SET uploaded_by = 2 WHERE attachment_id = 2;
INSERT INTO users (username, email, full_name) VALUES ('tester_one', 'test1@dev.com', 'Tester A');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'End to end test', 'todo');
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 5, 'Starting QA process.');
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE projects SET status = 'planning' WHERE project_id = 2;
UPDATE projects SET status = 'maintenance' WHERE project_id = 3;
INSERT INTO project_assignments (task_id, user_id, comment) VALUES (2, 2, 'Focus on formatting');
INSERT INTO project_assignments (task_id, user_id, comment) VALUES (3, 1, 'Quick fix');
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 1, 'Awaiting approval');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
UPDATE project_tasks SET created_by = 1 WHERE project_id = 1;
UPDATE project_tasks SET created_by = 2 WHERE project_id = 2;
UPDATE project_tasks SET created_by = 4 WHERE project_id = 3;
INSERT INTO users (username, email, full_name) VALUES ('deployer', 'deploy@dev.com', 'Automated Deployer');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Deployment script');
INSERT INTO task_comments (task_id, user_id, content) VALUES (7, 6, 'Deployment scripts updated to v2.0.');
ALTER TABLE task_attachments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO project_categories (name, category_code) VALUES ('Testing', 'TST');
INSERT INTO task_comments (task_id, user_id, content) VALUES (7, 1, 'Approved for production.');
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER DEFAULT 0;
INSERT INTO project_assignments (task_id, user_id) VALUES (7, 6);
UPDATE projects SET status = 'finished' WHERE project_id = 2;
UPDATE project_tasks SET status = 'done' WHERE task_id = 2;
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Closed task as finished.');
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
INSERT INTO project_categories (name, category_code) VALUES ('Legacy', 'LGC');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 4, 'Legacy code cleanup required.');
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(64);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 3, 'Everything looks clean.');
INSERT INTO users (username, email, full_name) VALUES ('intern', 'intern@corp.com', 'General Intern');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 7, 'viewer');
INSERT INTO project_assignments (task_id, user_id) VALUES (4, 7);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER REFERENCES task_comments(comment_id);
INSERT INTO task_comments (task_id, user_id, content, reply_to_comment_id) VALUES (1, 1, 'Replying to check', 1);
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(100);
UPDATE project_tasks SET status = 'testing' WHERE task_id = 6;
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 5, 'Re-testing failed scenarios.');
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20) DEFAULT 'low';
INSERT INTO project_categories (name, category_code) VALUES ('Marketing', 'MKT');
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 4, 'Ready for deployment.');
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_graph VARCHAR(500);
INSERT INTO project_assignments (task_id, user_id, comment) VALUES (5, 7, 'Analyze and report.');
UPDATE projects SET status = 'completed' WHERE project_id = 1;
INSERT INTO task_comments (task_id, user_id, content) VALUES (7, 6, 'Everything deployed fine.');