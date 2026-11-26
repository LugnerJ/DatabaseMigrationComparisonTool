DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    role_level INT,
    last_login TIMESTAMP,
    preferences_theme VARCHAR(50),
    language_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INT REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INT,
    description TEXT,
    is_public BOOLEAN
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    joined_at TIMESTAMP,
    role VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_name VARCHAR(255),
    task_details TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    created_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    member_id INT REFERENCES project_members(member_id),
    assigned_at TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT ON task_comments TO project_manager_user;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;

INSERT INTO users (user_id, username, email, created_at) VALUES (1, 'admin', 'admin@system.com', CURRENT_TIMESTAMP);
INSERT INTO users (user_id, username, email, created_at) VALUES (2, 'dev_lead', 'lead@system.com', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (101, 'Alpha Migration', 1);
INSERT INTO tasks (task_id, project_id, task_name, created_at) VALUES (5001, 101, 'Setup Schema', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text, created_at) VALUES (9001, 5001, 2, 'Initial commit of the database schema', CURRENT_TIMESTAMP);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO users (user_id, username, email, created_at) VALUES (3, 'tester', 'tester@system.com', CURRENT_TIMESTAMP);
INSERT INTO project_members (member_id, project_id, user_id, joined_at) VALUES (1, 101, 3, CURRENT_TIMESTAMP);

UPDATE tasks SET completed = TRUE WHERE task_id = 5001;
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 101;

DELETE FROM task_comments WHERE comment_id = 9001 AND is_flagged = TRUE;

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;