DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS auditor_usr;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_usr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_date TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INT DEFAULT 0,
    user_role VARCHAR(20) DEFAULT 'standard'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    owner_user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    biography TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    postal_code VARCHAR(10),
    country_code CHAR(2)
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    project_description TEXT,
    start_date DATE,
    estimated_completion_date DATE,
    project_budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    created_by_user_id INT REFERENCES system_users(user_id)
);
CREATE TABLE user_projects (
    mapping_id SERIAL PRIMARY KEY,
    assigned_user_id INT REFERENCES system_users(user_id),
    assigned_project_id INT REFERENCES system_projects(project_id),
    access_level VARCHAR(20),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES system_projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    task_priority INT DEFAULT 1,
    assigned_to_user_id INT REFERENCES system_users(user_id),
    task_status VARCHAR(20),
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_user_id INT REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    is_pinned BOOLEAN DEFAULT FALSE,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES system_users(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_svc;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_usr;
ALTER TABLE system_users ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE system_projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE user_projects ADD COLUMN is_primary_owner BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_level INT;
ALTER TABLE system_users ADD COLUMN display_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN client_identifier VARCHAR(50);
ALTER TABLE user_projects ADD COLUMN invite_token VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT;
ALTER TABLE system_users ADD COLUMN preferred_language CHAR(5);
ALTER TABLE user_profiles ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE system_projects ADD COLUMN internal_priority_rank INT;
ALTER TABLE user_projects ADD COLUMN permission_set_id INT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT REFERENCES system_users(user_id);
ALTER TABLE system_users ADD COLUMN authentication_provider VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN social_media_url TEXT;
ALTER TABLE system_projects ADD COLUMN project_tags TEXT;
ALTER TABLE user_projects ADD COLUMN access_granted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);