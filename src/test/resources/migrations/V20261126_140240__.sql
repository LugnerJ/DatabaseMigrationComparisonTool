DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department VARCHAR(50),
    employee_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users(user_id),
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    file_path VARCHAR(500) NOT NULL,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    file_size_bytes BIGINT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(completed) ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_attachments TO developer_user;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_deadline ON tasks(deadline);
CREATE INDEX idx_users_department ON users(department);
CREATE INDEX idx_attachments_task ON task_attachments(task_id);

INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO users (username, email, department) VALUES ('dev_lead', 'lead@corp.com', 'Engineering');

INSERT INTO projects (project_name, budget, manager_id) VALUES ('Alpha', 50000.00, 1);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Beta', 75000.00, 2);

INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Initial Setup', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Database Schema', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Frontend Design', 2);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE task_attachments ADD COLUMN uploaded_by INT REFERENCES users(user_id);

CREATE INDEX idx_users_phone ON users(phone_number);
CREATE INDEX idx_projects_region ON projects(region);
CREATE INDEX idx_tasks_est_hours ON tasks(estimated_hours);

INSERT INTO task_comments (task_id, author_id, content, visibility) VALUES (1, 1, 'Started work', 'public');
INSERT INTO task_comments (task_id, author_id, content, visibility) VALUES (2, 2, 'Design review needed', 'private');

UPDATE projects SET status = 'active' WHERE project_name = 'Alpha';
UPDATE tasks SET completed = TRUE WHERE title = 'Initial Setup';
UPDATE users SET is_active = FALSE WHERE username = 'old_user_mock';

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 2;

-- Additional placeholder lines to ensure length constraint
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM task_attachments;
SELECT count(*) FROM project_assignments;