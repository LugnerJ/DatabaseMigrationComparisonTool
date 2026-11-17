DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    bio TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(255),
    department VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT INSERT, UPDATE ON project_tasks, task_comments TO developer_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS internal_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS external_ref INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS skills TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@enterprise.com');
INSERT INTO projects (name, description, status) VALUES ('Alpha Project', 'Initial development phase', 'in_progress');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Schema Setup', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Authentication Module', 4);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration script deployed.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Waiting for security approval.');
INSERT INTO project_assignments (project_id, user_id, is_lead) VALUES (1, 1, TRUE);
ALTER TABLE system_users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(255);
ALTER TABLE projects RENAME TO enterprise_projects;
ALTER TABLE enterprise_projects RENAME TO projects;
ALTER TABLE system_users RENAME COLUMN username TO login_name;
ALTER TABLE system_users RENAME COLUMN login_name TO username;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS metadata TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS certification_list TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_rights VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS expiry_date TIMESTAMP WITH TIME ZONE;
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@company.com');
INSERT INTO user_profiles (user_id, bio, job_title) VALUES (2, 'Backend developer', 'Senior Engineer');
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE project_tasks SET is_urgent = TRUE WHERE priority > 3;
UPDATE system_users SET is_active = FALSE WHERE username = 'old_user_entry';