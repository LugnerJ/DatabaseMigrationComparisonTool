DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_documents;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_editor;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_system(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users_system(id),
    deadline TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_system(id),
    access_level VARCHAR(50)
);
CREATE TABLE project_documents (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    file_name VARCHAR(255),
    file_path TEXT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    uploaded_by INTEGER REFERENCES users_system(id)
);
INSERT INTO users_system (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users_system (username, email, role) VALUES ('dev_user', 'dev@example.com', 'developer');
INSERT INTO projects (name, description, budget, start_date, end_date, owner_id) VALUES ('Alpha', 'Core System', 50000.00, '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (name, description, budget, start_date, end_date, owner_id) VALUES ('Beta', 'UI Overhaul', 25000.00, '2023-06-01', '2023-09-01', 1);
INSERT INTO project_tasks (project_id, title, details, priority, status, assigned_to, deadline) VALUES (1, 'Setup DB', 'Initialize schema', 1, 'DONE', 2, '2023-01-10');
INSERT INTO project_tasks (project_id, title, details, priority, status, assigned_to, deadline) VALUES (1, 'Auth Module', 'Implement OAuth', 2, 'IN_PROGRESS', 2, '2023-02-15');
INSERT INTO project_tasks (project_id, title, details, priority, status, assigned_to, deadline) VALUES (2, 'Dashboard', 'Redesign dashboard', 3, 'OPEN', 2, '2023-07-01');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 2, 'read_write');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (2, 2, 'read_only');
INSERT INTO project_documents (project_id, file_name, file_path, uploaded_by) VALUES (1, 'spec.pdf', '/docs/spec.pdf', 1);
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_documents TO project_manager;
GRANT SELECT ON projects TO project_editor;
GRANT SELECT, UPDATE ON project_tasks TO project_editor;
GRANT SELECT ON project_documents TO project_editor;
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_documents ADD COLUMN version_number INTEGER DEFAULT 1;
UPDATE projects SET is_archived = FALSE WHERE id = 1;
UPDATE projects SET budget = 55000.00 WHERE id = 1;
UPDATE project_tasks SET status = 'COMPLETED' WHERE status = 'DONE';
UPDATE project_tasks SET priority = 5 WHERE priority < 2;
INSERT INTO users_system (username, email, role) VALUES ('manager_user', 'mgr@example.com', 'manager');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 3, 'admin');
INSERT INTO project_documents (project_id, file_name, file_path, uploaded_by) VALUES (2, 'ui_mockup.png', '/docs/ui_mockup.png', 1);
ALTER TABLE users_system ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE users_system SET department = 'Engineering' WHERE username = 'dev_user';
UPDATE projects SET created_at = '2023-01-01 09:00:00' WHERE id = 1;
UPDATE project_tasks SET category = 'Backend' WHERE project_id = 1;
UPDATE project_tasks SET category = 'Frontend' WHERE project_id = 2;
GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager;
GRANT SELECT ON users_system TO project_editor;