DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    failed_login_attempts INTEGER DEFAULT 0,
    mfa_enabled BOOLEAN DEFAULT FALSE,
    company_name VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_app(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    project_status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    client_contact VARCHAR(255),
    documentation_link VARCHAR(1000)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to_id INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    tags TEXT[],
    created_by_id INTEGER REFERENCES users_app(user_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    access_level VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_username ON users_app(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;

ALTER TABLE users_app ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_app ADD COLUMN department VARCHAR(100);
ALTER TABLE users_app ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users_app ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_app ADD COLUMN manager_id INTEGER;
ALTER TABLE users_app ADD COLUMN hire_date DATE;
ALTER TABLE users_app ADD COLUMN status_code VARCHAR(10);
ALTER TABLE users_app ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users_app ADD COLUMN secret_question VARCHAR(255);
ALTER TABLE users_app ADD COLUMN secret_answer_hash VARCHAR(255);
ALTER TABLE users_app ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users_app ADD COLUMN token_expires_at TIMESTAMP WITH TIME ZONE;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN review_summary TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);

ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(1000);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;

ALTER TABLE task_assignments ADD COLUMN notify_on_change BOOLEAN DEFAULT TRUE;
ALTER TABLE task_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE task_assignments ADD COLUMN task_specific_notes TEXT;
ALTER TABLE task_assignments ADD COLUMN availability_percent INTEGER DEFAULT 100;

ALTER TABLE project_members ADD COLUMN can_invite_others BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN can_delete_tasks BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN can_edit_budget BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(20);

INSERT INTO users_app (username, email, company_name) VALUES ('admin_sys', 'admin@corp.com', 'CoreCorp');
INSERT INTO projects (project_name, owner_id) VALUES ('Alpha Project', 1);
INSERT INTO tasks (title, project_id, created_by_id) VALUES ('Initialize System', 1, 1);
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'admin');