DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS task_developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(100) DEFAULT 'viewer',
    department_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 3,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON projects TO task_developer_user;
GRANT SELECT, UPDATE ON project_tasks TO task_developer_user;
GRANT SELECT, INSERT ON task_comments TO task_developer_user;
GRANT SELECT ON project_assignments TO task_developer_user;

INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO projects (project_name, start_date, status) VALUES ('Database Migration Project', '2023-10-01', 'active');
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Refactor Schema', 'Change schema to support new requirements', 1);

INSERT INTO users (username, email, role_name) VALUES ('dev_one', 'dev1@example.com', 'developer');
INSERT INTO users (username, email, role_name) VALUES ('dev_two', 'dev2@example.com', 'developer');
INSERT INTO users (username, email, role_name) VALUES ('manager_one', 'm1@example.com', 'manager');

INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 2, 2);
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 3, 2);

INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Test Cases', 3);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Starting on the refactoring');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Drafting documentation now');

INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 2, 10);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 3, 5);

UPDATE projects SET status = 'in_progress' WHERE project_id = 1;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, role_name) VALUES ('temp_user_a', 'temp_a@example.com', 'viewer');
INSERT INTO users (username, email, role_name) VALUES ('temp_user_b', 'temp_b@example.com', 'viewer');
INSERT INTO users (username, email, role_name) VALUES ('temp_user_c', 'temp_c@example.com', 'viewer');

UPDATE projects SET budget = 50000.00 WHERE project_id = 1;

UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Migration complete');

INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (3, 4, 8);

ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;

COMMIT;