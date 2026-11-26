DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    priority INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT ON users TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_members TO report_user;
GRANT SELECT ON tasks TO report_user;
GRANT SELECT ON task_comments TO report_user;
GRANT SELECT ON project_assignments TO report_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Core System Migration', 1);
INSERT INTO tasks (project_id, task_name, assigned_to) VALUES (1, 'Initial Schema Setup', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration started successfully.');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (user_id, project_id) VALUES (1, 1);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES users(user_id);
INSERT INTO users (username, email, last_login, phone_number) VALUES ('dev_one', 'dev1@example.com', CURRENT_TIMESTAMP, '555-0101');
INSERT INTO users (username, email, last_login, phone_number) VALUES ('dev_two', 'dev2@example.com', CURRENT_TIMESTAMP, '555-0102');
INSERT INTO projects (project_name, owner_id, status, priority_level) VALUES ('Mobile App', 1, 'In Progress', 1);
INSERT INTO tasks (project_id, task_name, assigned_to, estimated_hours, actual_hours, is_completed) VALUES (2, 'UI Design', 2, 40, 35, TRUE);
INSERT INTO tasks (project_id, task_name, assigned_to, estimated_hours, actual_hours, is_completed) VALUES (2, 'API Integration', 3, 80, 70, FALSE);
INSERT INTO task_comments (task_id, user_id, comment_text, is_deleted) VALUES (2, 2, 'UI components finalized', FALSE);
INSERT INTO task_comments (task_id, user_id, comment_text, is_deleted) VALUES (3, 3, 'Waiting for backend response', FALSE);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Frontend Dev');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Backend Dev');
INSERT INTO project_assignments (user_id, project_id, approved_by) VALUES (2, 2, 1);
INSERT INTO project_assignments (user_id, project_id, approved_by) VALUES (3, 2, 1);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN remarks TEXT;
INSERT INTO users (username, email, last_login, phone_number, department, office_location) VALUES ('manager_one', 'm1@example.com', CURRENT_TIMESTAMP, '555-0999', 'Management', 'HQ');
INSERT INTO projects (project_name, owner_id, status, priority_level, client_name) VALUES ('Data Analytics', 1, 'Planning', 2, 'Global Corp');
INSERT INTO tasks (project_id, task_name, assigned_to, estimated_hours, actual_hours, is_completed, difficulty_rating) VALUES (3, 'Pipeline Design', 1, 120, 0, FALSE, 5);
INSERT INTO task_comments (task_id, user_id, comment_text, is_deleted, attachment_url) VALUES (1, 1, 'Reviewing requirements', FALSE, 'http://docs.internal/req1');
INSERT INTO project_members (project_id, user_id, role, is_active) VALUES (3, 1, 'Project Manager', TRUE);
INSERT INTO project_assignments (user_id, project_id, approved_by, remarks) VALUES (1, 3, 1, 'Lead Manager Assignment');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(50);