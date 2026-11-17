DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    cost_center VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(id),
    rank_level INT DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES users_profiles(user_id)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    assignee_id INT REFERENCES users_profiles(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    file_path TEXT NOT NULL,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    file_size_bytes BIGINT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users_profiles(user_id),
    comment_body TEXT,
    is_public BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_description TEXT,
    hours_allocated INT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_attachments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app;

GRANT SELECT ON TABLE departments TO auditor_user;
GRANT SELECT ON TABLE users_profiles TO auditor_user;
GRANT SELECT ON TABLE projects TO auditor_user;
GRANT SELECT ON TABLE tasks TO auditor_user;
GRANT SELECT ON TABLE task_attachments TO auditor_user;
GRANT SELECT ON TABLE task_comments TO auditor_user;
GRANT SELECT ON TABLE project_assignments TO auditor_user;

ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN employee_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN original_text TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN access_level INT;
ALTER TABLE task_attachments ADD COLUMN content_type VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(64);
ALTER TABLE task_attachments ADD COLUMN uploader_ip VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimate_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_id INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN manager_notes TEXT;
ALTER TABLE task_attachments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN storage_bucket VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN retention_days INT;
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE users_profiles ADD COLUMN termination_date DATE;
ALTER TABLE users_profiles ADD COLUMN supervisor_id INT;
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_ref_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_impact INT;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;
ALTER TABLE task_comments ADD COLUMN signature TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN billing_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN access_key VARCHAR(128);
ALTER TABLE task_attachments ADD COLUMN version_major INT DEFAULT 1;