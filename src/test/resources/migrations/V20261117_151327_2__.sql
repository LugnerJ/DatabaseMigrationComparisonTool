DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login_date TIMESTAMP,
    profile_data TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@company.com', 10);
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration Project', 50000.00, 'in_progress');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Refactor user tables', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Update permissions', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Add documentation', 3);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial cleanup started');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO users (username, email, access_level) VALUES ('dev_one', 'dev1@company.com', 2);
INSERT INTO users (username, email, access_level) VALUES ('dev_two', 'dev2@company.com', 2);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Junior Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Working on permission scripts');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Documentation pending');
INSERT INTO projects (project_name, budget, status) VALUES ('UI Overhaul', 25000.00, 'planning');
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Design mockups', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Frontend implementation', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'Review design specifications');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 2, 'Ready for review');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'UI Designer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Task 1 completed successfully');
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 1 AND budget > 10000;
INSERT INTO users (username, email, access_level) VALUES ('tester_one', 'test1@company.com', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 4, 'Testing logic for table joins');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Checking for layout issues');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 3, 'Testing responsiveness');
UPDATE users SET is_active = FALSE WHERE username = 'dev_two';
UPDATE tasks SET details = 'Must ensure all constraints are handled correctly' WHERE task_id = 2;
UPDATE tasks SET details = 'Full migration from old system' WHERE task_id = 1;
UPDATE tasks SET details = 'Standard user docs' WHERE task_id = 3;
UPDATE tasks SET details = 'Sketching out wireframes' WHERE task_id = 4;
UPDATE tasks SET details = 'HTML and CSS grid setup' WHERE task_id = 5;
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Need more detail on the migration process');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 2, 'Component library updated');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 3, 'Refined color palette');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 4, 'Security review passed');
UPDATE projects SET status = 'active' WHERE status = 'planning';
UPDATE projects SET status = 'maintenance' WHERE status = 'in_progress' AND budget < 100000;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE users SET phone_number = '555-0103' WHERE user_id = 3;
UPDATE projects SET internal_code = 'DB-01' WHERE project_id = 1;
UPDATE projects SET internal_code = 'UI-01' WHERE project_id = 2;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE tasks SET estimated_hours = 10, actual_hours = 8 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 20, actual_hours = 15 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 5, actual_hours = 2 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 40, actual_hours = 40 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 50, actual_hours = 30 WHERE task_id = 5;
UPDATE task_comments SET is_private = TRUE WHERE comment_id = 5;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 1 OR assignment_id = 4;
UPDATE task_comments SET comment_text = 'Adding more details to the log' WHERE comment_id = 2;
UPDATE task_comments SET comment_text = 'Verifying the logic flow' WHERE comment_id = 3;
UPDATE task_comments SET comment_text = 'Finalizing the task review' WHERE comment_id = 4;
UPDATE task_comments SET comment_text = 'Updating the component status' WHERE comment_id = 6;
UPDATE task_comments SET comment_text = 'Reviewing the wireframes' WHERE comment_id = 7;
UPDATE task_comments SET comment_text = 'Migration completed' WHERE comment_id = 8;
UPDATE task_comments SET comment_text = 'Documentation updated' WHERE comment_id = 9;
UPDATE task_comments SET comment_text = 'Color scheme approved' WHERE comment_id = 10;
UPDATE task_comments SET comment_text = 'Security check passed' WHERE comment_id = 11;
UPDATE task_comments SET comment_text = 'Performance metrics recorded' WHERE comment_id = 12;
UPDATE task_comments SET comment_text = 'Waiting for feedback' WHERE comment_id = 13;
UPDATE task_comments SET comment_text = 'Ready for production' WHERE comment_id = 14;
UPDATE task_comments SET comment_text = 'Initial check passed' WHERE comment_id = 15;
UPDATE task_comments SET comment_text = 'Final review needed' WHERE comment_id = 16;
UPDATE task_comments SET comment_text = 'Component library ready' WHERE comment_id = 17;
UPDATE task_comments SET comment_text = 'Fixing minor bug' WHERE comment_id = 18;
UPDATE task_comments SET comment_text = 'Task verified' WHERE comment_id = 19;
UPDATE task_comments SET comment_text = 'System optimized' WHERE comment_id = 20;
UPDATE task_comments SET comment_text = 'Closing ticket' WHERE comment_id = 21;
UPDATE task_comments SET comment_text = 'All tests passed' WHERE comment_id = 22;
UPDATE task_comments SET comment_text = 'Deploying changes' WHERE comment_id = 23;
UPDATE task_comments SET comment_text = 'Monitoring results' WHERE comment_id = 24;
UPDATE task_comments SET comment_text = 'Done with tasks' WHERE comment_id = 25;
UPDATE task_comments SET comment_text = 'Archiving comments' WHERE comment_id = 26;
UPDATE task_comments SET comment_text = 'Final cleanup' WHERE comment_id = 27;
UPDATE task_comments SET comment_text = 'Checking permissions' WHERE comment_id = 28;
UPDATE task_comments SET comment_text = 'Reviewing logs' WHERE comment_id = 29;
UPDATE task_comments SET comment_text = 'System ready' WHERE comment_id = 30;
UPDATE task_comments SET comment_text = 'Final status update' WHERE comment_id = 31;
UPDATE task_comments SET comment_text = 'End of sprint' WHERE comment_id = 32;
UPDATE task_comments SET comment_text = 'Ready for phase two' WHERE comment_id = 33;
UPDATE task_comments SET comment_text = 'Cleanup complete' WHERE comment_id = 34;
UPDATE task_comments SET comment_text = 'Final report' WHERE comment_id = 35;
UPDATE task_comments SET comment_text = 'End of operation' WHERE comment_id = 36;
UPDATE task_comments SET comment_text = 'Closing session' WHERE comment_id = 37;
UPDATE task_comments SET comment_text = 'Final check' WHERE comment_id = 38;
UPDATE task_comments SET comment_text = 'Everything updated' WHERE comment_id = 39;
UPDATE task_comments SET comment_text = 'Ready to commit' WHERE comment_id = 40;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 4;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 5;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 3;