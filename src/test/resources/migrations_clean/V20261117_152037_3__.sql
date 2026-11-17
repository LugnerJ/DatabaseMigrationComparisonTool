DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_type TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    status TEXT
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES users(user_id),
    change_description TEXT,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE
);
INSERT INTO users (username, email, full_name, role_type) VALUES ('admin', 'admin@corp.com', 'System Admin', 'SUPERUSER');
INSERT INTO users (username, email, full_name, role_type) VALUES ('dev1', 'dev1@corp.com', 'Developer One', 'DEVELOPER');
INSERT INTO projects (project_name, status, budget) VALUES ('Apollo', 'IN_PROGRESS', 50000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initialize Database', 'TODO');
GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Refactor Queries', 1, 'OPEN');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Optimize Indexing', 2, 'OPEN');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Update Documentation', 3, 'TODO');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Initial commit of the schema structures.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Working on the subqueries.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 2, 'Performance analysis complete.');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (1, 1, 'Created database structure');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (2, 1, 'Assigned to dev1');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (3, 1, 'Updated priority levels');
INSERT INTO project_assignments (project_id, assigned_user_id, start_date) VALUES (1, 2, '2023-01-01');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name, role_type) VALUES ('manager1', 'mgr1@corp.com', 'Manager One', 'MANAGER');
INSERT INTO projects (project_name, status, budget) VALUES ('Zeus', 'PLANNED', 120000.00);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (2, 'Define Scope', 'TODO', 40);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 3, 'Starting discovery phase.');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (4, 3, 'Scope defined');
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (2, 3, 'Lead Manager');
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (2, 2, 'Lead Developer');
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
INSERT INTO users (username, email, full_name, role_type) VALUES ('qa_tester', 'qa@corp.com', 'QA Tester', 'TESTER');
INSERT INTO projects (project_name, status, budget) VALUES ('Mercury', 'COMPLETED', 10000.00);
INSERT INTO tasks (project_id, title, status) VALUES (3, 'Regression Testing', 'DONE');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (5, 4, 'Testing completed successfully');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (5, 4, 'No issues found.');
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (3, 4, 'Tester');
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
INSERT INTO users (username, email, full_name, role_type) VALUES ('guest_dev', 'guest@corp.com', 'Guest Developer', 'GUEST');
INSERT INTO projects (project_name, status) VALUES ('Venus', 'HOLD');
INSERT INTO tasks (project_id, title, status) VALUES (4, 'Environment Setup', 'TODO');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (6, 5, 'Environment setup task created');
INSERT INTO project_assignments (project_id, assigned_user_id) VALUES (4, 5);
ALTER TABLE task_history ADD COLUMN summary TEXT;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
INSERT INTO users (username, email, full_name, role_type) VALUES ('sys_monitor', 'monitor@corp.com', 'Monitoring Agent', 'MONITOR');
INSERT INTO projects (project_name, status) VALUES ('Mars', 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, status) VALUES (5, 'Log Aggregation', 'IN_PROGRESS');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (7, 6, 'Monitoring enabled');
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (5, 6, 'SysAdmin');
ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
INSERT INTO users (username, email, full_name, role_type) VALUES ('deploy_bot', 'deploy@corp.com', 'Deployment Bot', 'BOT');
INSERT INTO projects (project_name, status) VALUES ('Saturn', 'PLANNED');
INSERT INTO tasks (project_id, title, status) VALUES (6, 'Deployment Script', 'TODO');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (8, 7, 'Deploy script created');
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (6, 7, 'Automator');
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 0;
ALTER TABLE task_history ADD COLUMN event_type TEXT;
ALTER TABLE project_assignments ADD COLUMN assigned_by INTEGER;
INSERT INTO users (username, email, full_name, role_type) VALUES ('auditor_user', 'audit@corp.com', 'Internal Auditor', 'AUDITOR');
INSERT INTO projects (project_name, status) VALUES ('Jupiter', 'ARCHIVED');
INSERT INTO tasks (project_id, title, status) VALUES (7, 'Annual Audit', 'COMPLETED');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (9, 8, 'Audit completed');
INSERT INTO project_members (project_id, user_id, assignment_role) VALUES (7, 8, 'Auditor');
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN department_id INTEGER;