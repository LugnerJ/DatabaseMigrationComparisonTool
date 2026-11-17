DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 3,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Alpha Phase', 50000.00, '2024-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Beta Phase', 75000.00, '2024-06-01', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize schema', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Define API', 'Design REST endpoints', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Auth System', 'Implement JWT', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
INSERT INTO users (username, email, department) VALUES ('dev_one', 'd1@dev.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('dev_two', 'd2@dev.com', 'Engineering');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 3);
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE tasks SET completed = TRUE WHERE priority = 1;
UPDATE tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE completed = FALSE;
ALTER TABLE tasks RENAME COLUMN description TO task_details;
ALTER TABLE projects RENAME COLUMN budget TO allocated_funds;
INSERT INTO users (username, email, department) VALUES ('manager_one', 'm1@corp.com', 'Management');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Manager');
DELETE FROM project_members WHERE role = 'Guest';
UPDATE users SET is_active = FALSE WHERE username = 'old_user';
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_task_assignments_user ON task_assignments(user_id);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
UPDATE projects SET priority_level = 1 WHERE allocated_funds > 60000;
UPDATE projects SET priority_level = 2 WHERE allocated_funds <= 60000;
INSERT INTO tasks (project_id, title, task_details, priority) VALUES (1, 'Cleanup', 'Remove legacy files', 3);
INSERT INTO tasks (project_id, title, task_details, priority) VALUES (2, 'Docs', 'Update confluence', 3);
GRANT SELECT, INSERT ON task_assignments TO developer_user;
GRANT SELECT, INSERT ON project_members TO project_manager;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
UPDATE users SET preferred_language = 'en';
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
UPDATE tasks SET complexity_score = priority * 2;
INSERT INTO users (username, email, department) VALUES ('tester_one', 't1@qa.com', 'QA');
INSERT INTO task_assignments (task_id, user_id) VALUES (4, 5);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_archived = TRUE WHERE status = 'completed';
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
INSERT INTO users (username, email, department) VALUES ('intern', 'intern@corp.com', 'Engineering');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Intern');