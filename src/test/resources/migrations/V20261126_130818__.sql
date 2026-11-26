DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice;
DROP ROLE IF EXISTS bob;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(100),
    due_date DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES users(user_id)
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
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice;
GRANT developer_role TO bob;

GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, budget) VALUES ('Migration Project', 50000.00);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Migration Project';
UPDATE tasks SET estimated_hours = 8 WHERE project_id = 1;
UPDATE project_milestones SET completion_percentage = 0 WHERE project_id = 1;

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('manager_one', 'man1@example.com');

INSERT INTO tasks (title, description, priority, status) VALUES ('Setup DB', 'Initial schema creation', 1, 'In Progress');
INSERT INTO tasks (title, description, priority, status) VALUES ('Configure Security', 'Set up roles and grants', 1, 'Pending');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting database setup');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Migration script looks good');

ALTER TABLE users RENAME COLUMN is_active TO status_active;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;

INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 2, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 3, 'Support');

UPDATE projects SET budget = budget * 1.1 WHERE budget < 60000;
UPDATE tasks SET estimated_hours = estimated_hours + 2 WHERE priority = 1;

-- Final cleanup/validation check
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM project_milestones;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;