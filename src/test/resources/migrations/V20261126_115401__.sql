DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS developer_role_user;
DROP USER IF EXISTS viewer_role_user;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_by INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500) NOT NULL,
    task_details TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users_app(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE USER developer_role_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_role_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO developer_role_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO developer_role_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO developer_role_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO developer_role_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO developer_role_user;

GRANT SELECT ON users_app TO viewer_role_user;
GRANT SELECT ON projects TO viewer_role_user;
GRANT SELECT ON tasks TO viewer_role_user;
GRANT SELECT ON task_comments TO viewer_role_user;
GRANT SELECT ON project_assignments TO viewer_role_user;

INSERT INTO users_app (username, email, access_level) VALUES ('admin_user', 'admin@example.com', 10);
INSERT INTO projects (project_name, description, budget, status, created_by) VALUES ('System Migration', 'Phase 1 migration', 50000.00, 'in-progress', 1);
INSERT INTO tasks (project_id, task_title, priority, assigned_to) VALUES (1, 'Schema Design', 1, 1);
INSERT INTO project_assignments (project_id, user_id, role_description, assigned_date) VALUES (1, 1, 'Lead Architect', CURRENT_DATE);

ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;

INSERT INTO users_app (username, email, access_level, department) VALUES ('dev_one', 'dev1@example.com', 5, 'Backend');
INSERT INTO users_app (username, email, access_level, department) VALUES ('dev_two', 'dev2@example.com', 5, 'Frontend');

INSERT INTO projects (project_name, description, budget, status, created_by, priority_level) VALUES ('Mobile App', 'Cross-platform', 75000.00, 'planning', 1, 2);

INSERT INTO tasks (project_id, task_title, priority, assigned_to, complexity_score) VALUES (2, 'API Integration', 2, 2, 8);
INSERT INTO tasks (project_id, task_title, priority, assigned_to, complexity_score) VALUES (2, 'UI Components', 1, 3, 5);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Requirement defined');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Starting on endpoints');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Mockups ready');

INSERT INTO project_assignments (project_id, user_id, role_description, assigned_date) VALUES (2, 2, 'Backend Developer', CURRENT_DATE);
INSERT INTO project_assignments (project_id, user_id, role_description, assigned_date) VALUES (2, 3, 'Frontend Developer', CURRENT_DATE);

ALTER TABLE users_app ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE users_app ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO users_app (username, email, access_level, department, timezone) VALUES ('analyst_one', 'ana1@example.com', 3, 'Data', 'UTC');

INSERT INTO projects (project_name, description, budget, status, created_by, priority_level, client_name) VALUES ('Big Data ETL', 'Data pipeline', 120000.00, 'pending', 1, 1, 'Global Corp');

INSERT INTO tasks (project_id, task_title, priority, assigned_to, complexity_score, version_number) VALUES (3, 'Data Cleaning', 3, 4, 9, 'v1.0');

INSERT INTO task_comments (task_id, user_id, comment_text, ip_address) VALUES (4, 4, 'Cleaning process initiated', '192.168.1.1');

INSERT INTO project_assignments (project_id, user_id, role_description, assigned_date) VALUES (3, 4, 'Data Engineer', CURRENT_DATE);

ALTER TABLE users_app ADD COLUMN profile_bio TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);

-- Finalizing infrastructure state
SELECT count(*) FROM users_app;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;