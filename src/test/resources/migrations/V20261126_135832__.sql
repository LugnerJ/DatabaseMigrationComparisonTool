DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date DATE
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@sys.local', 'System', 'Admin');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_one', 'dev1@sys.local', 'John', 'Doe');
INSERT INTO projects (project_name, description, budget, start_date, created_by_user_id) VALUES ('Alpha', 'Core infrastructure', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, description, budget, start_date, created_by_user_id) VALUES ('Beta', 'Client portal', 75000.00, '2023-02-01', 1);
INSERT INTO tasks (project_id, task_title, priority, status, due_date) VALUES (1, 'Database Schema Design', 1, 'In Progress', '2023-03-01');
INSERT INTO tasks (project_id, task_title, priority, status, due_date) VALUES (1, 'API Documentation', 2, 'Pending', '2023-03-15');
INSERT INTO tasks (project_id, task_title, priority, status, due_date) VALUES (2, 'Frontend Wireframes', 1, 'Not Started', '2023-04-01');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Developer');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE users SET department = 'Engineering' WHERE username = 'dev_one';
UPDATE projects SET category = 'Internal' WHERE project_name = 'Alpha';
UPDATE projects SET category = 'Client' WHERE project_name = 'Beta';
UPDATE tasks SET estimated_hours = 40 WHERE task_title = 'Database Schema Design';
UPDATE tasks SET estimated_hours = 20 WHERE task_title = 'API Documentation';
UPDATE tasks SET estimated_hours = 60 WHERE task_title = 'Frontend Wireframes';
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM project_members;
SELECT username, email, department FROM users ORDER BY department ASC;
SELECT project_name, budget, category FROM projects WHERE budget > 60000;
SELECT t.task_title, p.project_name FROM tasks t JOIN projects p ON t.project_id = p.project_id WHERE t.priority = 1;
SELECT u.username, m.role_name FROM users u JOIN project_members m ON u.user_id = m.user_id WHERE m.project_id = 1;
SELECT status, count(*) FROM tasks GROUP BY status;
SELECT avg(budget) FROM projects;
SELECT max(due_date) FROM tasks;
SELECT min(due_date) FROM tasks;
SELECT sum(estimated_hours) FROM tasks;
SELECT username FROM users WHERE first_name LIKE 'J%';
SELECT project_name FROM projects WHERE description IS NOT NULL;
SELECT task_title FROM tasks WHERE due_date > '2023-03-01';
SELECT user_id, count(*) FROM task_assignments GROUP BY user_id HAVING count(*) > 0;
SELECT project_id, sum(estimated_hours) FROM tasks GROUP BY project_id;
SELECT u.first_name, u.last_name, p.project_name FROM users u, projects p WHERE u.user_id = p.created_by_user_id;
SELECT * FROM users WHERE is_active = TRUE;
SELECT * FROM tasks ORDER BY priority DESC;
SELECT * FROM projects ORDER BY start_date;
SELECT DISTINCT role_name FROM project_members;
SELECT task_title FROM tasks WHERE status != 'Completed';
SELECT * FROM users LIMIT 10;
SELECT * FROM projects LIMIT 10;
SELECT * FROM tasks LIMIT 10;
SELECT * FROM project_members LIMIT 10;
SELECT * FROM task_assignments LIMIT 10;