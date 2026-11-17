DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'user'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    status VARCHAR(20) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_log TEXT,
    changed_by INTEGER REFERENCES users(user_id),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO project_manager;
GRANT SELECT ON TABLE users TO developer;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO developer;
GRANT SELECT, INSERT ON TABLE task_history TO developer;
GRANT SELECT ON TABLE projects TO developer;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN profile_data TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_history ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_history ADD COLUMN audit_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN role_description VARCHAR(100);
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER;
ALTER TABLE task_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_assignments ADD COLUMN allocation_percentage INTEGER;
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('System Migration', 'Database structure update', 5000.00, 1);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Schema Refactor', 'in_progress', 10, 1);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Index Optimization', 'todo', 5, 1);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'User Management', 'todo', 8, 1);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Security Review', 'todo', 9, 1);
INSERT INTO tasks (project_id, title, status, priority, assigned_to) VALUES (1, 'Documentation', 'todo', 2, 1);
INSERT INTO task_history (task_id, change_log, changed_by, severity_level, audit_code) VALUES (1, 'Initialize task', 1, 'low', 'INIT01');
INSERT INTO task_history (task_id, change_log, changed_by, severity_level, audit_code) VALUES (1, 'Status changed to in progress', 1, 'medium', 'UPD01');
INSERT INTO task_history (task_id, change_log, changed_by, severity_level, audit_code) VALUES (2, 'Initialize task', 1, 'low', 'INIT02');
INSERT INTO task_history (task_id, change_log, changed_by, severity_level, audit_code) VALUES (2, 'Assigned to dev', 1, 'low', 'ASG02');
INSERT INTO task_history (task_id, change_log, changed_by, severity_level, audit_code) VALUES (3, 'Initialize task', 1, 'low', 'INIT03');
INSERT INTO task_history (task_id, change_log, changed_by, severity_level, audit_code) VALUES (3, 'Review required', 1, 'high', 'REV03');
INSERT INTO task_history (task_id, change_log, changed_by, severity_level, audit_code) VALUES (4, 'Initialize task', 1, 'low', 'INIT04');
INSERT INTO task_history (task_id, change_log, changed_by, severity_level, audit_code) VALUES (5, 'Initialize task', 1, 'low', 'INIT05');
INSERT INTO project_members (project_id, user_id, role_description, permissions_mask) VALUES (1, 1, 'Lead Architect', 7);
INSERT INTO task_assignments (task_id, assigned_user_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO task_assignments (task_id, assigned_user_id, allocation_percentage) VALUES (2, 1, 50);
INSERT INTO task_assignments (task_id, assigned_user_id, allocation_percentage) VALUES (3, 1, 75);
INSERT INTO task_assignments (task_id, assigned_user_id, allocation_percentage) VALUES (4, 1, 100);
INSERT INTO task_assignments (task_id, assigned_user_id, allocation_percentage) VALUES (5, 1, 25);