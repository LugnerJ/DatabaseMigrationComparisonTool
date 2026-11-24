DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS api_user;

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    job_title VARCHAR(100),
    hire_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITHOUT TIME ZONE,
    assigned_to INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE api_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON users_profiles TO manager_role;

GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT SELECT ON projects TO api_user;
GRANT SELECT ON tasks TO api_user;

INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'Initial database migration phase', 50000.00);
INSERT INTO projects (name, description, budget) VALUES ('Migration Beta', 'Secondary integration phase', 75000.50);
INSERT INTO projects (name, description, budget) VALUES ('Migration Gamma', 'Legacy data cleanup', 12000.00);
INSERT INTO projects (name, description, budget) VALUES ('Infrastructure Cleanup', 'Removing redundant schemas', 5000.00);
INSERT INTO projects (name, description, budget) VALUES ('Security Audit', 'Reviewing user roles and grants', 20000.00);
INSERT INTO users_profiles (username, email, first_name, last_name, job_title) VALUES ('admin_user', 'admin@company.com', 'System', 'Admin', 'Chief Technology Officer');
INSERT INTO users_profiles (username, email, first_name, last_name, job_title) VALUES ('dev_one', 'dev1@company.com', 'John', 'Developer', 'Software Engineer');
INSERT INTO users_profiles (username, email, first_name, last_name, job_title) VALUES ('dev_two', 'dev2@company.com', 'Jane', 'Coder', 'Senior Developer');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Schema Creation', 'Define core tables for migration', 1, 'in_progress');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (1, 'Role Definition', 'Implement RBAC hierarchy', 2, 'todo');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (2, 'API Integration', 'Connect to external endpoints', 1, 'todo');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (2, 'Data Sync', 'Synchronize legacy datasets', 3, 'todo');
INSERT INTO tasks (project_id, title, description, priority, status) VALUES (3, 'Sanitization', 'Remove illegal characters from fields', 2, 'done');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Started working on the primary table structures.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Make sure to include constraints for all FKs.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Ensure roles follow the least privilege principle.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'API documentation is still pending review.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Security audit looks promising so far.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 1, 'Auditor');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 3, 'Engineer');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2) DEFAULT 0.0;
ALTER TABLE users_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';