DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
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
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_lead', 'dev@example.com');
INSERT INTO projects (name, budget, start_date, status) VALUES ('Database Migration', 50000.00, '2023-01-01', 'active');
INSERT INTO projects (name, budget, start_date, status) VALUES ('Cloud Infra', 75000.00, '2023-06-01', 'planning');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Schema Design', 'Normalize the tables', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'User Migration', 'Move data to new tables', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Load Balancing', 'Configure Nginx', 1);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Migration script ready for review');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (2, 2, 'Senior Dev');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
INSERT INTO users (username, email) VALUES ('tester_one', 'test1@example.com');
INSERT INTO users (username, email) VALUES ('tester_two', 'test2@example.com');
INSERT INTO users (username, email) VALUES ('tester_three', 'test3@example.com');
INSERT INTO users (username, email) VALUES ('tester_four', 'test4@example.com');
INSERT INTO users (username, email) VALUES ('tester_five', 'test5@example.com');
INSERT INTO projects (name, budget, status) VALUES ('Legacy Cleanup', 1000.00, 'pending');
INSERT INTO projects (name, budget, status) VALUES ('Refactoring', 2000.00, 'pending');
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Delete redundant records', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Fix code debt', 2);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'Cleaning up');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 4, 'Refactoring phase one');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (3, 3, 'QA');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (4, 4, 'Dev');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (5, 1, 'Support');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (6, 2, 'Support');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (7, 3, 'Support');
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE tasks SET priority = 5 WHERE project_id = 2;
UPDATE users SET active = FALSE WHERE username = 'tester_five';
UPDATE task_comments SET visibility = 'private' WHERE comment_id = 1;
UPDATE projects SET budget = 60000.00 WHERE name = 'Database Migration';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Schema Design';
UPDATE tasks SET estimated_hours = 20 WHERE title = 'User Migration';
UPDATE tasks SET estimated_hours = 15 WHERE title = 'Load Balancing';
UPDATE tasks SET estimated_hours = 10 WHERE title = 'Delete redundant records';
UPDATE tasks SET estimated_hours = 50 WHERE title = 'Fix code debt';
INSERT INTO users (username, email) VALUES ('manager_a', 'mgr_a@corp.com');
INSERT INTO users (username, email) VALUES ('manager_b', 'mgr_b@corp.com');
INSERT INTO users (username, email) VALUES ('dev_a', 'dev_a@corp.com');
INSERT INTO users (username, email) VALUES ('dev_b', 'dev_b@corp.com');
INSERT INTO users (username, email) VALUES ('dev_c', 'dev_c@corp.com');
INSERT INTO projects (name, budget, status) VALUES ('Reporting Module', 12000.00, 'in-progress');
INSERT INTO projects (name, budget, status) VALUES ('Auth Service', 35000.00, 'in-progress');
INSERT INTO tasks (project_id, title, priority) VALUES (5, 'Create PDF export', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (6, 'OAuth Integration', 1);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (5, 8, 'PDF library selected');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (6, 9, 'JWT configured');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (8, 5, 'Manager');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (9, 6, 'Manager');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (10, 5, 'Developer');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (11, 6, 'Developer');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (12, 6, 'Developer');
UPDATE tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE project_id = 5;
UPDATE tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '14 days' WHERE project_id = 6;
UPDATE projects SET version_number = 2 WHERE name = 'Database Migration';
UPDATE projects SET version_number = 2 WHERE name = 'Cloud Infra';
INSERT INTO users (username, email) VALUES ('hr_user', 'hr@corp.com');
INSERT INTO users (username, email) VALUES ('finance_user', 'finance@corp.com');
INSERT INTO users (username, email) VALUES ('it_support', 'it@corp.com');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'hr_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'finance_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'it_support';
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
GRANT SELECT ON projects TO project_manager;
GRANT SELECT ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager