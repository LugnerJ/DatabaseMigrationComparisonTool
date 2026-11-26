DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    changed_by INT REFERENCES users(user_id),
    change_description TEXT,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_history TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_id INT;

ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);

ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_ref VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN mood_indicator VARCHAR(20);

ALTER TABLE task_history ADD COLUMN old_value TEXT;
ALTER TABLE task_history ADD COLUMN new_value TEXT;
ALTER TABLE task_history ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN system_log_id VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);

INSERT INTO users (username, email, full_name, department) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha Project', 'Active', 1);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Initial Setup', 1, 10);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Starting the implementation.');
INSERT INTO task_history (task_id, change_description) VALUES (1, 'Task created by system.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');

UPDATE users SET department = 'Development' WHERE username = 'admin';
UPDATE projects SET status = 'In Progress' WHERE project_name = 'Alpha Project';
UPDATE tasks SET actual_hours = 2 WHERE task_id = 1;
UPDATE task_comments SET mood_indicator = 'Positive' WHERE comment_id = 1;
UPDATE task_history SET is_automated = TRUE WHERE history_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 1;

DELETE FROM task_comments WHERE comment_id = 999999;
DELETE FROM task_history WHERE history_id = 999999;
DELETE FROM project_assignments WHERE assignment_id = 999999;

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM task_comments;
SELECT * FROM task_history;
SELECT * FROM project_assignments;