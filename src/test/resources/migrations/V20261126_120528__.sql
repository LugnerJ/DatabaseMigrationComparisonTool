DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50),
    office_location VARCHAR(100),
    employee_id VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_title VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'open',
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app;
GRANT SELECT ON TABLE users TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE tasks TO report_viewer;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, department) VALUES (1, 'System', 'Admin', 'IT');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Project', 'active', 50000.00);
INSERT INTO tasks (task_title, project_id) VALUES ('Database Cleanup', 1);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN note TEXT;
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Dev Environment', 'setup');
INSERT INTO tasks (project_id, task_title) VALUES (2, 'Configuring Network');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial comment');
UPDATE users SET login_count = login_count + 1 WHERE username = 'admin';
UPDATE projects SET status = 'completed' WHERE budget < 1000;
DELETE FROM task_comments WHERE is_internal = TRUE AND created_at < '2023-01-01';
CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, action TEXT, log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action) SELECT 'Initial setup complete';
INSERT INTO audit_log (action) SELECT 'Users created: ' || count(*) FROM users;
INSERT INTO audit_log (action) SELECT 'Projects created: ' || count(*) FROM projects;
INSERT INTO audit_log (action) SELECT 'Tasks created: ' || count(*) FROM tasks;
CREATE TABLE project_history (history_id SERIAL PRIMARY KEY, project_id INTEGER, change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, change_desc TEXT);
INSERT INTO project_history (project_id, change_desc) VALUES (1, 'Initial migration load');
INSERT INTO project_history (project_id, change_desc) VALUES (2, 'Environment initialization');
CREATE TABLE task_worklogs (worklog_id SERIAL PRIMARY KEY, task_id INTEGER, user_id INTEGER, hours_spent NUMERIC(5,2));
INSERT INTO task_worklogs (task_id, user_id, hours_spent) VALUES (1, 1, 2.5);
INSERT INTO task_worklogs (task_id, user_id, hours_spent) VALUES (2, 2, 4.0);
ALTER TABLE audit_log ADD COLUMN severity_code INTEGER DEFAULT 0;
ALTER TABLE project_history ADD COLUMN author_id INTEGER;
ALTER TABLE task_worklogs ADD COLUMN work_date DATE DEFAULT CURRENT_DATE;
INSERT INTO audit_log (action, severity_code) VALUES ('Final system verification', 1);
INSERT INTO audit_log (action, severity_code) VALUES ('Cleanup task scheduled', 2);
INSERT INTO project_history (project_id, change_desc, author_id) VALUES (1, 'Reviewing requirements', 1);
INSERT INTO project_history (project_id, change_desc, author_id) VALUES (2, 'Network hardware procurement', 2);
INSERT INTO task_worklogs (task_id, user_id, hours_spent, work_date) VALUES (1, 1, 1.5, '2024-01-01');
INSERT INTO task_worklogs (task_id, user_id, hours_spent, work_date) VALUES (2, 2, 0.5, '2024-01-02');
INSERT INTO audit_log (action) SELECT 'Finished sequence of operations';
INSERT INTO audit_log (action) SELECT 'Total Worklogs: ' || count(*) FROM task_worklogs;
INSERT INTO audit_log (action) SELECT 'Total Projects: ' || count(*) FROM projects;
INSERT INTO audit_log (action) SELECT 'Total Users: ' || count(*) FROM users;
INSERT INTO audit_log (action) SELECT 'Total Assignments: ' || count(*) FROM project_assignments;
INSERT INTO audit_log (action) SELECT 'Total Comments: ' || count(*) FROM task_comments;
INSERT INTO audit_log (action) SELECT 'Total Members: ' || count(*) FROM project_members;
INSERT INTO audit_log (action) SELECT 'Total Profiles: ' || count(*) FROM user_profiles;
INSERT INTO audit_log (action) SELECT 'All system objects successfully initialized.'