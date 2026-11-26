DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    assignment_details TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, UPDATE ON tasks TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
INSERT INTO departments (name) VALUES ('Engineering');
INSERT INTO departments (name) VALUES ('Product');
INSERT INTO users (username, email, department_id) VALUES ('admin_pm', 'pm@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dev_jr', 'dev@example.com', 1);
INSERT INTO projects (title, budget, start_date, end_date, manager_id) VALUES ('Alpha Project', 50000.00, '2024-01-01', '2024-12-31', 1);
INSERT INTO tasks (project_id, assigned_to, title, description, priority) VALUES (1, 2, 'Setup environment', 'Install necessary tools', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting now');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Dependencies installed');
INSERT INTO project_assignments (user_id, assignment_details) VALUES (2, 'Assigned to Alpha Project');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
UPDATE tasks SET priority = 2 WHERE title = 'Setup environment';
UPDATE users SET is_active = FALSE WHERE username = 'admin_pm';
UPDATE projects SET status = 'active' WHERE id = 1;
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Checking status update');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Still pending');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Please escalate');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Escalated to management');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Understood');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Moving to next phase');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Wait for approval');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Approval received');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Proceed with deployment');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Deployment successful');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Closing task');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Confirmed closed');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Archive this');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Archived');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Final cleanup');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Done');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Cleanup complete');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Everything good');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Exit task');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Exit confirmed');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Log entry added');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Noted');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Syncing data');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Sync complete');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Verifying');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Verification done');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Audit log created');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Audit logs saved');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Final check');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'All clear');