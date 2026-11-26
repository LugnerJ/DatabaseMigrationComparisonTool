DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS developer;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'user'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON tasks TO developer;
GRANT INSERT, UPDATE ON task_comments TO developer;
INSERT INTO users (username, email, full_name, role) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 'admin');
INSERT INTO users (username, email, full_name, role) VALUES ('pm_user', 'pm@corp.com', 'Project Manager', 'manager');
INSERT INTO projects (name, description, budget, manager_id) VALUES ('Alpha', 'Initial build', 50000.00, 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema design', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data migration', 3, 15);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial task');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@corp.com', 'Dev User');
INSERT INTO users (username, email, full_name) VALUES ('dev_two', 'dev2@corp.com', 'Dev User 2');
INSERT INTO projects (name, description, budget) VALUES ('Beta', 'Secondary phase', 75000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'API Integration', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Discussing API');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Second comment on API');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 4, 'Feedback received');
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 4);
UPDATE users SET is_active = FALSE WHERE id = 1;
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE tasks SET is_completed = TRUE WHERE id = 1;
UPDATE tasks SET priority = 5 WHERE title LIKE 'Schema%';
UPDATE projects SET budget = budget + 1000 WHERE name = 'Alpha';
ALTER TABLE users RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN version TO revision;
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Finalizing migration');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Review pending');
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP WHERE project_id = 2;
INSERT INTO users (username, email, full_name) VALUES ('tester', 'test@corp.com', 'QA Tester');
INSERT INTO projects (name, description, budget) VALUES ('Gamma', 'Quality Assurance', 10000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Run Unit Tests', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Regression testing', 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 5);
UPDATE users SET role = 'tester' WHERE username = 'tester';
UPDATE projects SET status = 'in-progress' WHERE id = 3;
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 5, 'Tests passed');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Bugs found');
UPDATE tasks SET priority = 1 WHERE id = 5;
UPDATE projects SET description = 'Quality Assurance phase 1' WHERE id = 3;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
UPDATE tasks SET category = 'backend' WHERE title LIKE '%DB%';
UPDATE tasks SET category = 'frontend' WHERE title LIKE '%API%';
UPDATE tasks SET category = 'qa' WHERE project_id = 3;
INSERT INTO users (username, email, full_name) VALUES ('intern', 'int@corp.com', 'Junior Intern');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 6);
UPDATE users SET bio = 'Passionate developer' WHERE username = 'dev_one';
UPDATE users SET bio = 'Senior developer' WHERE username = 'dev_two';
UPDATE users SET bio = 'QA Specialist' WHERE username = 'tester';
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
UPDATE projects SET internal_code = 'A-01' WHERE id = 1;
UPDATE projects SET internal_code = 'B-01' WHERE id = 2;
UPDATE projects SET internal_code = 'G-01' WHERE id = 3;
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 6, 'First day comment');
DELETE FROM task_comments WHERE content = 'Initial task';
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET status = 'archived' WHERE id = 2;
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Documentation', 3);
UPDATE tasks SET category = 'docs' WHERE title = 'Documentation';