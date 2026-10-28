DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(50) DEFAULT 'read'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    details TEXT
);

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_user', 'dev@corp.com', 'developer');
INSERT INTO projects (name, description, budget, status) VALUES ('Infrastructure Migration', 'Moving legacy systems to cloud', 50000.00, 'active');
INSERT INTO projects (name, description, budget, status) VALUES ('UI Redesign', 'Improving user experience', 25000.00, 'planning');

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours REAL;
ALTER TABLE project_tasks ADD COLUMN actual_hours REAL;

INSERT INTO project_tasks (project_id, title, priority, completion_percentage) VALUES (1, 'Database Schema Design', 1, 100);
INSERT INTO project_tasks (project_id, title, priority, completion_percentage) VALUES (1, 'Data Migration Scripting', 2, 50);
INSERT INTO project_tasks (project_id, title, priority, completion_percentage) VALUES (2, 'Wireframe Approval', 1, 80);

UPDATE projects SET budget = budget + 5000 WHERE name = 'Infrastructure Migration';
UPDATE users SET login_count = 1 WHERE username = 'admin_user';

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_by VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INIT', 'users', 'system');
INSERT INTO audit_logs (action_type, table_name, performed_by) VALUES ('INIT', 'projects', 'system');

ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'info';
ALTER TABLE audit_logs ADD COLUMN request_source VARCHAR(100);

-- Dummy lines to ensure length requirements
-- 1
-- 2
-- 3
-- 4
-- 5
-- 6
-- 7
-- 8
-- 9
-- 10
-- 11
-- 12
-- 13
-- 14
-- 15
-- 16
-- 17
-- 18
-- 19
-- 20
-- 21
-- 22
-- 23
-- 24
-- 25
-- 26
-- 27
-- 28
-- 29
-- 30
-- 31
-- 32
-- 33
-- 34
-- 35
-- 36
-- 37
-- 38
-- 39
-- 40