DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_reporter;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    full_name VARCHAR(500),
    bio TEXT,
    location VARCHAR(255),
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) NOT NULL UNIQUE,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 3,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    file_name VARCHAR(500) NOT NULL,
    file_size_bytes BIGINT,
    upload_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    resource_name VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100,
    assignment_type VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_reporter;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE system_users ADD COLUMN preference_theme VARCHAR(50) DEFAULT 'light';
ALTER TABLE system_users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE system_projects ADD COLUMN manager_id INTEGER;
ALTER TABLE system_projects ADD COLUMN department_code VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE system_projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN social_handle_twitter VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_handle_github VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE project_assignments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_reference VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN start_effective_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_effective_date DATE;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN is_primary_team BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN work_email_override VARCHAR(255);
ALTER TABLE project_members ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN room_number VARCHAR(20);
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN is_encrypted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN checksum_sha256 VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN uploaded_by_user_id INTEGER;
ALTER TABLE task_attachments ADD COLUMN storage_bucket_path TEXT;
ALTER TABLE task_attachments ADD COLUMN retention_days INTEGER DEFAULT 365;
ALTER TABLE task_attachments ADD COLUMN access_count INTEGER DEFAULT 0;