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
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path TEXT NOT NULL,
    file_type VARCHAR(50),
    uploaded_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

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
GRANT SELECT ON users TO developer_user;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@example.com', 'John Developer');

INSERT INTO projects (owner_id, project_name, description, budget, status) VALUES (1, 'Alpha Project', 'Initial development phase', 50000.00, 'active');
INSERT INTO projects (owner_id, project_name, description, budget, status) VALUES (1, 'Beta Project', 'Research and design', 75000.00, 'planned');

INSERT INTO tasks (project_id, assigned_to, title, task_details, priority) VALUES (1, 2, 'Setup environment', 'Install necessary tools', 3);
INSERT INTO tasks (project_id, assigned_to, title, task_details, priority) VALUES (1, 2, 'Database migration', 'Implement initial schema', 2);
INSERT INTO tasks (project_id, assigned_to, title, task_details, priority) VALUES (2, 2, 'Market research', 'Competitor analysis', 1);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Starting on the development environment setup today.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Progressing well, environment ready by EOD.');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Consultant');

ALTER TABLE task_attachments ADD COLUMN file_size_kb INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_projects_owner ON projects(owner_id);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

UPDATE users SET department = 'IT' WHERE username = 'admin_user';
UPDATE users SET department = 'Engineering' WHERE username = 'dev_one';

INSERT INTO task_attachments (task_id, file_path, file_type, file_size_kb) VALUES (1, '/docs/config.pdf', 'pdf', 120);
INSERT INTO task_attachments (task_id, file_path, file_type, file_size_kb) VALUES (2, '/docs/schema.sql', 'sql', 45);

ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP;

UPDATE tasks SET estimated_hours = 8 WHERE title = 'Setup environment';
UPDATE tasks SET estimated_hours = 16 WHERE title = 'Database migration';
UPDATE tasks SET actual_hours = 4 WHERE title = 'Setup environment';

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferences TEXT;

INSERT INTO task_comments (task_id, user_id, comment_body, is_pinned) VALUES (1, 1, 'Urgent: please focus on the database setup.', TRUE);

ALTER TABLE tasks ADD COLUMN last_modified TIMESTAMP WITHOUT TIME ZONE;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_user;