DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(100) DEFAULT 'member'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role_name) VALUES ('pm_user', 'pm@example.com', 'manager');
INSERT INTO users (username, email, role_name) VALUES ('dev_user_1', 'dev1@example.com', 'member');
INSERT INTO projects (project_name, project_description, status, manager_id) VALUES ('Alpha', 'Core Platform Migration', 'active', 2);
INSERT INTO tasks (project_id, task_name, description, status) VALUES (1, 'Database Schema Setup', 'Initialize main tables', 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Started working on the primary key constraints.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 3, 'Lead Developer');
UPDATE tasks SET priority = 1 WHERE task_name = 'Database Schema Setup';
UPDATE projects SET progress_percentage = 25 WHERE project_name = 'Alpha';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Good progress so far.');
INSERT INTO users (username, email, role_name) VALUES ('tester_1', 'tester1@example.com', 'qa');
INSERT INTO projects (project_name, project_description, status, manager_id) VALUES ('Beta', 'UI Overhaul', 'planning', 2);
INSERT INTO tasks (project_id, task_name, description, status) VALUES (2, 'Wireframe Design', 'Drafting layouts', 'todo');
UPDATE tasks SET status = 'completed' WHERE task_name = 'Database Schema Setup';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Task completed successfully.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 4, 'QA Engineer');
INSERT INTO users (username, email, role_name) VALUES ('dev_user_2', 'dev2@example.com', 'member');
UPDATE projects SET status = 'active' WHERE project_name = 'Beta';
INSERT INTO tasks (project_id, task_name, description, status) VALUES (2, 'CSS Implementation', 'Responsive styling', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 5, 'Starting work on layout.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 5, 'Frontend Developer');
UPDATE projects SET progress_percentage = 10 WHERE project_name = 'Beta';
INSERT INTO tasks (project_id, task_name, description, status) VALUES (1, 'Documentation', 'Writing API specs', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Drafting initial requirements.');
UPDATE tasks SET priority = 2 WHERE task_name = 'Documentation';
INSERT INTO projects (project_name, project_description, status, manager_id) VALUES ('Gamma', 'Refactor Legacy Code', 'planning', 2);
INSERT INTO tasks (project_id, task_name, description, status) VALUES (3, 'Review Legacy Code', 'Analyzing dependencies', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'This will be a long process.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (3, 3, 'Refactoring Lead');
UPDATE projects SET progress_percentage = 0 WHERE project_name = 'Gamma';
INSERT INTO tasks (project_id, task_name, description, status) VALUES (3, 'Dependency Audit', 'Identifying versions', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Ready to assist on audits.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (3, 5, 'Auditor');
UPDATE tasks SET status = 'in_progress' WHERE task_name = 'Review Legacy Code';
UPDATE projects SET status = 'active' WHERE project_name = 'Gamma';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 2, 'Please keep me updated on the audit results.');
INSERT INTO tasks (project_id, task_name, description, status) VALUES (3, 'Create Test Suite', 'Ensuring coverage', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 4, 'Adding test cases to repo.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (3, 4, 'Test Lead');
UPDATE projects SET progress_percentage = 5 WHERE project_name = 'Gamma';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 5, 'Looks solid.');
INSERT INTO tasks (project_id, task_name, description, status) VALUES (2, 'Accessibility Audit', 'Checking for ARIA', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 4, 'Needs review.');
UPDATE tasks SET priority = 3 WHERE task_name = 'Accessibility Audit';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 2, 'Approved for implementation.');
INSERT INTO tasks (project_id, task_name, description, status) VALUES (1, 'Final Deployment', 'Release to production', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 2, 'Prepare for deployment.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 2, 'Project Manager');
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha';
UPDATE tasks SET status = 'completed' WHERE task_name = 'Final Deployment';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 3, 'Deployed successfully.');
UPDATE projects SET progress_percentage = 100 WHERE project_name = 'Alpha';
INSERT INTO tasks (project_id, task_name, description, status) VALUES (2, 'End of Sprint Review', 'Collecting feedback', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 2, 'Meeting scheduled for tomorrow.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 2, 'Stakeholder');
UPDATE tasks SET status = 'in_progress' WHERE task_name = 'End of Sprint Review';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 5, 'Attendance confirmed.');
INSERT INTO tasks (project_id, task_name, description, status) VALUES (3, 'Report Writing', 'Documenting findings', 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 3, 'Nearly finished.');
UPDATE tasks SET priority = 1 WHERE task_name = 'Report Writing';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 2, 'Great work team.');
UPDATE projects SET progress_percentage = 80 WHERE project_name = 'Gamma';
UPDATE tasks SET status = 'completed' WHERE task_name = 'Report Writing';
UPDATE projects SET status = 'completed' WHERE project_name = 'Gamma';
UPDATE projects SET progress_percentage = 100 WHERE project_name = 'Gamma'