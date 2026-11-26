DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    department_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INT REFERENCES users(user_id),
    priority INT,
    tags TEXT[],
    meta_info TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    work_hours_allocated INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES users(user_id),
    title VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    complexity_score INT,
    category VARCHAR(100),
    internal_notes TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'MGMT');
INSERT INTO users (username, email, department_code) VALUES ('dev_user', 'dev@corp.com', 'ENG');

INSERT INTO projects (name, description, budget, status, owner_id) 
VALUES ('Alpha Project', 'Core Infrastructure migration', 50000.00, 'ACTIVE', 1);

INSERT INTO project_members (project_id, user_id, role_name, is_lead) 
VALUES (1, 2, 'Lead Developer', TRUE);

INSERT INTO project_tasks (project_id, assignee_id, title, complexity_score) 
VALUES (1, 2, 'Setup Databases', 5);

ALTER TABLE users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE users ADD COLUMN locked_until TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_code INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';

INSERT INTO users (username, email, department_code) VALUES ('tester', 'test@corp.com', 'QA');
INSERT INTO users (username, email, department_code) VALUES ('manager', 'mgr@corp.com', 'MGMT');
INSERT INTO users (username, email, department_code) VALUES ('support', 'sup@corp.com', 'OPS');

INSERT INTO projects (name, description, budget, status, owner_id) VALUES ('Beta', 'UI Refresh', 20000.00, 'PLANNED', 4);

INSERT INTO project_tasks (project_id, assignee_id, title, complexity_score) VALUES (2, 3, 'CSS Cleanup', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, complexity_score) VALUES (1, 2, 'Optimize Queries', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, complexity_score) VALUES (1, 3, 'Documentation', 2);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'COMPLETED' WHERE name = 'Alpha Project' AND budget > 0;
UPDATE project_tasks SET complexity_score = complexity_score + 1 WHERE complexity_score < 5;

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role_name SET DEFAULT 'Contributor';

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'Consultant');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 5, 'Watcher');

INSERT INTO project_tasks (project_id, assignee_id, title, complexity_score) VALUES (2, 5, 'Support Ticket Handling', 1);
INSERT INTO project_tasks (project_id, assignee_id, title, complexity_score) VALUES (2, 4, 'Project Review', 4);

ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET created_by = 1 WHERE owner_id = 1;
UPDATE projects SET created_by = 4 WHERE owner_id = 4;

DELETE FROM project_tasks WHERE complexity_score = 0;

INSERT INTO users (username, email, department_code) VALUES ('intern', 'intern@corp.com', 'ENG');

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    log_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT ALL PRIVILEGES ON TABLE system_logs TO service_app;

INSERT INTO system_logs (event_type, log_message) VALUES ('MIGRATION', 'Initial schema setup complete');
INSERT INTO system_logs (event_type, log_message) VALUES ('MIGRATION', 'Seed data loaded');

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;

INSERT INTO project_tasks (project_id, assignee_id, title, complexity_score, estimated_hours) VALUES (1, 6, 'Training', 1, 10);

-- Final audit verification
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_members;
SELECT count(*) FROM system_logs;