DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL UNIQUE,
    head_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
ALTER TABLE departments ADD CONSTRAINT fk_head FOREIGN KEY (head_id) REFERENCES users(id);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'open',
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_attachments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    file_name TEXT,
    file_path TEXT,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO projects (title, description, department_id) VALUES ('Alpha Project', 'Main product launch', 1);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup DB', 'in-progress');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Configure CI', 'pending');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration done');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Waiting for resources');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (1, 'schema.pdf', '/docs/schema.pdf');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (2, 'notes.txt', '/docs/notes.txt');
INSERT INTO users (username, email, department_id) VALUES ('dev_one', 'd1@corp.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dev_two', 'd2@corp.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('mkt_lead', 'mkt@corp.com', 2);
INSERT INTO projects (title, description, department_id) VALUES ('Campaign X', 'Summer release', 2);
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Design Banners', 'open');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Social Media Ads', 'open');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Looking good');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (3, 'design_v1.png', '/media/design_v1.png');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 4, 'Lead');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Pending approval');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'DB looks solid');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'CI build started');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Brand guidelines updated');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Budget approved');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'Developer');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (4, 'metrics.csv', '/data/metrics.csv');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (1, 'env_config.yml', '/config/env.yml');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (2, 'jenkinsfile', '/dev/jenkins');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (3, 'logo.svg', '/media/logo.svg');
INSERT INTO task_attachments (task_id, file_name, file_path) VALUES (4, 'strategy.pdf', '/docs/strategy.pdf');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'All tests passed');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Jenkinsfile deployed');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'SVG is ready');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Proceeding with phase 2');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Closing task 1');
UPDATE tasks SET status = 'completed' WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE id = 1;
UPDATE departments SET budget = budget + 5000.00 WHERE id = 1;