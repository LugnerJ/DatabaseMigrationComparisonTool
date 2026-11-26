DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    user_metadata JSON
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES users(user_id),
    field_name VARCHAR(100),
    old_value TEXT,
    new_value TEXT,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
GRANT SELECT ON users TO audit_user;
GRANT SELECT ON projects TO audit_user;
GRANT SELECT ON tasks TO audit_user;
GRANT SELECT ON task_comments TO audit_user;
GRANT SELECT ON task_history TO audit_user;
GRANT SELECT ON project_assignments TO audit_user;
INSERT INTO users (username, email, is_active, user_metadata) VALUES ('admin_user', 'admin@internal.com', TRUE, '{"role": "admin"}');
INSERT INTO projects (name, description, owner_id, status, budget) VALUES ('System Migration', 'Migrate all legacy data', 1, 'active', 50000.00);
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Initial Setup', 'Initialize databases', 10, 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration process now.');
INSERT INTO task_history (task_id, changed_by, field_name, old_value, new_value) VALUES (1, 1, 'status', 'pending', 'in_progress');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO users (username, email) VALUES ('junior_dev', 'dev@internal.com');
INSERT INTO projects (name, description, owner_id, status) VALUES ('Research Phase', 'Internal research project', 1, 'planned');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (2, 'Docs Analysis', 'Analyze documentation', 5, 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Will start soon.');
INSERT INTO task_history (task_id, changed_by, field_name, old_value, new_value) VALUES (2, 2, 'priority', '1', '5');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Developer');
INSERT INTO users (username, email) VALUES ('tester_one', 'test@internal.com');
INSERT INTO projects (name, description, owner_id, status) VALUES ('QA Testing', 'Testing phase', 1, 'active');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (3, 'Regression Tests', 'Run suite', 8, 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Running tests.');
INSERT INTO task_history (task_id, changed_by, field_name, old_value, new_value) VALUES (3, 3, 'status', 'new', 'todo');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 3, 'QA');
INSERT INTO users (username, email) VALUES ('data_analyst', 'analyst@internal.com');
INSERT INTO projects (name, description, owner_id, status) VALUES ('Reporting', 'Data analytics', 1, 'active');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (4, 'Summary Report', 'Create monthly report', 3, 'todo');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Drafting.');
INSERT INTO task_history (task_id, changed_by, field_name, old_value, new_value) VALUES (4, 4, 'title', 'Old', 'New');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (4, 4, 'Analyst');
INSERT INTO users (username, email) VALUES ('tech_lead', 'lead@internal.com');
INSERT INTO projects (name, description, owner_id, status) VALUES ('DevOps Overhaul', 'Infrastructure tasks', 1, 'active');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (5, 'Cloud Config', 'Update aws', 9, 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Configuring.');
INSERT INTO task_history (task_id, changed_by, field_name, old_value, new_value) VALUES (5, 5, 'status', 'init', 'in_progress');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (5, 5, 'Lead');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_history ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;