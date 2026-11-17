DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_read;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin');
INSERT INTO projects (name, description, budget, created_by) VALUES ('Database Migration', 'Migrating legacy data', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup Schema', 'Define tables and users', 10);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Validate Constraints', 'Check for referential integrity', 5);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Permission Review', 'Ensure least privilege', 8);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Performance Audit', 'Analyze execution plans', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Schema structure finalized');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting data population');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Constraints appear valid');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Users created successfully');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'public';
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT[];
ALTER TABLE users ADD COLUMN password_expiry DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(20) DEFAULT 'password';
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20) DEFAULT 'email';
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN approval_id INTEGER;
ALTER TABLE users ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN iteration_id INTEGER;
ALTER TABLE task_comments ADD COLUMN feedback_score INTEGER;
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE users ADD COLUMN language_code VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN edit_reason VARCHAR(255);
ALTER TABLE users ADD COLUMN signature TEXT;
ALTER TABLE projects ADD COLUMN legacy_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reference_number VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN interaction_log TEXT;
ALTER TABLE users ADD COLUMN status_message VARCHAR(255);
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN original_text TEXT;
ALTER TABLE users ADD COLUMN profile_privacy_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN delivery_status VARCHAR(20);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reminder_set BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN delivery_timestamp TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE users ADD COLUMN account_tier VARCHAR(20) DEFAULT 'free';
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN access_scope VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_analysis VARCHAR(20);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN project_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN external_link VARCHAR(500);
ALTER TABLE users ADD COLUMN api_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN metadata_data TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN archival_status VARCHAR(20)