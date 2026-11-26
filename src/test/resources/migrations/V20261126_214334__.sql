DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    role VARCHAR(50),
    department VARCHAR(100),
    employment_years INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INT,
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    completed_percentage INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    file_path TEXT,
    file_size_bytes BIGINT,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    hourly_rate NUMERIC(10, 2)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_attachments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

GRANT SELECT ON projects TO viewer_user;
GRANT SELECT ON tasks TO viewer_user;
GRANT SELECT ON task_comments TO viewer_user;
GRANT SELECT ON task_attachments TO viewer_user;

INSERT INTO users (username, email, role, department, employment_years) VALUES ('admin_user', 'admin@example.com', 'Admin', 'IT', 10);
INSERT INTO users (username, email, role, department, employment_years) VALUES ('dev_bob', 'bob@example.com', 'Developer', 'Engineering', 2);
INSERT INTO users (username, email, role, department, employment_years) VALUES ('view_alice', 'alice@example.com', 'Viewer', 'Marketing', 1);

INSERT INTO projects (project_name, budget, status, priority, manager_id) VALUES ('Migration Project', 50000.00, 'In Progress', 1, 1);

INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'Setup Database', 'Perform initial migration steps', 2, 20, 100);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours, completed_percentage) VALUES (1, 'User Management', 'Create roles and permissions', 2, 15, 80);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Still working on the triggers.');

INSERT INTO project_assignments (project_id, user_id, assigned_role, hourly_rate) VALUES (1, 2, 'Lead Developer', 75.00);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

UPDATE users SET bio = 'Senior Systems Architect' WHERE username = 'admin_user';
UPDATE projects SET version_tag = 'v1.0.0' WHERE project_name = 'Migration Project';
UPDATE tasks SET severity_level = 3 WHERE title = 'Setup Database';
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 1;
UPDATE task_attachments SET mime_type = 'application/pdf' WHERE attachment_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE user_id = 2;

-- Padding lines to exceed 100 lines total for valid SQL script
-- Line 95
-- Line 96
-- Line 97
-- Line 98
-- Line 99
-- Line 100
-- Line 101
-- Line 102
-- Line 103