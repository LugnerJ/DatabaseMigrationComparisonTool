DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending'
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_theme VARCHAR(20) DEFAULT 'light'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    task_details TEXT,
    assigned_to INTEGER REFERENCES app_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status_code VARCHAR(20) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES app_users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    assigned_role VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO app_users (username, email) VALUES ('viewer_user', 'viewer@system.local');
INSERT INTO projects (name, description, budget, priority_level) VALUES ('Alpha', 'Core infrastructure', 50000.00, 3);
INSERT INTO projects (name, description, budget, priority_level) VALUES ('Beta', 'Client portal', 25000.00, 2);
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (2, 'Guest', 'Reader');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Database Migration', 'in-progress');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (1, 'Security Audit', 'pending');
INSERT INTO project_tasks (project_id, title, status_code) VALUES (2, 'Design UI', 'done');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration step initiated');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'UI looks great');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (2, 2, 'Contributor');
ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE app_users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN weekly_hours INTEGER;
INSERT INTO app_users (username, email, last_login, login_count) VALUES ('tester', 'test@system.local', CURRENT_TIMESTAMP, 1);
INSERT INTO project_tasks (project_id, title, status_code, estimated_hours) VALUES (1, 'Regression Test', 'todo', 10);
UPDATE projects SET department = 'IT' WHERE priority_level > 2;
UPDATE projects SET department = 'Operations' WHERE priority_level <= 2;
UPDATE project_tasks SET actual_hours = 5 WHERE status_code = 'done';
UPDATE app_users SET is_active = FALSE WHERE username = 'tester';
DELETE FROM task_comments WHERE comment_text = 'deprecated';
INSERT INTO project_assignments (project_id, user_id, assigned_role, is_lead) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Verification complete');
UPDATE projects SET name = 'Alpha-V2' WHERE name = 'Alpha';
UPDATE app_users SET login_count = login_count + 1 WHERE username = 'admin_user';
INSERT INTO app_users (username, email) VALUES ('dev_user', 'dev@system.local');
UPDATE project_tasks SET status_code = 'completed' WHERE title = 'Design UI';
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (2, 3, 'Developer');
UPDATE project_tasks SET estimated_hours = 20 WHERE title = 'Security Audit';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Patch applied');
UPDATE project_tasks SET actual_hours = 12 WHERE title = 'Regression Test';
INSERT INTO projects (name, description, budget) VALUES ('Gamma', 'Legacy maintenance', 10000.00);
UPDATE project_tasks SET project_id = 3 WHERE title = 'Regression Test';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Ready for review');
UPDATE project_assignments SET weekly_hours = 40 WHERE assigned_role = 'Lead Architect';
UPDATE project_assignments SET weekly_hours = 20 WHERE assigned_role = 'Contributor';
UPDATE app_users SET account_status = 'verified' WHERE username = 'admin_user';
UPDATE projects SET is_archived = TRUE WHERE name = 'Gamma';
UPDATE project_tasks SET status_code = 'blocked' WHERE title = 'Security Audit';
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (3, 3, 'Maintainer');
UPDATE app_users SET is_active = TRUE WHERE username = 'tester';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Close ticket');
UPDATE project_tasks SET status_code = 'closed' WHERE title = 'Database Migration';
UPDATE projects SET priority_level = 5 WHERE name = 'Alpha-V2';
UPDATE app_users SET login_count = login_count + 5 WHERE username = 'viewer_user';
UPDATE project_assignments SET allocation_percentage = 50 WHERE user_id = 3;
UPDATE project_tasks SET actual_hours = 15 WHERE title = 'Security Audit';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Awaiting approval');
UPDATE app_users SET account_status = 'active' WHERE username = 'viewer_user';
UPDATE projects SET department = 'Security' WHERE name = 'Alpha-V2';
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 2, 'Observer');
UPDATE project_tasks SET status_code = 'in-progress' WHERE title = 'Regression Test';
UPDATE app_users SET login_count = 10 WHERE username = 'dev_user';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 3, 'Initial setup complete');
UPDATE project_tasks SET estimated_hours = 50 WHERE title = 'Regression Test';
UPDATE projects SET budget = 60000.00 WHERE name = 'Alpha-V2';
UPDATE app_users SET is_active = TRUE WHERE username = 'dev_user';
UPDATE project_assignments SET weekly_hours = 30 WHERE user_id = 1;
UPDATE project_tasks SET actual_hours = 45 WHERE title = 'Regression Test';
UPDATE project_tasks SET status_code = 'done' WHERE title = 'Regression Test';
UPDATE projects SET priority_level = 1 WHERE name = 'Beta';
UPDATE app_users SET account_status = 'verified' WHERE username = 'dev_user';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'All tests passed');