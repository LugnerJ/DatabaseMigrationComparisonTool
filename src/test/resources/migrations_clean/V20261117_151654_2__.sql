DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users (username, email, role_level) VALUES ('dev_one', 'dev1@corp.com', 5);
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration Project', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Security Audit', 25000.00, 'planned');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup Schema', 'Define tables and indexes', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'User Roles', 'Assign permissions to roles', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Review Logs', 'Check system logs for anomalies', 3);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration setup complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Working on the index optimization.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 1, 'Security Consultant');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, role_level) VALUES ('manager_one', 'mgr1@corp.com', 8);
INSERT INTO users (username, email, role_level) VALUES ('junior_dev', 'jdev@corp.com', 2);
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 150000.00, 'active');
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Provision Instances', 'Setup AWS EC2 instances', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Provisioning started.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (3, 3, 'Manager');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (3, 4, 'Junior Engineer');
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Setup Schema';
UPDATE tasks SET estimated_hours = 20 WHERE title = 'User Roles';
UPDATE tasks SET estimated_hours = 10 WHERE title = 'Review Logs';
UPDATE projects SET client_name = 'Alpha Corp' WHERE project_name = 'Database Migration Project';
UPDATE projects SET client_name = 'Beta Inc' WHERE project_name = 'Security Audit';
UPDATE projects SET client_name = 'Gamma Ltd' WHERE project_name = 'Cloud Migration';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_role = 'Lead Architect';
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
INSERT INTO users (username, email, role_level) VALUES ('arch_user', 'arch@corp.com', 9);
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 5, 'Reviewer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 5, 'Reviewing the permission logic.');
UPDATE tasks SET priority = 5 WHERE priority = 0;
UPDATE tasks SET priority = 10 WHERE title = 'Provision Instances';
UPDATE users SET login_count = 1 WHERE username = 'admin_user';
UPDATE users SET login_count = 1 WHERE username = 'dev_one';
UPDATE users SET login_count = 1 WHERE username = 'manager_one';
UPDATE users SET login_count = 1 WHERE username = 'junior_dev';
UPDATE users SET login_count = 1 WHERE username = 'arch_user'