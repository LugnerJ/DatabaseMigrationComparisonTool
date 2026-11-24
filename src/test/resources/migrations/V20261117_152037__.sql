DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member',
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(100),
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    priority INTEGER,
    client_name VARCHAR(255),
    tags TEXT[]
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER,
    category VARCHAR(50),
    is_milestone BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    visibility VARCHAR(20) DEFAULT 'public'
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(50),
    is_primary_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, role, department) VALUES ('admin_user', 'admin@corp.com', 'admin', 'IT');
INSERT INTO users (username, email, role, department) VALUES ('dev_one', 'dev1@corp.com', 'developer', 'Engineering');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'System database refactor', 50000.00, 'active');
INSERT INTO tasks (project_id, title, details, category) VALUES (1, 'Refactor Auth', 'Rewrite authentication logic', 'Backend');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Starting the refactor process');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (1, 2, 'Contributor');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(128);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN environmental_setup_req BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(id);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN user_id SET NOT NULL;
INSERT INTO users (username, email, role, department) VALUES ('manager_one', 'm1@corp.com', 'manager', 'Operations');
INSERT INTO projects (name, description, budget, status) VALUES ('Beta Project', 'Market analysis', 12000.00, 'pending');
INSERT INTO tasks (project_id, title, details, category) VALUES (2, 'Data Fetch', 'Fetch metrics', 'Data');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (2, 3, 'Lead');
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE tasks SET difficulty_level = 5 WHERE category = 'Backend';
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE projects SET budget = budget * 1.10 WHERE status = 'active';
UPDATE task_comments SET content = 'Priority update' WHERE id = 1;
UPDATE users SET department = 'Management' WHERE username = 'manager_one';
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Requirement finalized');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (2, 2, 'Editor');
ALTER TABLE users RENAME COLUMN phone_number TO contact_number;
ALTER TABLE tasks RENAME COLUMN details TO description;
ALTER TABLE projects RENAME COLUMN manager_id TO project_lead_id;
ALTER TABLE projects RENAME COLUMN client_name TO corporate_client;
ALTER TABLE task_comments RENAME COLUMN author_id TO creator_id;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN lockout_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN storage_bucket_path VARCHAR(255);
INSERT INTO users (username, email, role, department) VALUES ('guest', 'guest@corp.com', 'guest', 'General');
INSERT INTO projects (name, description, budget, status) VALUES ('Maintenance', 'Routine fixes', 1000.00, 'ongoing');
INSERT INTO tasks (project_id, title, description, category) VALUES (3, 'Log Cleanup', 'Remove old logs', 'Maintenance');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (3, 4, 'Viewer');
UPDATE users SET is_active = FALSE WHERE username = 'guest';
UPDATE tasks SET is_archived = TRUE WHERE title = 'Log Cleanup';
UPDATE projects SET storage_bucket_path = '/s3/bucket/main' WHERE id = 3;
UPDATE task_comments SET edited_at = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE users SET login_attempts = 0 WHERE username = 'admin_user';
UPDATE projects SET compliance_standard = 'ISO-27001' WHERE id = 1;
UPDATE tasks SET complexity_score = 3 WHERE id = 2;
UPDATE tasks SET reviewer_id = 3 WHERE id = 1;
UPDATE project_assignments SET is_primary_lead = TRUE WHERE user_id = 3;
UPDATE users SET department = 'Infrastructure' WHERE username = 'dev_one';