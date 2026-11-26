DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    user_metadata TEXT,
    profile_bio TEXT,
    preferred_timezone VARCHAR(50) DEFAULT 'UTC',
    account_status VARCHAR(20) DEFAULT 'pending'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_code VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    project_description TEXT,
    manager_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'planning'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0,
    difficulty_score INTEGER DEFAULT 1,
    task_category VARCHAR(100),
    status_tag VARCHAR(50) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_mode VARCHAR(20) DEFAULT 'internal'
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary_assignment BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN source_code_reference VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN vacation_schedule_id INTEGER;
INSERT INTO users (username, email, access_level) VALUES ('admin', 'admin@sys.local', 99);
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO tasks (title, project_id) VALUES ('Initial Database Setup', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started migration process.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
UPDATE users SET account_status = 'active' WHERE username = 'admin';
UPDATE projects SET status = 'active' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET status_tag = 'in-progress' WHERE title = 'Initial Database Setup';
UPDATE task_comments SET visibility_mode = 'public' WHERE content = 'Started migration process.';
UPDATE project_assignments SET allocation_percentage = 100 WHERE role_name = 'Owner';
INSERT INTO users (username, email, access_level) VALUES ('dev1', 'dev1@sys.local', 2);
INSERT INTO projects (project_name, budget) VALUES ('Legacy Cleanup', 15000.00);
INSERT INTO tasks (title, project_id) VALUES ('Cleanup Constraints', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Working on constraint cleanup.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Lead Dev');
ALTER TABLE users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE users ADD COLUMN alternative_email VARCHAR(255);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(2048);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN project_lead_notes TEXT;