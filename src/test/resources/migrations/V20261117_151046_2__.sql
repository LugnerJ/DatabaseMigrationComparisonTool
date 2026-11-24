DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS guest_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_one', 'dev1@example.com', 'developer');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Project', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Legacy Cleanup', 25000.00, 'planned');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup Database', 'Configure initial tables', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Implement API', 'Write base controller', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Remove old files', 'Delete unused assets', 3);
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 2, 'Lead Developer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on migrations');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'API structure defined');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Refactoring phase starting');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Ready for review');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Verified logs');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Pending feedback');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Merged to main');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Finalizing constraints');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Documentation update');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Migration Project';
UPDATE tasks SET estimated_hours = 10 WHERE title = 'Setup Database';
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
INSERT INTO users (username, email, role) VALUES ('guest_user', 'guest@example.com', 'viewer');
INSERT INTO projects (project_name, budget, status, priority_level) VALUES ('Research Phase', 10000.00, 'on-hold', 5);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours) VALUES (3, 'Gather requirements', 'Talk to stakeholders', 1, 40);
INSERT INTO task_comments (task_id, user_id, comment_text, is_flagged) VALUES (4, 3, 'First comment from guest', FALSE);
INSERT INTO project_assignments (project_id, user_id, role_in_project, is_primary) VALUES (3, 3, 'Observer', FALSE);
UPDATE tasks SET priority = 2 WHERE title = 'Gather requirements';
UPDATE projects SET status = 'active' WHERE project_name = 'Research Phase';
UPDATE users SET role = 'admin' WHERE username = 'admin_user';
UPDATE task_comments SET comment_text = 'Updated review' WHERE comment_id = 2;
UPDATE project_assignments SET role_in_project = 'Lead' WHERE assignment_id = 1;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN note VARCHAR(500);
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE projects SET manager_id = 1 WHERE project_name = 'Migration Project';
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE task_comments SET sentiment_score = 10 WHERE comment_id = 1;
UPDATE project_assignments SET note = 'Primary Lead' WHERE assignment_id = 1;
INSERT INTO users (username, email, role, phone_number) VALUES ('tester_one', 'tester@example.com', 'qa', '555-0202');
INSERT INTO projects (project_name, budget, status, priority_level, manager_id) VALUES ('QA Testing', 15000.00, 'planned', 2, 1);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours, is_completed) VALUES (4, 'Unit Tests', 'Writing tests for core modules', 2, 20, FALSE);
INSERT INTO task_comments (task_id, user_id, comment_text, is_flagged, sentiment_score) VALUES (5, 4, 'Test plan drafted', FALSE, 8);
INSERT INTO project_assignments (project_id, user_id, role_in_project, is_primary, note) VALUES (4, 4, 'QA Engineer', TRUE, 'Lead tester');
UPDATE tasks SET is_completed = TRUE WHERE task_id = 2;
UPDATE task_comments SET sentiment_score = 9 WHERE comment_id = 3;
UPDATE project_assignments SET note = 'Core developer' WHERE assignment_id = 1;
UPDATE users SET phone_number = '555-0303' WHERE username = 'dev_one';
UPDATE projects SET priority_level = 1 WHERE project_name = 'QA Testing';
UPDATE projects SET status = 'in-progress' WHERE project_name = 'QA Testing';
UPDATE tasks SET estimated_hours = 25 WHERE task_id = 2;
UPDATE task_comments SET comment_text = 'Verified with new build' WHERE comment_id = 5;
UPDATE project_assignments SET role_in_project = 'Test Lead' WHERE assignment_id = 2;
UPDATE users SET is_active = TRUE WHERE username = 'tester_one';
UPDATE projects SET budget = 16000.00 WHERE project_name = 'QA Testing';
UPDATE tasks SET priority = 1 WHERE task_id = 5;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 4;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 2;
UPDATE users SET email = 'admin.new@example.com' WHERE username = 'admin_user';
UPDATE projects SET manager_id = 1 WHERE project_name = 'QA Testing';
UPDATE tasks SET title = 'Unit Tests Suite' WHERE task_id = 5;
UPDATE task_comments SET sentiment_score = 10 WHERE comment_id = 5;
UPDATE project_assignments SET note = 'Primary Test Lead' WHERE assignment_id = 2;
UPDATE users SET last_login = '2023-10-27 10:00:00' WHERE username = 'tester_one';
UPDATE projects SET status = 'completed' WHERE project_name = 'Migration Project';
UPDATE tasks SET is_completed = TRUE WHERE task_id = 3;
UPDATE task_comments SET comment_text = 'Migration confirmed success' WHERE comment_id = 1;
UPDATE project_assignments SET note = 'Archived' WHERE assignment_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'guest_user';
UPDATE projects SET budget = 55000.00 WHERE project_name = 'Migration Project';
UPDATE tasks SET estimated_hours = 12 WHERE task_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 2;
UPDATE project_assignments SET is_primary = FALSE WHERE assignment_id = 1;
UPDATE users SET phone_number = '555-9999' WHERE username = 'guest_user';
UPDATE projects SET priority_level = 3 WHERE project_name = 'Migration Project';
UPDATE tasks SET title = 'Database Setup Final' WHERE task_id = 1;
UPDATE task_comments SET sentiment_score = 5 WHERE comment_id = 3;
UPDATE project_assignments SET role_in_project = 'Consultant' WHERE assignment_id = 1;
UPDATE users SET email = 'dev.one.new@example.com' WHERE username = 'dev_one';
UPDATE projects SET manager_id = 1 WHERE project_name = 'Legacy Cleanup';
UPDATE tasks SET is_completed = TRUE WHERE task_id = 4;
UPDATE task_comments SET comment_text = 'Cleanup finished' WHERE comment_id = 4;
UPDATE project_assignments SET note = 'Task finished' WHERE assignment_id = 3;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE projects SET status = 'completed' WHERE project_name = 'Legacy Cleanup';
UPDATE tasks SET estimated_hours = 5 WHERE task_id = 4;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 4;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 3;
UPDATE users SET role = 'senior_developer' WHERE username = 'dev_one';
UPDATE projects SET budget = 26000.00 WHERE project_name = 'Legacy Cleanup';
UPDATE tasks SET priority = 3 WHERE task_id = 4;
UPDATE task_comments SET sentiment_score = 7 WHERE comment_id = 4;
UPDATE project_assignments SET role_in_project = 'Admin' WHERE assignment_id = 3;
UPDATE users SET phone_number = '555-8888' WHERE username = 'tester_one';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Legacy Cleanup';
UPDATE tasks SET title = 'Remove Assets' WHERE task_id = 4;
UPDATE task_comments SET comment_text = 'Archived' WHERE comment_id = 4;
UPDATE project_assignments SET note = 'Cleanup completed' WHERE assignment_id = 3;
GRANT SELECT ON project_assignments TO developer_user;
GRANT SELECT ON projects TO developer_user;
REVOKE DELETE ON tasks FROM developer_user;
GRANT SELECT, UPDATE ON users TO project_manager;
GRANT SELECT, UPDATE ON projects TO project_manager;
GRANT SELECT, UPDATE ON tasks TO project_manager;
GRANT SELECT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, UPDATE ON project_assignments TO project_manager;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM guest_user;
GRANT SELECT ON users TO guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON tasks TO guest_user;
GRANT SELECT ON task_comments TO guest_user;
GRANT SELECT ON project_assignments TO guest_user;
COMMENT ON TABLE users IS 'User registry';
COMMENT ON TABLE projects IS 'Active and historical projects';
COMMENT ON TABLE tasks IS 'Individual work units';
COMMENT ON TABLE task_comments IS 'Discussion threads for tasks';
COMMENT ON TABLE project_assignments IS 'Mapping of members to projects'