DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_guest;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    employment_date DATE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_app(user_id),
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_app TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON users_app TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;

GRANT manager_role TO app_user_admin;
GRANT developer_role TO app_user_guest;

ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;

INSERT INTO users_app (username, email, department) VALUES ('admin_user', 'admin@example.com', 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 50000.00, 'active');
INSERT INTO tasks (title, project_id) VALUES ('Initial Setup', 1);

INSERT INTO users_app (username, email, department) VALUES ('dev_one', 'dev1@example.com', 'Engineering');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 75000.00, 'planning');
INSERT INTO tasks (title, project_id, assigned_to) VALUES ('Database Migration', 2, 2);

INSERT INTO users_app (username, email, department) VALUES ('dev_two', 'dev2@example.com', 'Engineering');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma Project', 10000.00, 'active');
INSERT INTO tasks (title, project_id, assigned_to) VALUES ('UI Design', 3, 3);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Task started');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Work in progress');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Pending approval');

INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (3, 3, 'Developer');

UPDATE users_app SET department = 'Management' WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Project';
UPDATE tasks SET is_completed = TRUE WHERE title = 'Initial Setup';
UPDATE task_comments SET importance_score = 5 WHERE comment_id = 1;
UPDATE project_assignments SET allocation_percentage = 50 WHERE assignment_id = 1;

INSERT INTO users_app (username, email, department) VALUES ('intern_one', 'intern@example.com', 'Interns');
INSERT INTO projects (project_name, budget, status) VALUES ('Delta Project', 5000.00, 'testing');
INSERT INTO tasks (title, project_id, assigned_to) VALUES ('Testing phase', 4, 4);

UPDATE tasks SET category = 'DevOps' WHERE task_id = 2;
UPDATE tasks SET category = 'Frontend' WHERE task_id = 3;
UPDATE tasks SET difficulty_rating = 3 WHERE task_id = 2;
UPDATE users_app SET theme_preference = 'dark' WHERE username = 'dev_one';
UPDATE projects SET region = 'EMEA' WHERE project_name = 'Beta Project';

INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'Testing started');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (4, 4, 'Intern');