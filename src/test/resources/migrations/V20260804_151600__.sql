DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_user;

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON users TO project_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_admin;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_admin;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_admin;

GRANT SELECT ON users TO project_user;
GRANT SELECT, INSERT ON tasks TO project_user;
GRANT SELECT, INSERT ON task_comments TO project_user;

INSERT INTO users (username, email) VALUES ('alice_dev', 'alice@example.com');
INSERT INTO users (username, email) VALUES ('bob_mgr', 'bob@example.com');

INSERT INTO projects (project_name, owner_id, budget, start_date) 
VALUES ('Migration Project', 2, 50000.00, '2023-10-01');

INSERT INTO tasks (project_id, task_name, priority, status) 
VALUES (1, 'Setup Database', 1, 'in_progress');

INSERT INTO tasks (project_id, task_name, priority, status) 
VALUES (1, 'Schema Design', 2, 'pending');

INSERT INTO tasks (project_id, task_name, priority, status) 
VALUES (1, 'Write Migrations', 3, 'pending');

INSERT INTO tasks (project_id, task_name, priority, status) 
VALUES (1, 'Run Tests', 1, 'pending');

INSERT INTO project_assignments (project_id, user_id, role_name) 
VALUES (1, 1, 'Developer');

INSERT INTO task_comments (task_id, comment_text, commented_by) 
VALUES (1, 'Initial setup looks good', 2);

ALTER TABLE users ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;

INSERT INTO users (username, email, department) VALUES ('charlie_qa', 'charlie@example.com', 'QA');
INSERT INTO users (username, email, department) VALUES ('dave_ops', 'dave@example.com', 'OPS');

UPDATE projects SET description = 'Main database schema migration' WHERE project_id = 1;
UPDATE tasks SET complexity_level = 5 WHERE task_id = 1;
UPDATE tasks SET complexity_level = 3 WHERE task_id = 2;
UPDATE tasks SET complexity_level = 8 WHERE task_id = 3;
UPDATE tasks SET complexity_level = 2 WHERE task_id = 4;

INSERT INTO project_assignments (project_id, user_id, role_name, assigned_date) 
VALUES (1, 3, 'QA Tester', '2023-10-02');

INSERT INTO task_comments (task_id, comment_text, commented_by) 
VALUES (2, 'Waiting for requirements', 1);

UPDATE projects SET internal_code = 'PROJ-001' WHERE project_id = 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
UPDATE tasks SET estimated_hours = 10 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 5 WHERE task_id = 4;

INSERT INTO users (username, email, department) VALUES ('eve_admin', 'eve@example.com', 'ADMIN');
INSERT INTO project_assignments (project_id, user_id, role_name, assigned_date) 
VALUES (1, 4, 'Manager', '2023-10-01');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;
INSERT INTO tasks (project_id, task_name, priority, status, complexity_level) 
VALUES (1, 'Final Review', 1, 'pending', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) 
VALUES (5, 'Reviewing the progress', 4);

ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
INSERT INTO users (username, email, department) VALUES ('frank_support', 'frank@example.com', 'Support');
INSERT INTO project_assignments (project_id, user_id, role_name, assigned_date) 
VALUES (1, 5, 'Support Engineer', '2023-10-05');

ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
UPDATE tasks SET reporter_id = 2 WHERE task_id = 1;
UPDATE tasks SET reporter_id = 2 WHERE task_id = 2;
UPDATE tasks SET reporter_id = 2 WHERE task_id = 3;

ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
UPDATE projects SET region = 'North America' WHERE project_id = 1;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
UPDATE projects SET tags = 'migration,database,sql' WHERE project_id = 1;