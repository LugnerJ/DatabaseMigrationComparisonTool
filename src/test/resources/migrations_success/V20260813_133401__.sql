DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@sys.com', 'admin');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Alpha', 10000.00, '2023-01-01', 'active');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Beta', 25000.00, '2023-02-01', 'pending');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Gamma', 5000.00, '2023-03-01', 'active');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Delta', 12000.00, '2023-04-01', 'completed');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Epsilon', 15000.00, '2023-05-01', 'active');
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO tasks (project_id, task_name, priority) VALUES (1, 'Design UI', 2);
INSERT INTO tasks (project_id, task_name, priority) VALUES (2, 'API Dev', 1);
INSERT INTO tasks (project_id, task_name, priority) VALUES (3, 'Testing', 3);
INSERT INTO tasks (project_id, task_name, priority) VALUES (5, 'Deployment', 1);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
INSERT INTO project_assignments (user_id, project_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (user_id, project_id, role_in_project) VALUES (1, 2, 'Consultant');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting migration');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for design');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'API structure defined');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Fixing bugs');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Ready for prod');
CREATE TABLE audit_log (log_id SERIAL PRIMARY KEY, action VARCHAR(255), event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_log (action) VALUES ('System Initialized');
INSERT INTO audit_log (action) VALUES ('Schema Created');
INSERT INTO audit_log (action) VALUES ('Users Provisioned');
INSERT INTO audit_log (action) VALUES ('Initial Data Inserted');
INSERT INTO audit_log (action) VALUES ('Indices Prepared');
UPDATE projects SET complexity_level = 5 WHERE project_name = 'Alpha';
UPDATE projects SET complexity_level = 3 WHERE project_name = 'Beta';
UPDATE projects SET status = 'in_progress' WHERE status = 'active';
UPDATE users SET department = 'IT' WHERE role = 'admin';
UPDATE tasks SET estimated_hours = 40 WHERE task_name = 'Setup DB';
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
INSERT INTO audit_log (action) VALUES ('Migration Completed Successfully');