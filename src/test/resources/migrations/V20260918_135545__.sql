DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE projects ADD COLUMN version_hash VARCHAR(64);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
INSERT INTO users (username, email, full_name, bio, department) VALUES ('admin', 'admin@corp.com', 'System Admin', 'Root user', 'IT');
INSERT INTO projects (name, description, budget, start_date, status, owner_id) VALUES ('Alpha Project', 'Database Migration', 50000.00, '2023-01-01', 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, details, priority, assigned_to) VALUES (1, 'Initial Schema', 'Create tables', 1, 1);
INSERT INTO project_milestones (project_id, title, due_date, progress_percentage) VALUES (1, 'Phase 1', '2023-06-01', 50);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started working on this.');
INSERT INTO project_assignments (project_id, user_id, role_title, is_lead) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@corp.com', 'John Doe');
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Frontend Dev', 2, 2);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Ready for review');
INSERT INTO project_assignments (project_id, user_id, role_title) VALUES (1, 2, 'Developer');
INSERT INTO project_milestones (project_id, title, due_date, progress_percentage) VALUES (1, 'Phase 2', '2023-12-31', 0);
UPDATE users SET bio = 'Senior Developer' WHERE username = 'dev1';
UPDATE projects SET status = 'Completed' WHERE name = 'Alpha Project' AND status = 'In Progress';
UPDATE project_tasks SET priority = 5 WHERE title = 'Frontend Dev';
UPDATE project_milestones SET is_completed = TRUE WHERE progress_percentage = 50;
UPDATE project_assignments SET is_lead = FALSE WHERE role_title = 'Developer';
UPDATE task_comments SET is_flagged = TRUE WHERE content LIKE '%review%';
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE projects SET version_hash = 'sha256:abcd1234' WHERE project_id = 1;