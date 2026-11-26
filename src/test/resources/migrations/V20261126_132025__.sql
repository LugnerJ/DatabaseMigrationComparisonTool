DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS editor_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(1000),
    priority_score INTEGER,
    estimated_hours INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users_system(user_id),
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    member_id INTEGER REFERENCES project_members(member_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assignment_date DATE
);

CREATE ROLE editor_role;
CREATE ROLE analyst_role;

CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT editor_role TO editor_user;
GRANT analyst_role TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON users_system TO editor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO editor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO editor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO editor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO editor_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO editor_role;

GRANT SELECT ON users_system TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_members TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS target_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS assigned_to_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS notes TEXT;

INSERT INTO users_system (username, email, access_level) VALUES ('admin_root', 'admin@sys.local', 99);
INSERT INTO projects (project_name, budget, start_date) VALUES ('Core Migration', 50000.00, '2023-01-01');
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Initial Setup', 10);
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Database Schema Creation', 8);
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Security Configuration', 9);
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Migration Scripting', 7);
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Testing Phase', 5);
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Deployment', 10);
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Documentation', 2);
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Peer Review', 6);
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Performance Tuning', 4);
INSERT INTO project_tasks (task_name, priority_score) VALUES ('Optimization', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Start process', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Refining steps', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Schema defined', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Indexes missing', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Permissions set', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Users created', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Scripts written', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Dry run success', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Tests passed', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (6, 'Ready for prod', 1);