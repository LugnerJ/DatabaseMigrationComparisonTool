DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS department_groups;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS user_preferences;
DROP TABLE IF EXISTS application_metadata;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_user_01;
DROP ROLE IF EXISTS worker_user_02;
CREATE TABLE department_groups (
    id SERIAL PRIMARY KEY,
    group_name VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_type VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES system_users(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INT,
    status VARCHAR(50),
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES system_users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    user_id INT REFERENCES system_users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_details TEXT,
    actor_name VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_configurations (
    id SERIAL PRIMARY KEY,
    config_key VARCHAR(100) UNIQUE,
    config_value VARCHAR(500),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_preferences (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES system_users(id),
    theme_preference VARCHAR(50),
    notifications_enabled BOOLEAN DEFAULT TRUE
);
CREATE TABLE application_metadata (
    id SERIAL PRIMARY KEY,
    version_id VARCHAR(50),
    build_info TEXT,
    environment_name VARCHAR(50)
);
CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER worker_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER worker_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT analyst_role TO worker_user_01;
GRANT manager_role TO worker_user_02;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20) DEFAULT 'DRAFT';
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance INT DEFAULT 0;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_users ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE system_users ADD COLUMN department_id INT;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE user_preferences ADD COLUMN language_code VARCHAR(10);
ALTER TABLE user_preferences ADD COLUMN timezone VARCHAR(100);
ALTER TABLE user_preferences ADD COLUMN avatar_url VARCHAR(1000);
ALTER TABLE user_preferences ADD COLUMN show_analytics BOOLEAN DEFAULT FALSE;
ALTER TABLE user_preferences ADD COLUMN auto_save_interval INT DEFAULT 300;
ALTER TABLE department_groups ADD COLUMN parent_group_id INT;
ALTER TABLE department_groups ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE department_groups ADD COLUMN head_user_id INT;
ALTER TABLE department_groups ADD COLUMN office_location VARCHAR(200);
ALTER TABLE department_groups ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE application_metadata ADD COLUMN release_date DATE;
ALTER TABLE application_metadata ADD COLUMN patch_number INT DEFAULT 0;
ALTER TABLE application_metadata ADD COLUMN feature_flags TEXT;
ALTER TABLE application_metadata ADD COLUMN min_db_version VARCHAR(20);
ALTER TABLE application_metadata ADD COLUMN developer_contact VARCHAR(255)