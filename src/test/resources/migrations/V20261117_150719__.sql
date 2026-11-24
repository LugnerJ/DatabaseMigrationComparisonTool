DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority_rank INTEGER,
    estimated_hours INTEGER,
    status_code VARCHAR(20) DEFAULT 'OPEN'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN is_internal_only BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, budget) VALUES ('Alpha Phase', 50000.00);
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Initial Setup');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Database Schema');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'API Documentation');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Authentication Logic');
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Testing Phase');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Starting setup');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Manager');
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('dev3', 'dev3@corp.com');
INSERT INTO users (username, email) VALUES ('dev4', 'dev4@corp.com');
INSERT INTO users (username, email) VALUES ('manager1', 'mgr1@corp.com');
INSERT INTO projects (project_name, budget) VALUES ('Beta Phase', 75000.00);
INSERT INTO projects (project_name, budget) VALUES ('Gamma Phase', 120000.00);
INSERT INTO projects (project_name, budget) VALUES ('Delta Phase', 90000.00);
INSERT INTO projects (project_name, budget) VALUES ('Epsilon Phase', 45000.00);
UPDATE users SET is_active = TRUE WHERE username = 'admin';
UPDATE tasks SET status_code = 'IN_PROGRESS' WHERE task_id = 1;
UPDATE projects SET department_code = 'ENG' WHERE project_id = 1;
UPDATE project_assignments SET is_lead = TRUE WHERE user_id = 1;
UPDATE tasks SET complexity_level = 5 WHERE task_id = 2;
UPDATE tasks SET completion_percentage = 100 WHERE task_id = 1;
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET city = 'New York' WHERE user_id = 1;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;
UPDATE projects SET milestone_count = 3 WHERE project_id = 1;
UPDATE tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE task_id = 3;
UPDATE tasks SET assigned_user_id = 2 WHERE task_id = 3;
UPDATE project_assignments SET hourly_rate_override = 150.00 WHERE assignment_id = 1;
UPDATE task_comments SET is_internal_only = TRUE WHERE comment_id = 1;
UPDATE users SET country = 'USA' WHERE user_id = 1;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 2;