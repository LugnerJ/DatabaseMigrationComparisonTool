DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_worker;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    deadline DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    status VARCHAR(20) DEFAULT 'open',
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    priority_score FLOAT
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    target_id INTEGER,
    performed_by INTEGER REFERENCES users(user_id),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_worker;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_worker;

INSERT INTO users (username, email) VALUES ('admin_root', 'admin@system.local');
INSERT INTO projects (name, description, owner_id) VALUES ('System Migration', 'Phase one migration', 1);
INSERT INTO tasks (project_id, title, priority_score) VALUES (1, 'Initialize Database', 9.5);
INSERT INTO tasks (project_id, title, priority_score) VALUES (1, 'Configure Roles', 8.2);
INSERT INTO tasks (project_id, title, priority_score) VALUES (1, 'Security Review', 9.9);
INSERT INTO tasks (project_id, title, priority_score) VALUES (1, 'Integration Tests', 7.4);
INSERT INTO tasks (project_id, title, priority_score) VALUES (1, 'Deployment Prep', 6.5);
INSERT INTO tasks (project_id, title, priority_score) VALUES (1, 'Final Cleanup', 5.0);
INSERT INTO task_assignments (task_id, user_id) SELECT task_id, 1 FROM tasks;
INSERT INTO audit_logs (action_type, target_table, performed_by) VALUES ('INIT', 'users', 1);
INSERT INTO audit_logs (action_type, target_table, performed_by) VALUES ('INIT', 'projects', 1);
INSERT INTO audit_logs (action_type, target_table, performed_by) VALUES ('INIT', 'tasks', 1);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE users ADD COLUMN employee_id INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN metadata TEXT;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(20);

INSERT INTO users (username, email, department) VALUES ('worker_01', 'w1@system.local', 'DevOps');
INSERT INTO users (username, email, department) VALUES ('worker_02', 'w2@system.local', 'Security');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Auditor');

UPDATE tasks SET status = 'completed' WHERE priority_score > 9.0;
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE users SET login_count = login_count + 1 WHERE user_id = 1;
UPDATE projects SET complexity_level = 5 WHERE project_id = 1;

DELETE FROM audit_logs WHERE log_id < 0;
DELETE FROM task_assignments WHERE assignment_id > 10000;

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM audit_logs;
SELECT * FROM project_members;
SELECT * FROM task_assignments;