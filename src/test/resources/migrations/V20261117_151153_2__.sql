DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_service;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE,
    severity_level VARCHAR(20) DEFAULT 'medium'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES app_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_logged INTEGER DEFAULT 0
);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO app_users (username, email, account_level) VALUES ('admin_user', 'admin@internal.corp', 99);
INSERT INTO app_users (username, email, account_level) VALUES ('dev_user', 'dev@internal.corp', 1);

INSERT INTO projects (project_name, description, budget, status) VALUES ('Alpha Core', 'Main system architecture', 50000.00, 'in_progress');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Beta UI', 'Frontend overhaul', 25000.00, 'planned');

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema Design', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'API Endpoints', 80);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Design Mockups', 20);

ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_log_active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN internal_rank VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_assignments ADD COLUMN comment_history TEXT;

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Root account holder');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Project Manager');
INSERT INTO task_assignments (task_id, user_id, hours_logged) VALUES (1, 1, 10);

-- Extended configuration for indexes
CREATE INDEX idx_user_username ON app_users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_assignments_user ON task_assignments(user_id);
CREATE INDEX idx_user_email ON app_users(email);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_profiles_user ON user_profiles(user_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_assignments_task ON task_assignments(task_id);
CREATE INDEX idx_tasks_severity ON tasks(severity_level);
CREATE INDEX idx_users_active ON app_users(is_active);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_users_account_lvl ON app_users(account_level);

-- Finalizing system settings
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE app_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE app_users ADD COLUMN security_question TEXT;
ALTER TABLE app_users ADD COLUMN security_answer TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_link TEXT;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE task_assignments ADD COLUMN status_code INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE projects ADD COLUMN git_repository_link TEXT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE app_users ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE app_users ADD COLUMN timezone_offset INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN theme_setting VARCHAR(20) DEFAULT 'light';
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(50)