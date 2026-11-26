DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_user;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_svc;
GRANT SELECT ON system_users TO reporting_user;
GRANT SELECT ON user_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON task_comments TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(50);
INSERT INTO system_users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Initial Infrastructure', 50000.00, 'active');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Migration', 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Migration script executed successfully.');
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET client_name = 'Corporate Internal' WHERE project_id = 1;
UPDATE user_profiles SET preferred_language = 'en' WHERE user_id = 1;
UPDATE project_tasks SET difficulty_level = 'high' WHERE task_id = 1;
DELETE FROM task_comments WHERE comment_text = 'deprecated';
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, task_name, priority, difficulty_level) VALUES (1, 'Refactor Models', 5, 'medium');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Working on model refactoring.');
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 2);
UPDATE projects SET budget = 55000.00 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
INSERT INTO system_users (username, email) VALUES ('manager', 'mgr@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Project', 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Manager');
UPDATE user_profiles SET bio = 'Senior Project Manager with 10 years experience.' WHERE user_id = 3;
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Approved progress update.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Please finalize by Friday.');
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE task_id = 2;
INSERT INTO system_users (username, email) VALUES ('qa_user', 'qa@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'QA Engineer');
INSERT INTO project_tasks (project_id, task_name, priority, difficulty_level, estimated_hours) VALUES (1, 'Regression Testing', 8, 'high', 15);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 3);
UPDATE project_tasks SET assigned_to = 4 WHERE task_id = 3;
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Ready for testing.');
UPDATE projects SET status = 'in-progress' WHERE project_id = 1;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
UPDATE user_profiles SET department = 'IT' WHERE user_id = 1;
UPDATE user_profiles SET department = 'Engineering' WHERE user_id = 2;
UPDATE user_profiles SET department = 'Management' WHERE user_id = 3;
UPDATE user_profiles SET department = 'QA' WHERE user_id = 4;