DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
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
    allocation_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO projects (name, description, start_date) VALUES ('Alpha', 'Project Alpha Development', '2023-01-01');
INSERT INTO projects (name, description, start_date) VALUES ('Beta', 'Project Beta Research', '2023-06-01');
INSERT INTO projects (name, description, start_date) VALUES ('Gamma', 'Project Gamma Deployment', '2023-09-01');
INSERT INTO projects (name, description, start_date) VALUES ('Delta', 'Project Delta Maintenance', '2024-01-01');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Initial Setup', 1, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Database Design', 1, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Market Research', 2, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (3, 'API Integration', 3, 'Pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the project setup now.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Database schema finalized.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Awaiting review.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Need more resources.');
INSERT INTO project_milestones (project_id, title, target_date) VALUES (1, 'M1', '2023-03-01');
INSERT INTO project_milestones (project_id, title, target_date) VALUES (1, 'M2', '2023-05-01');
INSERT INTO project_milestones (project_id, title, target_date) VALUES (2, 'Phase 1', '2023-07-01');
INSERT INTO project_milestones (project_id, title, target_date) VALUES (3, 'Deployment', '2023-11-01');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (2, 1, 50);
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (3, 1, 25);
INSERT INTO department_members (department_id, user_id, role_title) VALUES (1, 1, 'Lead Engineer');
INSERT INTO department_members (department_id, user_id, role_title) VALUES (2, 1, 'Consultant');
INSERT INTO department_members (department_id, user_id, role_title) VALUES (3, 1, 'Advisor');
INSERT INTO department_members (department_id, user_id, role_title) VALUES (4, 1, 'Sales Lead');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'Active' WHERE project_id > 0;
UPDATE departments SET office_location = 'HQ', established_year = 2020 WHERE department_id > 0;
UPDATE task_comments SET is_pinned = TRUE WHERE comment_id = 1;
UPDATE tasks SET status = 'Completed' WHERE task_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE projects SET priority_level = 3 WHERE project_id = 3;
UPDATE projects SET priority_level = 4 WHERE project_id = 4;
DELETE FROM department_members WHERE role_title = 'Advisor';
DELETE FROM project_assignments WHERE allocation_percentage < 10;
DELETE FROM task_comments WHERE comment_text IS NULL;
DELETE FROM users WHERE username = 'non_existent_user';
DELETE FROM projects WHERE name = 'Deleted Project';
DELETE FROM departments WHERE name = 'Temporary Department';
DELETE FROM tasks WHERE priority > 10;
SELECT COUNT(*) FROM users;
SELECT * FROM projects WHERE status = 'Active';
SELECT * FROM departments WHERE budget > 100000;
SELECT * FROM task_comments ORDER BY created_at DESC;
SELECT * FROM department_members JOIN users ON department_members.user_id = users.user_id;
SELECT p.name, count(t.task_id) FROM projects p LEFT JOIN tasks t ON p.project_id = t.project_id GROUP BY p.name;
SELECT u.username, count(pa.assignment_id) FROM users u LEFT JOIN project_assignments pa ON u.user_id = pa.user_id GROUP BY u.username;
SELECT d.name, sum(d.budget) FROM departments d GROUP BY d.name;
SELECT * FROM projects WHERE start_date > '2023-01-01' AND end_date < '2024-12-31';
SELECT * FROM tasks WHERE status IN ('Pending', 'In Progress');
SELECT * FROM task_comments WHERE likes_count > 5 OR is_pinned = TRUE;
SELECT * FROM users WHERE email LIKE '%@example.com';
SELECT * FROM project_milestones WHERE is_completed = FALSE;
SELECT * FROM department_members WHERE joined_date > '2022-01-01';
SELECT * FROM projects ORDER BY start_date ASC LIMIT 5;
SELECT * FROM departments ORDER BY budget DESC LIMIT 5;
SELECT * FROM tasks ORDER BY priority DESC;
SELECT * FROM users WHERE is_active = TRUE;
SELECT * FROM project_assignments WHERE allocation_percentage >= 50;
SELECT u.full_name, d.name FROM users u JOIN department_members dm ON u.user_id = dm.user_id JOIN departments d ON dm.department_id = d.department_id;
SELECT p.name, m.title FROM projects p JOIN project_milestones m ON p.project_id = m.project_id;
SELECT t.title, u.username FROM tasks t JOIN users u ON t.assigned_to = u.user_id;
SELECT c.comment_text, u.username FROM task_comments c JOIN users u ON c.user_id = u.user_id;