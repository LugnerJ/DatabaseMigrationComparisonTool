DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    biography TEXT,
    preferred_language VARCHAR(5) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users_app(user_id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    metadata_info TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_app(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INT DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_app(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_type VARCHAR(50) DEFAULT 'feature'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users_app(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_app(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT DEFAULT 0,
    is_primary BOOLEAN DEFAULT TRUE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE users_app ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS nickname VARCHAR(50);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS account_type VARCHAR(20);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS failed_attempts INT DEFAULT 0;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS locked_until TIMESTAMP;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(100);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INT DEFAULT 3;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS arch_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repository_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deploy_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_sync_at TIMESTAMP;

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS estimated_hours INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS actual_hours INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_task_id INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS parent_task_id INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS color_label VARCHAR(10);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS quality_score INT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reply_to_comment_id INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS moderator_id INT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS report_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS client_visible BOOLEAN DEFAULT FALSE;

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS shift_id INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS location_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS skill_level INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS supervisor_id INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS compensation_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS certification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS leave_balance INT DEFAULT 0;