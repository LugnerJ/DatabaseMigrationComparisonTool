DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    role_id INTEGER REFERENCES roles(role_id),
    last_login TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    key_name VARCHAR(100),
    key_value TEXT,
    created_by VARCHAR(100)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    role_assigned VARCHAR(100)
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO roles (role_name, access_level) VALUES ('Administrator', 10);
INSERT INTO roles (role_name, access_level) VALUES ('Editor', 5);
INSERT INTO roles (role_name, access_level) VALUES ('Viewer', 1);
INSERT INTO users (username, email, role_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO users (username, email, role_id) VALUES ('editor_user', 'editor@corp.com', 2);
INSERT INTO projects (project_code, project_name, manager_id, budget, status) VALUES ('P001', 'Data Migration', 1, 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_code, project_name, manager_id, budget, status) VALUES ('P002', 'System Audit', 2, 25000.00, 'PLANNING');
INSERT INTO project_metadata (project_id, key_name, key_value, created_by) VALUES (1, 'Environment', 'Production', 'admin_user');
INSERT INTO project_metadata (project_id, key_name, key_value, created_by) VALUES (1, 'Region', 'US-East', 'admin_user');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Define schema mappings', 1, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Run initial import', 2, 1);
INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (1, 'Need to verify constraints', 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (task_id, member_id, role_assigned) VALUES (1, 1, 'Lead Architect');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE roles ADD COLUMN description TEXT;
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE projects SET last_updated = CURRENT_TIMESTAMP WHERE project_code = 'P001';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE projects SET department = 'IT Engineering' WHERE project_code = 'P001';
UPDATE roles SET description = 'Full system access' WHERE role_name = 'Administrator';
UPDATE roles SET description = 'Content modification access' WHERE role_name = 'Editor';
UPDATE roles SET description = 'Read only access' WHERE role_name = 'Viewer';
INSERT INTO project_metadata (project_id, key_name, key_value, created_by) VALUES (2, 'Priority', 'High', 'editor_user');
INSERT INTO project_metadata (project_id, key_name, key_value, created_by) VALUES (2, 'Classification', 'Confidential', 'editor_user');
INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (2, 'Awaiting approval', 2);
INSERT INTO project_members (project_id, user_id) VALUES (2, 2);
INSERT INTO project_assignments (task_id, member_id, role_assigned) VALUES (2, 2, 'Compliance Officer');
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN designation VARCHAR(50);
UPDATE users SET preferred_language = 'EN' WHERE username = 'admin_user';
UPDATE projects SET is_archived = FALSE WHERE project_code = 'P001';
UPDATE project_metadata SET version_tag = 'v1.0' WHERE project_id = 1;
UPDATE task_comments SET is_private = TRUE WHERE comment_id = 1;
UPDATE project_members SET designation = 'Lead' WHERE member_id = 1;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_metadata ADD COLUMN data_format VARCHAR(20);
ALTER TABLE roles ADD COLUMN hierarchy_order INTEGER;
UPDATE users SET nickname = 'Boss' WHERE username = 'admin_user';
UPDATE projects SET priority_level = 1 WHERE project_code = 'P001';
UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE project_metadata SET data_format = 'JSON' WHERE metadata_id = 1;
UPDATE roles SET hierarchy_order = 1 WHERE role_name = 'Administrator';
UPDATE roles SET hierarchy_order = 2 WHERE role_name = 'Editor';
UPDATE roles SET hierarchy_order = 3 WHERE role_name = 'Viewer'