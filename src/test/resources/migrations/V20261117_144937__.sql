DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS app_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50) DEFAULT 'worker'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON users TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO worker_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO worker_role;
GRANT SELECT ON project_assignments TO worker_role;
GRANT manager_role TO app_user;
INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Alpha', 'Core System Migration', 50000.00, 'in_progress');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Beta', 'UI Refresh', 25000.00, 'planned');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Gamma', 'Data Warehouse', 75000.00, 'planned');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Delta', 'Security Audit', 10000.00, 'active');
INSERT INTO project_tasks (task_title, project_id, priority) VALUES ('Setup Server', 1, 1);
INSERT INTO project_tasks (task_title, project_id, priority) VALUES ('Configure DB', 1, 2);
INSERT INTO project_tasks (task_title, project_id, priority) VALUES ('Design Mockups', 2, 1);
INSERT INTO project_tasks (task_title, project_id, priority) VALUES ('Write Documentation', 1, 3);
INSERT INTO project_tasks (task_title, project_id, priority) VALUES ('Clean Legacy Logs', 4, 1);
UPDATE projects SET status = 'active' WHERE project_name = 'Alpha';
UPDATE project_tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE project_id = 2;
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 1, 'Schema design finalized.');
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
UPDATE projects SET priority_level = 1 WHERE status = 'active';
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE completed = FALSE;
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;
SELECT now();
SELECT current_user;
SELECT version();
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01);
SELECT pg_sleep(0.01)