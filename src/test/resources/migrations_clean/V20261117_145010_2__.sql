DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name TEXT DEFAULT 'user',
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    phone_number TEXT,
    address_line TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    details_info TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'pending',
    manager_id INTEGER REFERENCES users_system(user_id),
    version_tag TEXT,
    internal_code TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level TEXT DEFAULT 'viewer',
    department TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_system TO app_user_admin;

GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON users_system TO app_user_read;

INSERT INTO users_system (username, email, role_name) VALUES ('admin_root', 'admin@sys.com', 'admin');
INSERT INTO users_system (username, email, role_name) VALUES ('reader_node', 'reader@sys.com', 'guest');
INSERT INTO users_system (username, email, role_name) VALUES ('tester_one', 'test1@sys.com', 'tester');
INSERT INTO users_system (username, email, role_name) VALUES ('tester_two', 'test2@sys.com', 'tester');
INSERT INTO users_system (username, email, role_name) VALUES ('auditor_one', 'audit1@sys.com', 'auditor');
INSERT INTO users_system (username, email, role_name) VALUES ('dev_ops', 'ops@sys.com', 'admin');

INSERT INTO projects (name, details_info, budget, status, version_tag, internal_code) VALUES ('Migration Alpha', 'Initial database setup', 50000.00, 'completed', 'v1.0.0', 'PROJ-001');
INSERT INTO projects (name, details_info, budget, status, version_tag, internal_code) VALUES ('Migration Beta', 'Secondary schema implementation', 75000.00, 'planned', 'v0.9.0', 'PROJ-002');
INSERT INTO projects (name, details_info, budget, status, internal_code) VALUES ('Internal Tools', 'Support utilities', 10000.00, 'active', 'PROJ-003');

INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (1, 'Setup Tables', 10, 'Create all core entity structures', 10);
INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (1, 'Assign Permissions', 9, 'Grant appropriate access to system users', 10);
INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (2, 'Security Audit', 8, 'Verify password constraints and user roles', 10);
INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (2, 'Review Logs', 5, 'Check system performance', 5);
INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (2, 'Clean Data', 4, 'Purge stale temporary entries', 5);
INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (2, 'Refactor', 3, 'Clean up duplicate code snippets', 5);
INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (2, 'Testing', 7, 'Perform unit tests on schema', 10);
INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (1, 'Indexing', 2, 'Create performance indexes', 5);
INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (3, 'Backup Script', 10, 'Automate DB dumps', 20);
INSERT INTO project_tasks (project_id, title, priority, details, estimated_hours) VALUES (3, 'Log Rotation', 5, 'Manage system disk space', 5);

INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'owner');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 2, 'viewer');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (2, 3, 'editor');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (2, 4, 'editor');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (3, 6, 'manager');

UPDATE users_system SET login_count = login_count + 1 WHERE username = 'admin_root';
UPDATE project_tasks SET actual_hours = (estimated_hours - 2) WHERE priority > 5;
UPDATE project_tasks SET is_archived = TRUE WHERE task_id = 1;