DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_status_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO users (username, email, role_name) VALUES ('admin', 'admin@corp.com', 'SUPERUSER');
INSERT INTO users (username, email, role_name) VALUES ('dev_lead', 'dev@corp.com', 'MANAGER');
INSERT INTO users (username, email, role_name) VALUES ('guest', 'guest@corp.com', 'VIEWER');

INSERT INTO projects (project_name, budget, start_date, end_date, owner_id) 
VALUES ('Apollo', 150000.00, '2023-01-01', '2024-01-01', 1);

INSERT INTO tasks (project_id, task_title, description, priority)
VALUES (1, 'Initialize Database', 'Setup schemas and migrations', 5);

INSERT INTO task_comments (task_id, user_id, comment_body)
VALUES (1, 2, 'Initial commit of the database architecture');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by)
VALUES ('INSERT', 'projects', 1, 'admin');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';

INSERT INTO users (username, email, role_name) VALUES ('tester', 'test@corp.com', 'QA');
INSERT INTO users (username, email, role_name) VALUES ('dev1', 'dev1@corp.com', 'DEV');
INSERT INTO users (username, email, role_name) VALUES ('dev2', 'dev2@corp.com', 'DEV');
INSERT INTO users (username, email, role_name) VALUES ('dev3', 'dev3@corp.com', 'DEV');

INSERT INTO projects (project_name, budget, start_date, end_date, owner_id) 
VALUES ('Hermes', 80000.00, '2023-06-01', '2025-01-01', 2);

INSERT INTO tasks (project_id, task_title, description, priority)
VALUES (2, 'API Integration', 'Connect to external services', 3);

INSERT INTO task_status_history (task_id, old_status, new_status)
VALUES (1, 'TODO', 'IN_PROGRESS');

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by)
VALUES ('UPDATE', 'tasks', 1, 'dev_lead');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);

UPDATE users SET department = 'IT' WHERE role_name = 'DEV';
UPDATE projects SET is_archived = FALSE WHERE budget > 10000;
UPDATE tasks SET tags = 'core,system' WHERE task_title = 'Initialize Database';

INSERT INTO project_assignments (project_id, user_id) VALUES (2, 4);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 5);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 6);

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by)
VALUES ('INSERT', 'project_assignments', 2, 'admin');

INSERT INTO task_comments (task_id, user_id, comment_body)
VALUES (1, 3, 'Looks good so far');

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by)
VALUES ('INSERT', 'task_comments', 2, 'guest');