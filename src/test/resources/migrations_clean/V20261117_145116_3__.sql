DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(50),
    employee_number INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 1)
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_type VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    changed_by INTEGER REFERENCES users(user_id),
    old_value TEXT,
    new_value TEXT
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
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_history TO developer_user;
INSERT INTO users (username, email, department) VALUES ('admin', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Phase', 50000.00, 'active');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Setup', 1, 20.5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the implementation of the core module.');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead');
UPDATE projects SET status = 'in-progress' WHERE project_name = 'Alpha Phase';
UPDATE tasks SET priority = 2 WHERE title = 'Initial Setup';
INSERT INTO task_history (task_id, change_type, old_value, new_value) VALUES (1, 'PRIORITY_CHANGE', '1', '2');
INSERT INTO users (username, email, department) VALUES ('dev1', 'dev1@corp.com', 'Engineering');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Contributor');
UPDATE tasks SET assigned_to = 2 WHERE title = 'Initial Setup';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Checking in the code for the alpha phase.');
INSERT INTO task_history (task_id, change_type, old_value, new_value) VALUES (1, 'ASSIGNMENT_CHANGE', '1', '2');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
INSERT INTO users (username, email, department) VALUES ('manager1', 'manager1@corp.com', 'Management');
UPDATE projects SET manager_id = 3 WHERE project_name = 'Alpha Phase';
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Secondary Migration', 3, 10.0);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Please prioritize this.');
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_history ADD COLUMN comment_ref INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, department) VALUES ('contractor1', 'c1@ext.com', 'External');
INSERT INTO project_assignments (project_id, user_id, role, is_primary) VALUES (1, 4, 'Support', FALSE);
UPDATE tasks SET internal_code = 'MIG-001' WHERE title = 'Secondary Migration';
UPDATE projects SET complexity_level = 5 WHERE project_name = 'Alpha Phase';
INSERT INTO task_history (task_id, change_type, old_value, new_value) VALUES (2, 'CREATE', NULL, 'New Task Created');
GRANT SELECT ON task_history TO developer_user;
REVOKE DELETE ON tasks FROM developer_user;
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Finalizing milestone.');
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_name = 'Alpha Phase';