DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_system(user_id),
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES project_categories(category_id),
    is_archived BOOLEAN DEFAULT FALSE,
    meta_info TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users_system(user_id),
    role_name VARCHAR(100) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT TRUE,
    can_delete BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users_system (username, email) VALUES ('regular_user', 'user@example.com');

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS profile_url VARCHAR(500);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(50) DEFAULT 'dark';
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 1;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS display_name VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS timezone_offset VARCHAR(10);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS git_branch VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reminder_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_flagged BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_username ON users_system(username);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_user_email ON users_system(email);
CREATE INDEX idx_project_name ON projects(name);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_category_name ON project_categories(name);
CREATE INDEX idx_member_user ON project_members(user_id);

COMMENT ON TABLE users_system IS 'Stores information about application users';
COMMENT ON TABLE projects IS 'Main project definition table';
COMMENT ON TABLE project_tasks IS 'Task management table for projects';
COMMENT ON TABLE project_members IS 'Association between users and projects';
COMMENT ON TABLE project_categories IS 'Hierarchy of project types';
COMMENT ON COLUMN users_system.username IS 'Unique login handle';
COMMENT ON COLUMN projects.budget IS 'Financial budget for the project';
COMMENT ON COLUMN project_tasks.status IS 'Current status of the task';
COMMENT ON COLUMN project_members.role_name IS 'User role within the project';
COMMENT ON COLUMN project_categories.name IS 'Name of the category';