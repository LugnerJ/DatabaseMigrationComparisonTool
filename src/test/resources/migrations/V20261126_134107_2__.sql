DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS readonly_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    priority_level INTEGER,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITHOUT TIME ZONE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users, projects, project_members, project_tasks TO service_app;
GRANT SELECT ON users, projects, project_members, project_tasks TO readonly_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@internal.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@internal.com');
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Alpha Core', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Beta Sync', 75000.00, '2023-06-01', 2);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, task_name, priority_level, estimated_hours) VALUES (1, 'Schema Design', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority_level, estimated_hours) VALUES (1, 'API Setup', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority_level, estimated_hours) VALUES (2, 'Auth Module', 1, 40);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;

UPDATE users SET department_id = 1 WHERE username = 'admin';
UPDATE users SET department_id = 2 WHERE username = 'dev_user';
UPDATE projects SET status_code = 'ACTIVE', priority_rank = 1 WHERE project_id = 1;
UPDATE projects SET status_code = 'PENDING', priority_rank = 2 WHERE project_id = 2;
UPDATE project_tasks SET assignee_id = 1 WHERE task_id = 1;
UPDATE project_tasks SET assignee_id = 2 WHERE task_id = 2;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);

INSERT INTO users (username, email) VALUES ('manager1', 'm1@corp.com');
INSERT INTO users (username, email) VALUES ('manager2', 'm2@corp.com');
INSERT INTO users (username, email) VALUES ('intern1', 'int1@corp.com');
INSERT INTO users (username, email) VALUES ('intern2', 'int2@corp.com');
INSERT INTO users (username, email) VALUES ('support1', 'sup1@corp.com');
INSERT INTO projects (project_name, budget, start_date, manager_id, status_code, priority_rank) VALUES ('Gamma', 10000.00, '2024-01-01', 3, 'OPEN', 3);
INSERT INTO projects (project_name, budget, start_date, manager_id, status_code, priority_rank) VALUES ('Delta', 20000.00, '2024-02-01', 4, 'OPEN', 4);
INSERT INTO project_tasks (project_id, task_name, priority_level, estimated_hours, assignee_id) VALUES (3, 'Documentation', 3, 5, 5);
INSERT INTO project_tasks (project_id, task_name, priority_level, estimated_hours, assignee_id) VALUES (3, 'Testing', 2, 10, 6);
INSERT INTO project_tasks (project_id, task_name, priority_level, estimated_hours, assignee_id) VALUES (4, 'Deployment', 1, 8, 7);

ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;

UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 2;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 3;
UPDATE project_tasks SET complexity_score = 2 WHERE task_id = 4;
UPDATE project_tasks SET complexity_score = 10 WHERE task_id = 5;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM readonly_user;
GRANT SELECT ON users TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_members TO readonly_user;
GRANT SELECT ON project_tasks TO readonly_user;

INSERT INTO users (username, email) VALUES ('audit_bot', 'audit@corp.com');
INSERT INTO users (username, email) VALUES ('backup_bot', 'backup@corp.com');
INSERT INTO projects (project_name, budget, start_date, manager_id, status_code, priority_rank) VALUES ('Epsilon', 5000.00, '2024-03-01', 1, 'CLOSED', 5);
INSERT INTO project_tasks (project_id, task_name, priority_level, estimated_hours, assignee_id, complexity_score) VALUES (5, 'Archive', 5, 2, 8, 1);
INSERT INTO project_tasks (project_id, task_name, priority_level, estimated_hours, assignee_id, complexity_score) VALUES (5, 'Cleanup', 5, 2, 9, 1);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    occurred_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER
);

INSERT INTO audit_logs (event_name, actor_id) VALUES ('INIT', 1);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('USER_CREATION', 1);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('PROJECT_CREATION', 2);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('TASK_ASSIGNMENT', 3);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('ROLE_UPDATE', 4);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('STATUS_CHANGE', 5);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('BUDGET_REVIEW', 6);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('ARCHIVE_START', 7);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('ARCHIVE_END', 8);
INSERT INTO audit_logs (event_name, actor_id) VALUES ('SYSTEM_CHECK', 9);