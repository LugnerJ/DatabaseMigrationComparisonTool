DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_comments;
DROP TABLE IF EXISTS project_attachments;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS project_history;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    full_name VARCHAR(255),
    phone_number VARCHAR(50),
    department VARCHAR(100),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    client_name VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    tag_list TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    target_date TIMESTAMP,
    reached_date TIMESTAMP,
    description TEXT,
    achieved BOOLEAN DEFAULT FALSE,
    milestone_type VARCHAR(50),
    required_approval BOOLEAN DEFAULT TRUE,
    reviewer_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_comments (
    comment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    parent_comment_id INTEGER,
    sentiment_score FLOAT,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_ref VARCHAR(255)
);

CREATE TABLE project_attachments (
    attachment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    file_name VARCHAR(255),
    file_path TEXT,
    uploaded_by INTEGER REFERENCES users(user_id),
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    file_size_bytes BIGINT,
    mime_type VARCHAR(100),
    checksum_hash VARCHAR(64),
    is_encrypted BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER,
    team_name VARCHAR(100),
    working_hours_per_week INTEGER,
    availability_status VARCHAR(50)
);

CREATE TABLE project_history (
    history_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    change_type VARCHAR(50),
    old_value TEXT,
    new_value TEXT,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    change_reason TEXT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    module_name VARCHAR(100),
    message TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_id INTEGER REFERENCES users(user_id),
    error_code INTEGER,
    stack_trace TEXT,
    component_name VARCHAR(100),
    execution_time_ms INTEGER
);

CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    meta_key VARCHAR(100),
    meta_value TEXT,
    updated_at TIMESTAMP,
    version_number INTEGER,
    is_public BOOLEAN,
    category_id INTEGER,
    archived BOOLEAN DEFAULT FALSE,
    data_format VARCHAR(20)
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users, projects, project_tasks, project_comments TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users ADD COLUMN security_level INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN temporary_token VARCHAR(255);
ALTER TABLE users ADD COLUMN token_expiry TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE users ADD COLUMN bio_text TEXT;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);