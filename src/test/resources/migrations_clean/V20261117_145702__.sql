DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_developer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department TEXT,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    budget_code TEXT,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 0,
    status TEXT DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO task_developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO task_developer;
GRANT SELECT, INSERT ON task_comments TO task_developer;
INSERT INTO users (username, email, department, role_level) VALUES ('admin', 'admin@corp.com', 'IT', 10);
INSERT INTO users (username, email, department, role_level) VALUES ('dev1', 'dev1@corp.com', 'DEV', 1);
INSERT INTO projects (project_name, start_date, budget_code, owner_id) VALUES ('Alpha', '2023-01-01', 'BUD-001', 1);
INSERT INTO projects (project_name, start_date, budget_code, owner_id) VALUES ('Beta', '2023-02-01', 'BUD-002', 1);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup DB', 5, 'in-progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Schema Design', 3, 'open');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'API Auth', 5, 'open');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Starting work on tables');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Looks good');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Need more requirements');
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN end_date DATE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
INSERT INTO users (username, email, department, role_level, phone_number) VALUES ('manager1', 'mgr1@corp.com', 'MGMT', 5, '555-0101');
INSERT INTO projects (project_name, start_date, budget_code, owner_id, description) VALUES ('Gamma', '2023-03-01', 'BUD-003', 3, 'Infrastructure upgrade');
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (3, 'Patching', 2, 'open', 20);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 2, 'Senior Engineer');
UPDATE users SET department = 'Operations' WHERE department = 'IT';
UPDATE tasks SET status = 'completed' WHERE priority < 2;
UPDATE projects SET end_date = '2023-12-31' WHERE project_name = 'Alpha';
UPDATE task_comments SET is_private = TRUE WHERE author_id = 1;
UPDATE users SET role_level = role_level + 1 WHERE department = 'DEV';
INSERT INTO task_comments (task_id, author_id, content, is_private) VALUES (2, 2, 'Refining schema', FALSE);
INSERT INTO task_comments (task_id, author_id, content, is_private) VALUES (3, 1, 'Please follow documentation', TRUE);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Team Lead');
INSERT INTO users (username, email, department, role_level) VALUES ('intern1', 'int1@corp.com', 'DEV', 0);
INSERT INTO tasks (project_id, title, priority, status, estimated_hours) VALUES (1, 'Documentation', 1, 'open', 5);
UPDATE tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE projects SET description = 'Redesigned system' WHERE project_name = 'Beta';
UPDATE users SET phone_number = '555-9999' WHERE username = 'admin';
UPDATE task_comments SET content = 'Archived' WHERE comment_id = 1;
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Code Review', 4, 'open');
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 3);
UPDATE users SET address = '123 Main St' WHERE username = 'dev1';
UPDATE users SET address = '456 Oak Ave' WHERE username = 'manager1';
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 4;
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 3, 'Review pending');
UPDATE projects SET start_date = '2023-01-15' WHERE project_name = 'Alpha';
UPDATE tasks SET priority = 10 WHERE title = 'Setup DB';
UPDATE users SET role_level = 2 WHERE username = 'intern1';
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Looks solid');
UPDATE projects SET budget_code = 'BUD-999' WHERE project_name = 'Gamma';
UPDATE tasks SET status = 'in-progress' WHERE task_id = 2;
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Reviewer');
UPDATE users SET department = 'Engineering' WHERE department = 'DEV';
UPDATE tasks SET actual_hours = 2 WHERE task_id = 3;
UPDATE task_comments SET is_private = FALSE WHERE comment_id = 2;
UPDATE projects SET description = 'Main alpha project' WHERE project_name = 'Alpha';
UPDATE users SET phone_number = '555-0000' WHERE username = 'intern1';
UPDATE tasks SET status = 'completed' WHERE task_id = 3;
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Done');
UPDATE users SET address = '789 Pine Rd' WHERE username = 'intern1';
UPDATE projects SET end_date = '2023-06-30' WHERE project_name = 'Beta';
UPDATE tasks SET priority = 1 WHERE task_id = 4;
UPDATE task_comments SET content = 'Minor changes' WHERE comment_id = 4;
UPDATE users SET role_level = 3 WHERE username = 'dev1';
UPDATE projects SET budget_code = 'BUD-000' WHERE project_name = 'Alpha';
UPDATE tasks SET estimated_hours = 15 WHERE task_id = 2;
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 1);
UPDATE users SET department = 'Management' WHERE username = 'manager1';
UPDATE tasks SET status = 'in-progress' WHERE task_id = 4;
UPDATE task_comments SET is_private = TRUE WHERE comment_id = 5;
UPDATE projects SET description = 'Final phase' WHERE project_name = 'Gamma';
UPDATE users SET phone_number = '555-1234' WHERE username = 'dev1';
UPDATE tasks SET actual_hours = 5 WHERE task_id = 2;
UPDATE task_comments SET content = 'Drafting...' WHERE comment_id = 3;
UPDATE users SET address = '000 Null Way' WHERE username = 'admin';
UPDATE projects SET start_date = '2023-02-15' WHERE project_name = 'Beta';
UPDATE tasks SET priority = 8 WHERE task_id = 2;
UPDATE users SET role_level = 6 WHERE username = 'manager1';
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 2, 'Working on it');
UPDATE projects SET budget_code = 'BUD-111' WHERE project_name = 'Beta';
UPDATE tasks SET status = 'pending' WHERE task_id = 1;
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 2);
UPDATE users SET department = 'Operations' WHERE username = 'intern1';
UPDATE tasks SET actual_hours = 8 WHERE task_id = 4;
UPDATE task_comments SET is_private = FALSE WHERE comment_id = 6;
UPDATE projects SET description = 'Archived Project' WHERE project_name = 'Alpha';
UPDATE users SET phone_number = '555-5555' WHERE username = 'dev1';
UPDATE tasks SET estimated_hours = 10 WHERE task_id = 3;
UPDATE task_comments SET content = 'Review approved' WHERE comment_id = 7;
UPDATE users SET address = '999 Street' WHERE username = 'manager1';
UPDATE projects SET end_date = '2023-12-01' WHERE project_name = 'Gamma';
UPDATE tasks SET priority = 2 WHERE task_id = 1;
UPDATE users SET role_level = 2 WHERE username = 'dev1';
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Final check');
UPDATE projects SET budget_code = 'BUD-222' WHERE project_name = 'Alpha';
UPDATE tasks SET status = 'completed' WHERE task_id = 1;
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
UPDATE users SET department = 'HR' WHERE username = 'intern1';
UPDATE tasks SET actual_hours = 20 WHERE task_id = 2;
UPDATE task_comments SET is_private = TRUE WHERE comment_id = 8;
UPDATE projects SET description = 'Closed' WHERE project_name = 'Alpha';
UPDATE users SET phone_number = '555-8888' WHERE username = 'intern1';
UPDATE tasks SET estimated_hours = 5 WHERE task_id = 4;
UPDATE task_comments SET content = 'Locked' WHERE comment_id = 1;
UPDATE users SET address = '111 Lane' WHERE username = 'dev1'