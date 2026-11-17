DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    status VARCHAR(50),
    assigned_to INT REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    changed_by INT REFERENCES users(user_id),
    change_details TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assigned_role VARCHAR(100)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@example.com', 'admin');
INSERT INTO projects (project_name, budget) VALUES ('Alpha Project', 100000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'Pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the project infrastructure');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN profile_bio TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE tasks ADD COLUMN due_date DATE;

INSERT INTO users (username, email, role) VALUES ('dev1', 'dev1@example.com', 'developer');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 2, 'Backend Developer');

UPDATE tasks SET status = 'In Progress' WHERE title = 'Initial Setup';
UPDATE projects SET budget = 120000.00 WHERE project_name = 'Alpha Project';

INSERT INTO task_history (task_id, changed_by, change_details) VALUES (1, 1, 'Task status changed to In Progress');

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Backend environment configured.');

ALTER TABLE task_history ADD COLUMN severity_level VARCHAR(10);
UPDATE task_history SET severity_level = 'low';

INSERT INTO users (username, email, role) VALUES ('qa_tester', 'qa@example.com', 'tester');
INSERT INTO project_assignments (project_id, user_id, assigned_role) VALUES (1, 3, 'QA Engineer');

INSERT INTO tasks (project_id, title, status, due_date) VALUES (1, 'Security Review', 'Pending', '2024-12-31');

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
UPDATE projects SET client_name = 'Global Tech Inc' WHERE project_name = 'Alpha Project';

INSERT INTO task_history (task_id, changed_by, change_details, severity_level) VALUES (2, 1, 'Created security review task', 'high');

COMMIT;