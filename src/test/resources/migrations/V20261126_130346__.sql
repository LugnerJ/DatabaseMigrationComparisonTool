DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    bio VARCHAR(500),
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    description TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(20),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE,
    description TEXT
);
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('dev_lead', 'dev@example.com', 'Lead Developer');
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Core Migration', 50000.00, 1);
INSERT INTO projects (project_name, budget, owner_id) VALUES ('UI Refactor', 25000.00, 2);
INSERT INTO project_members (project_id, user_id, role_name, access_level) VALUES (1, 1, 'Owner', 10);
INSERT INTO project_members (project_id, user_id, role_name, access_level) VALUES (2, 2, 'Lead', 5);
INSERT INTO project_tasks (project_id, title, status, priority, description) VALUES (1, 'Initial Schema Setup', 'COMPLETED', 1, 'Define core tables');
INSERT INTO project_tasks (project_id, title, status, priority, description) VALUES (1, 'User Table Logic', 'IN_PROGRESS', 2, 'Add constraints and defaults');
INSERT INTO project_tasks (project_id, title, status, priority, description) VALUES (2, 'CSS Framework Migration', 'PENDING', 3, 'Switch to modern framework');
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_members ALTER COLUMN role_name SET DATA TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN is_public SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE users RENAME COLUMN bio TO profile_description;
ALTER TABLE projects RENAME COLUMN budget TO total_budget;
ALTER TABLE project_tasks RENAME COLUMN due_date TO target_completion_date;
ALTER TABLE project_members RENAME COLUMN joined_at TO member_since;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN company_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN file_reference_path VARCHAR(512);
ALTER TABLE users ADD COLUMN email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN display_color VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN auto_archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;