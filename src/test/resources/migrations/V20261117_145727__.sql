DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev1', 'dev1@corp.com', 'developer');
INSERT INTO projects (project_name, description, status) VALUES ('Migration Alpha', 'Initial data migration', 'active');
INSERT INTO projects (project_name, description, status) VALUES ('System Beta', 'Backend overhaul', 'planning');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup Schema', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Data Migration', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'API Design', 1, 40);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting schema work.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Schema looks good.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Migration script ready for testing.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 2, 'Senior Developer');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
INSERT INTO users (username, email, role) VALUES ('tester', 'test@corp.com', 'qa');
INSERT INTO projects (project_name, description, status) VALUES ('QA Testing', 'Regression testing', 'pending');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Run Unit Tests', 1, 5);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Performance Audit', 2, 10);
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 3, 'Tests passing.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (3, 3, 'QA Analyst');
UPDATE tasks SET actual_hours = 8 WHERE task_id = 1;
UPDATE tasks SET actual_hours = 18 WHERE task_id = 2;
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'dev1';
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Finalizing migration.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 2, 'API documentation updated.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 3, 'Performance metrics look promising.');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 1, 'Project Manager');
UPDATE projects SET budget = 50000.00 WHERE project_id = 2;
UPDATE projects SET budget = 25000.00 WHERE project_id = 3;
ALTER TABLE users RENAME COLUMN last_login TO last_access_timestamp;
ALTER TABLE tasks RENAME COLUMN difficulty_score TO complexity_index;
ALTER TABLE projects RENAME COLUMN priority_level TO importance_factor;
ALTER TABLE task_comments RENAME COLUMN is_deleted TO marked_for_removal;
ALTER TABLE project_assignments RENAME COLUMN is_primary TO primary_assignment_flag;