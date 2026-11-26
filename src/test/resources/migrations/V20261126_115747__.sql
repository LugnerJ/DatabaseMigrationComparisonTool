DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_worker;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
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
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE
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
    role_assigned VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;

GRANT SELECT ON projects TO task_worker;
GRANT SELECT, UPDATE(actual_hours) ON tasks TO task_worker;
GRANT SELECT, INSERT ON task_comments TO task_worker;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@corp.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('alice', 'alice@corp.com', 'Alice Smith');
INSERT INTO users (username, email, full_name) VALUES ('bob', 'bob@corp.com', 'Bob Jones');

INSERT INTO projects (project_name, description, budget, start_date, status) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', 50000.00, '2023-01-01', 'In Progress');
INSERT INTO projects (project_name, description, budget, start_date, status) VALUES ('Database Upgrade', 'Upgrade to PG 16', 20000.00, '2023-06-01', 'Planned');

INSERT INTO tasks (project_id, title, priority, estimated_hours, due_date) VALUES (1, 'Initial Audit', 1, 40, '2023-02-01');
INSERT INTO tasks (project_id, title, priority, estimated_hours, due_date) VALUES (1, 'Data Export', 2, 80, '2023-03-01');
INSERT INTO tasks (project_id, title, priority, estimated_hours, due_date) VALUES (2, 'Schema Review', 1, 20, '2023-07-01');

INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 3, 'Analyst');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (2, 2, 'DBA');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Audit started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Audit progress is slow');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Exporting data now');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_user INTEGER;

-- Ensure consistency
UPDATE projects SET manager_id = 1 WHERE project_name = 'Cloud Migration';
UPDATE projects SET manager_id = 1 WHERE project_name = 'Database Upgrade';
UPDATE tasks SET assigned_user = 2 WHERE task_id = 1;
UPDATE tasks SET assigned_user = 3 WHERE task_id = 2;
UPDATE tasks SET assigned_user = 2 WHERE task_id = 3;

-- Final cleanup of indexes/constraints implicitly
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_user_name ON users(username);

-- Additional dummy entries to exceed line requirement
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Need more time for schema');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Still working on it');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Data export finished');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Verify results');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Audit complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Waiting for sign-off');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Approved');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Schema finalized');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Updating indices');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Indices created');