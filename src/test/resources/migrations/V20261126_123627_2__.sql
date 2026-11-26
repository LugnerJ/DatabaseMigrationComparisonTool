DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    commented_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES tasks(task_id),
    hours_allocated INTEGER,
    start_time TIMESTAMP WITHOUT TIME ZONE,
    end_time TIMESTAMP WITHOUT TIME ZONE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Admin');
INSERT INTO projects (project_name, description, budget, created_by) VALUES ('Database Migration', 'Migrating legacy schema', 50000.00, 1);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Initial Schema Creation', 5, 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the core tables.');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN milestone_name VARCHAR(100);

INSERT INTO users (username, email, full_name) VALUES ('pm_one', 'pm1@example.com', 'PM One');
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@example.com', 'Dev One');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');

INSERT INTO tasks (project_id, assigned_to, title, priority, status, complexity_score) VALUES (1, 3, 'Backend Setup', 3, 'todo', 8);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Setup environment requested.');
INSERT INTO project_assignments (project_id, task_id, hours_allocated, milestone_name) VALUES (1, 2, 40, 'Phase One');

INSERT INTO users (username, email, full_name) VALUES ('dev_two', 'dev2@example.com', 'Dev Two');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Junior Developer');
INSERT INTO tasks (project_id, assigned_to, title, priority, status, complexity_score) VALUES (1, 4, 'Documentation', 1, 'todo', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 4, 'Will start docs later.');
INSERT INTO project_assignments (project_id, task_id, hours_allocated, milestone_name) VALUES (1, 3, 10, 'Phase Two');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_name = 'Database Migration';
UPDATE tasks SET status = 'completed' WHERE title = 'Initial Schema Creation';
UPDATE task_comments SET is_edited = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET milestone_name = 'Kickoff' WHERE assignment_id = 1;

INSERT INTO users (username, email, full_name) VALUES ('tester_one', 'test1@example.com', 'QA Tester');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'QA');
INSERT INTO tasks (project_id, title, priority, status, complexity_score) VALUES (1, 'Regression Testing', 4, 'todo', 5);
INSERT INTO project_assignments (project_id, task_id, hours_allocated, milestone_name) VALUES (1, 4, 20, 'Phase Three');

UPDATE tasks SET complexity_score = complexity_score + 1 WHERE status = 'todo';
UPDATE projects SET budget = budget * 1.1 WHERE project_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'dev_two';
UPDATE task_comments SET comment_text = 'Updated notes' WHERE comment_id = 2;
UPDATE project_assignments SET hours_allocated = 50 WHERE assignment_id = 1;

INSERT INTO users (username, email, full_name) VALUES ('dev_three', 'dev3@example.com', 'Senior Dev');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Lead Developer');
INSERT INTO tasks (project_id, assigned_to, title, priority, status, complexity_score) VALUES (1, 6, 'Security Audit', 5, 'todo', 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 6, 'Reviewing security layers.');
INSERT INTO project_assignments (project_id, task_id, hours_allocated, milestone_name) VALUES (1, 4, 30, 'Final Audit');

UPDATE tasks SET priority = 2 WHERE title = 'Documentation';
UPDATE projects SET status = 'in_review' WHERE project_id = 1;
UPDATE users SET full_name = 'System Administrator' WHERE username = 'admin_user';
UPDATE task_comments SET comment_text = 'Security audit started' WHERE comment_id = 4;
UPDATE project_assignments SET hours_allocated = 60 WHERE assignment_id = 3;

INSERT INTO users (username, email, full_name) VALUES ('external_user', 'ext@example.com', 'External Auditor');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 7, 'Auditor');
INSERT INTO tasks (project_id, title, priority, status, complexity_score) VALUES (1, 'Compliance Check', 5, 'todo', 7);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 7, 'Checking compliance.');
INSERT INTO project_assignments (project_id, task_id, hours_allocated, milestone_name) VALUES (1, 5, 15, 'Audit Prep');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE projects SET budget = 60000.00 WHERE project_id = 1;
UPDATE tasks SET status = 'in_progress' WHERE title = 'Backend Setup';
UPDATE task_comments SET is_edited = TRUE WHERE comment_id = 5;
UPDATE project_assignments SET milestone_name = 'Full Audit' WHERE assignment_id = 4;

INSERT INTO users (username, email, full_name) VALUES ('intern_one', 'int@example.com', 'Intern');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 8, 'Intern');
INSERT INTO tasks (project_id, title, priority, status, complexity_score) VALUES (1, 'Data Backup', 2, 'todo', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 8, 'Backing up data.');
INSERT INTO project_assignments (project_id, task_id, hours_allocated, milestone_name) VALUES (1, 6, 5, 'Maintenance');

UPDATE users SET is_active = TRUE WHERE username = 'dev_two';
UPDATE projects SET description = 'Main migration of the database' WHERE project_id = 1;
UPDATE tasks SET priority = 4 WHERE title = 'Security Audit';
UPDATE task_comments SET comment_text = 'Backup completed' WHERE comment_id = 6;
UPDATE project_assignments SET hours_allocated = 8 WHERE assignment_id = 5;

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM project_assignments;
SELECT * FROM task_comments;
SELECT * FROM project_members;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_time_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN severity VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email, full_name) VALUES ('pm_two', 'pm2@example.com', 'PM Two');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 9, 'Manager');
INSERT INTO tasks (project_id, title, priority, status, estimated_time_hours) VALUES (1, 'Final Review', 5, 'todo', 20);
INSERT INTO task_comments (task_id, user_id, comment_text, severity) VALUES (7, 9, 'Final stage review.', 'low');
INSERT INTO project_assignments (project_id, task_id, hours_allocated, milestone_name) VALUES (1, 7, 20, 'Final');

UPDATE users SET bio = 'Super admin' WHERE username = 'admin_user';
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE tasks SET estimated_time_hours = 15 WHERE title = 'Data Backup';
UPDATE task_comments SET severity = 'high' WHERE comment_id = 4;
UPDATE project_assignments SET is_billable = FALSE WHERE assignment_id = 5;

INSERT INTO users (username, email, full_name) VALUES ('lead_dev', 'ld@example.com', 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 10, 'Lead');
INSERT INTO tasks (project_id, title, priority, status, estimated_time_hours) VALUES (1, 'Cleanup', 1, 'todo', 5);
INSERT INTO task_comments (task_id, user_id, comment_text, severity) VALUES (8, 10, 'Cleanup task.', 'medium');
INSERT INTO project_assignments (project_id, task_id, hours_allocated, milestone_name) VALUES (1, 8, 5, 'Clean');

UPDATE users SET bio = 'Senior developer' WHERE username = 'dev_three';
UPDATE projects SET priority_level = 2 WHERE project_id = 1;
UPDATE tasks SET estimated_time_hours = 2 WHERE title = 'Documentation';
UPDATE task_comments SET severity = 'medium' WHERE comment_id = 5;
UPDATE project_assignments SET is_billable = TRUE WHERE assignment_id = 6;

SELECT * FROM users WHERE is_active = TRUE;
SELECT * FROM projects WHERE budget > 10000;
SELECT * FROM tasks WHERE status = 'todo';
SELECT * FROM task_comments WHERE severity = 'high';
SELECT * FROM project_assignments WHERE hours_allocated > 10;