DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_worker;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_tier INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    date_of_birth DATE,
    timezone VARCHAR(50),
    language_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_admin;
GRANT SELECT ON system_users TO application_worker;
GRANT SELECT ON users_profiles TO application_worker;
GRANT SELECT, INSERT, UPDATE ON projects TO application_worker;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_worker;
GRANT SELECT, INSERT ON task_comments TO application_worker;
GRANT SELECT ON project_assignments TO application_worker;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO system_users (username, email) VALUES ('worker_one', 'worker1@system.local');
INSERT INTO projects (project_name, budget, status) VALUES ('Initial Migration Project', 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup Database Schema', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Configure User Roles', 'pending');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Schema created successfully');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS address_line_1 TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags VARCHAR(255)[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies INTEGER[];
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS preferred_theme VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS capacity_percentage INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS education_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS availability_status VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS session_timeout_mins INTEGER DEFAULT 30;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS primary_skill VARCHAR(100);