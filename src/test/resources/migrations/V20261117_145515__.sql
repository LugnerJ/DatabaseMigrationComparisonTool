DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_type VARCHAR(50) DEFAULT 'standard',
    login_count INT DEFAULT 0,
    last_login TIMESTAMP,
    failed_attempts INT DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    department VARCHAR(100),
    office_location VARCHAR(100),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    budget NUMERIC(15, 2),
    created_by INT REFERENCES system_users(user_id),
    priority_level INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[]
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    assigned_to INT REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    complexity_score INT,
    progress_percentage INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES project_tasks(task_id),
    user_id INT NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
INSERT INTO system_users (username, email) VALUES ('admin_root', 'root@company.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Infrastructure', 500000.00, 'active');
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Initial Database Setup', 5);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS temp_verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_string VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS remote_tracking_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sensitivity_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS moderation_flag BOOLEAN DEFAULT FALSE;
INSERT INTO system_users (username, email) VALUES ('dev_lead', 'dev@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Lead', 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead');
UPDATE projects SET status = 'in_progress' WHERE project_id = 1;
UPDATE system_users SET login_count = login_count + 1 WHERE username = 'admin_root';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration process.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Migration initiated successfully.');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Migration', 150000.00, 'planning');
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (2, 'Legacy cleanup', 8);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Maintainer');
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_path TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linkedin_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS twitter_handle VARCHAR(100);
INSERT INTO system_users (username, email) VALUES ('manager_pro', 'manager@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Project', 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 3, 'Manager');
UPDATE system_users SET account_type = 'premium' WHERE username = 'manager_pro';
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_clearance_level INT DEFAULT 0;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reply_to_comment_id INT;
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Please ensure all tasks are documented.');
UPDATE project_tasks SET progress_percentage = 25 WHERE project_id = 1;
UPDATE project_tasks SET progress_percentage = 10 WHERE project_id = 2;
INSERT INTO system_users (username, email) VALUES ('support_bot', 'support@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Support', 'Bot');
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_group_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS read_by_everyone BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS internal_note_only BOOLEAN DEFAULT FALSE;
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 4, 'Legacy data imported.');
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_sort_order INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS original_task_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
INSERT INTO system_users (username, email) VALUES ('temp_tester', 'test@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'Test', 'User');
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS zone_availability VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS epic_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS signature_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS status_at_time VARCHAR(50);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 5, 'Verified deployment.');
UPDATE projects SET tags = ARRAY['urgent', 'production'] WHERE project_id = 1;
UPDATE projects SET tags = ARRAY['legacy', 'cleanup'] WHERE project_id = 2;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS api_key_hash VARCHAR(255);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS session_timeout_seconds INT DEFAULT 3600;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_verified_by INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_verified_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS font_style VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS text_color_hex VARCHAR(7);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (2, 'Finalize Documentation', 3);
UPDATE project_tasks SET progress_percentage = 100 WHERE task_id = 1;
UPDATE project_tasks SET progress_percentage = 45 WHERE task_id = 2;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ticket_priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS workflow_state VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_image_url VARCHAR(1024);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_work_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS retention_policy_years INT DEFAULT 5;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS max_weekly_hours INT DEFAULT 40;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_root';
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Ready for final review.');
UPDATE project_tasks SET workflow_state = 'completed' WHERE task_id = 1;
UPDATE project_tasks SET workflow_state = 'active' WHERE task_id = 2;
UPDATE project_tasks SET workflow_state = 'pending' WHERE task_id = 3;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lead_user_id INT REFERENCES system_users(user_id);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS github_issue_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS jira_ticket_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS pinned_by_user_id INT;
UPDATE projects SET project_lead_user_id = 2 WHERE project_id = 1;
UPDATE projects SET project_lead_user_id = 3 WHERE project_id = 2;
INSERT INTO system_users (username, email) VALUES ('backup_admin', 'backup@company.com');
UPDATE system_users SET is_active = FALSE WHERE username = 'temp_tester';