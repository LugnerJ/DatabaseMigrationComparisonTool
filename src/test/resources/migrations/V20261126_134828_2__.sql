DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    bio TEXT,
    last_login TIMESTAMP,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category VARCHAR(100),
    tags TEXT,
    priority INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    hours_allocated INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100),
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT ON system_logs TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO users (username, email, dept_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, dept_id) VALUES ('bob', 'bob@company.com', 2);
INSERT INTO users (username, email, dept_id) VALUES ('charlie', 'charlie@company.com', 1);
INSERT INTO projects (title, description, budget) VALUES ('Alpha', 'Core Project', 50000.00);
INSERT INTO projects (title, description, budget) VALUES ('Beta', 'Secondary Project', 25000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'DONE');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Schema Design', 'IN_PROGRESS');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Completed initial setup.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 3, 'Working on relations.');
INSERT INTO project_metadata (project_id, category, priority) VALUES (1, 'Infrastructure', 1);
INSERT INTO system_logs (event_type, actor, details) VALUES ('MIGRATION', 'admin', 'Completed initial schema load');
INSERT INTO system_logs (event_type, actor, details) VALUES ('USER_ADD', 'admin', 'Added alice');
INSERT INTO system_logs (event_type, actor, details) VALUES ('USER_ADD', 'admin', 'Added bob');
INSERT INTO system_logs (event_type, actor, details) VALUES ('PROJECT_ADD', 'admin', 'Created project Alpha');
INSERT INTO system_logs (event_type, actor, details) VALUES ('TASK_ADD', 'admin', 'Created task 1');
INSERT INTO system_logs (event_type, actor, details) VALUES ('TASK_ADD', 'admin', 'Created task 2');
INSERT INTO system_logs (event_type, actor, details) VALUES ('PERM_UPDATE', 'admin', 'Applied permissions');
INSERT INTO system_logs (event_type, actor, details) VALUES ('DEPT_ADD', 'admin', 'Added Engineering');
INSERT INTO system_logs (event_type, actor, details) VALUES ('DEPT_ADD', 'admin', 'Added Marketing');
INSERT INTO system_logs (event_type, actor, details) VALUES ('DEPT_ADD', 'admin', 'Added Sales');
UPDATE projects SET budget = budget * 1.1 WHERE title = 'Alpha';
UPDATE users SET is_active = FALSE WHERE username = 'bob';
DELETE FROM task_comments WHERE content = 'Empty';