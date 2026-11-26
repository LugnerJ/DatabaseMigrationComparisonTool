DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 1,
    is_template BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    parent_task_id INTEGER REFERENCES project_tasks(task_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO service_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_app;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Alpha Project', 'Initial Migration Project', 10000.00, 'active');
INSERT INTO project_members (project_id, user_id, role_name, is_admin) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Configure Database', 'in_progress');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Define Schema', 'completed');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Setup Users', 'completed');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Grant Permissions', 'in_progress');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Initialize Data', 'todo');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN metadata_info TEXT;
UPDATE users SET bio = 'System Administrator' WHERE username = 'admin_user';
UPDATE projects SET version_number = 2 WHERE title = 'Alpha Project';
UPDATE project_tasks SET difficulty_score = 5 WHERE status = 'completed';
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@internal.corp');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@internal.corp');
INSERT INTO users (username, email) VALUES ('manager_one', 'mgr1@internal.corp');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'Supervisor');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Fix Bugs', 'todo');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 3, 'Write Docs', 'todo');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 4, 'Review PR', 'todo');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE project_tasks SET completed_at = CURRENT_TIMESTAMP WHERE status = 'completed';
COMMIT;