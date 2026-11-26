DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_v1;
CREATE USER application_user_v1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget DECIMAL(15, 2),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user_v1;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO application_user_v1;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user_v1;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO application_user_v1;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO application_user_v1;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO projects (project_name, owner_id, status) VALUES ('Initial Project', 1, 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Setup Database', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Define Schema', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Implement Migrations', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Configure Roles', 4);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Testing', 5);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN department_access VARCHAR(50);
INSERT INTO users (username, email, bio, phone_number, department) VALUES ('dev_one', 'dev1@system.local', 'Backend Developer', '555-0101', 'Engineering');
INSERT INTO users (username, email, bio, phone_number, department) VALUES ('dev_two', 'dev2@system.local', 'Frontend Developer', '555-0102', 'Engineering');
INSERT INTO users (username, email, bio, phone_number, department) VALUES ('qa_one', 'qa1@system.local', 'QA Specialist', '555-0103', 'Quality Assurance');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'Tester');
UPDATE tasks SET estimated_hours = 10, actual_hours = 8 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 20, actual_hours = 15 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 30, actual_hours = 25 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 5, actual_hours = 4 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 5;
INSERT INTO projects (project_name, owner_id, status, version_number) VALUES ('Secondary Project', 1, 'planned', 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Draft Requirements', 1, 15);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Design Architecture', 2, 25);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Stakeholder Review', 3, 5);
ALTER TABLE users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
INSERT INTO users (username, email, bio) VALUES ('guest_user', 'guest@system.local', 'Temp User');
UPDATE users SET internal_id = 'UID-' || user_id;
UPDATE projects SET category = 'Operations' WHERE project_id = 1;
UPDATE projects SET category = 'Innovation' WHERE project_id = 2;
UPDATE tasks SET tags = 'Infrastructure' WHERE task_id = 1;
UPDATE tasks SET tags = 'Documentation' WHERE task_id = 2;
UPDATE tasks SET tags = 'Core' WHERE task_id = 3;
UPDATE tasks SET tags = 'Admin' WHERE task_id = 4;
UPDATE tasks SET tags = 'Verification' WHERE task_id = 5;
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Backend');
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN modified_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN modified_by_user_id INTEGER;
UPDATE projects SET created_by_user_id = 1;
UPDATE tasks SET created_by_user_id = 1;
INSERT INTO users (username, email, bio) VALUES ('manager_user', 'manager@system.local', 'Project Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 5, 'Project Manager');
UPDATE tasks SET dependency_task_id = 1 WHERE task_id = 2;
UPDATE tasks SET dependency_task_id = 2 WHERE task_id = 3;
UPDATE tasks SET dependency_task_id = 3 WHERE task_id = 4;
UPDATE tasks SET dependency_task_id = 4 WHERE task_id = 5;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN lock_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN can_export BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN can_delete BOOLEAN DEFAULT FALSE;
UPDATE project_members SET permissions_mask = 7, can_export = TRUE, can_delete = TRUE WHERE role_name = 'Manager';
UPDATE project_members SET permissions_mask = 3, can_export = FALSE, can_delete = FALSE WHERE role_name = 'Developer';
UPDATE project_members SET permissions_mask = 1, can_export = TRUE, can_delete = FALSE WHERE role_name = 'Tester';
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
UPDATE tasks SET is_milestone = TRUE WHERE task_id = 3;
UPDATE tasks SET is_milestone = TRUE WHERE task_id = 5;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 10;
ALTER TABLE projects ADD COLUMN color_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN color_code VARCHAR(10);
UPDATE projects SET color_code = '#FF0000' WHERE project_id = 1;
UPDATE projects SET color_code = '#00FF00' WHERE project_id = 2;
UPDATE tasks SET color_code = '#AAAAAA';
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE users ADD COLUMN signature_text TEXT;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE tasks SET complexity_score = 8 WHERE task_id = 2;
UPDATE tasks SET complexity_score = 13 WHERE task_id = 3;
UPDATE tasks SET complexity_score = 2 WHERE task_id = 4;
UPDATE tasks SET complexity_score = 21 WHERE task_id = 5;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN password_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN contract_id INTEGER;
ALTER TABLE projects ADD COLUMN billing_rate DECIMAL(10, 2);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN access_end TIMESTAMP WITH TIME ZONE;
UPDATE project_members SET access_start = CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE users ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN team_capacity_percent INTEGER;
ALTER TABLE projects ADD COLUMN resource_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
UPDATE tasks SET story_points = 1 WHERE task_id = 1;
UPDATE tasks SET story_points = 2 WHERE task_id = 2;
UPDATE tasks SET story_points = 3 WHERE task_id = 3;
UPDATE tasks SET story_points = 5 WHERE task_id = 4;
UPDATE tasks SET story_points = 8 WHERE task_id = 5;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users ADD COLUMN terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_retention_days INTEGER DEFAULT 365;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
UPDATE tasks SET review_status = 'Pending';
ALTER TABLE project_members ADD COLUMN escalation_contact_id INTEGER;
ALTER TABLE project_members ADD COLUMN display_order INTEGER;
ALTER TABLE users ADD COLUMN login_ip_restriction VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN sync_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN attachments_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN file_size_limit_mb INTEGER DEFAULT 50;
ALTER TABLE project_members ADD COLUMN temporary_access_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN last_active_date TIMESTAMP WITH TIME ZONE;
UPDATE project_members SET last_active_date = CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN is_bot BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN api_key_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN default_view_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_budget DECIMAL(15, 2);
ALTER TABLE tasks ADD COLUMN actual_cost DECIMAL(15, 2);
ALTER TABLE project_members ADD COLUMN override_permissions BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN isolation_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
UPDATE project_members SET manager_id = 1 WHERE role_name != 'Manager';
ALTER TABLE users ADD COLUMN display_name VARCHAR(255);
ALTER TABLE users ADD COLUMN bio_summary VARCHAR(500);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN flag_color VARCHAR(10);
ALTER TABLE tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN temp_password_set BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN tags_array VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE tasks ADD COLUMN effort_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN workspace_id INTEGER;
ALTER TABLE project_members ADD COLUMN user_group_id INTEGER;
ALTER TABLE users ADD COLUMN organization_id INTEGER;
ALTER TABLE users ADD COLUMN user_role_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_contribution_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN peer_review_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN public_profile_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN show_status_online BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN activity_stream_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN notification_channel VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN auto_close_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN status_update_frequency VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_picture_id VARCHAR(100);
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN hidden_by_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_level_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN last_login_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN verified_user BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN account_tier VARCHAR(20);
ALTER TABLE users ADD COLUMN date_joined DATE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_members ADD COLUMN custom_role_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
UPDATE users SET date_joined = CURRENT_DATE;
UPDATE projects SET completion_percentage = 0;
UPDATE tasks SET urgency_level = 3;
UPDATE project_members SET custom_role_id = 0;
VACUUM ANALYZE users;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE project_members;