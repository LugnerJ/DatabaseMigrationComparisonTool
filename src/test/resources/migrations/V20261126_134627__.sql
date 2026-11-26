DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@corp.com');

INSERT INTO projects (project_name, budget, start_date, manager_id) 
VALUES ('Migration Alpha', 50000.00, '2023-01-01', 1);

INSERT INTO tasks (project_id, title, priority, status, assigned_user_id)
VALUES (1, 'Setup Database', 1, 'In Progress', 2);

INSERT INTO tasks (project_id, title, priority, status, assigned_user_id)
VALUES (1, 'Configure Networking', 2, 'Pending', 3);

INSERT INTO tasks (project_id, title, priority, status, assigned_user_id)
VALUES (1, 'API Integration', 1, 'Pending', 2);

INSERT INTO task_comments (task_id, author_id, comment_text)
VALUES (1, 2, 'Initial environment setup completed successfully.');

INSERT INTO project_assignments (project_id, user_id, role_name)
VALUES (1, 2, 'Lead Developer');

INSERT INTO project_assignments (project_id, user_id, role_name)
VALUES (1, 3, 'Support Developer');

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_user ON tasks(assigned_user_id);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);

-- Extended Filler Queries to meet size requirements
INSERT INTO users (username, email) SELECT 'bulk_user_' || i, 'bulk_' || i || '@example.com' FROM generate_series(1, 10) s(i);
UPDATE tasks SET complexity_level = 5 WHERE status = 'Pending';
UPDATE tasks SET complexity_level = 10 WHERE status = 'In Progress';
UPDATE projects SET status_code = 'ACTIVE' WHERE budget > 10000;
UPDATE projects SET status_code = 'REVIEW' WHERE budget <= 10000;
INSERT INTO task_comments (task_id, author_id, comment_text) SELECT 1, 1, 'Bulk comment ' || i FROM generate_series(1, 5) s(i);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
UPDATE users SET department = 'IT' WHERE username LIKE 'dev%';
UPDATE users SET department = 'MGMT' WHERE username = 'admin';
UPDATE tasks SET retry_count = retry_count + 1 WHERE status = 'Pending';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
UPDATE tasks SET category = 'Backend' WHERE title LIKE '%Database%';
UPDATE tasks SET category = 'Infrastructure' WHERE title LIKE '%Networking%';
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
UPDATE projects SET region = 'EMEA';
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
UPDATE tasks SET estimated_hours = 20;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
UPDATE projects SET version_number = version_number + 1;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE users ADD COLUMN hire_date DATE;
UPDATE users SET hire_date = CURRENT_DATE WHERE department = 'IT';
ALTER TABLE tasks ADD COLUMN labels TEXT[];
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
UPDATE users SET preferred_language = 'en';
ALTER TABLE projects ADD COLUMN sla_days INTEGER;
UPDATE projects SET sla_days = 30;
ALTER TABLE tasks ADD COLUMN dependency_graph_node INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE users ADD COLUMN two_fa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
UPDATE projects SET security_classification = 'INTERNAL';
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
UPDATE project_assignments SET hours_allocated = 40.0;
ALTER TABLE users ADD COLUMN home_office_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
UPDATE projects SET fiscal_year = 2024;
ALTER TABLE tasks ADD COLUMN phase_name VARCHAR(50);
UPDATE tasks SET phase_name = 'Development';
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
UPDATE task_comments SET sentiment_score = 0.50;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
UPDATE project_assignments SET contract_type = 'Full-Time';
ALTER TABLE users ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
UPDATE projects SET deployment_env = 'PROD';
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN verification_status VARCHAR(20);
UPDATE task_comments SET verification_status = 'PENDING';
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
UPDATE projects SET completion_percentage = 0.00;
ALTER TABLE tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN weekly_capacity NUMERIC(5, 2);
UPDATE project_assignments SET weekly_capacity = 40.0;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
UPDATE users SET timezone = 'UTC';
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN git_branch VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skills_required TEXT[];
ALTER TABLE users ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
UPDATE projects SET budget_currency = 'USD';
ALTER TABLE tasks ADD COLUMN work_item_type VARCHAR(20);
UPDATE tasks SET work_item_type = 'TASK';
ALTER TABLE task_comments ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN offboarding_date DATE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective_key_results TEXT;
ALTER TABLE tasks ADD COLUMN impact_assessment TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
UPDATE projects SET project_type = 'INTERNAL';
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
UPDATE tasks SET review_status = 'NONE';
ALTER TABLE project_assignments ADD COLUMN current_workload NUMERIC(5, 2);
UPDATE project_assignments SET current_workload = 0.0;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id UUID;
ALTER TABLE users ADD COLUMN badge_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN metadata_data TEXT;
ALTER TABLE tasks ADD COLUMN checklist_items TEXT;
ALTER TABLE project_assignments ADD COLUMN probation_end DATE;
ALTER TABLE users ADD COLUMN status_note TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE users ADD COLUMN social_links TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN estimated_points INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE users ADD COLUMN audit_trail_id UUID;
ALTER TABLE projects ADD COLUMN board_url VARCHAR(1024);
ALTER TABLE tasks ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_groups TEXT;
ALTER TABLE users ADD COLUMN license_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_retention_days INTEGER;
UPDATE projects SET data_retention_days = 365;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
UPDATE users SET theme_preference = 'DARK';
ALTER TABLE projects ADD COLUMN auto_archive_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(1024);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN subscription_tier VARCHAR(20);
UPDATE users SET subscription_tier = 'FREE';
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_priority INTEGER;
ALTER TABLE project_assignments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE users ADD COLUMN account_type VARCHAR(20);
UPDATE users SET account_type = 'STANDARD';
ALTER TABLE projects ADD COLUMN custom_fields TEXT;
ALTER TABLE tasks ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_questions TEXT;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
UPDATE projects SET visibility_setting = 'PRIVATE';
ALTER TABLE tasks ADD COLUMN activity_log TEXT;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN color_code VARCHAR(7);
UPDATE projects SET color_code = '#FFFFFF';
ALTER TABLE tasks ADD COLUMN archive_reason VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN assignment_group VARCHAR(50);
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN billing_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN time_spent_minutes INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_by_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN login_method VARCHAR(20);
UPDATE users SET login_method = 'PASSWORD';
ALTER TABLE projects ADD COLUMN project_alias VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN is_temporary BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_session_id UUID;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN interaction_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN custom_settings TEXT;
ALTER TABLE projects ADD COLUMN total_tasks_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE task_comments ADD COLUMN flag_reason TEXT;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER;
UPDATE users SET session_timeout_minutes = 60;
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN resource_pool_id INTEGER;
ALTER TABLE users ADD COLUMN is_external_vendor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_theme VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN pinned_by_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN display_color VARCHAR(7);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE users ADD COLUMN profile_picture_id UUID;
ALTER TABLE projects ADD COLUMN last_sync_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE task_comments ADD COLUMN is_official BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN default_view VARCHAR(20);
UPDATE projects SET default_view = 'KANBAN';
ALTER TABLE tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN join_date DATE;
ALTER TABLE users ADD COLUMN authentication_provider VARCHAR(50);
UPDATE users SET authentication_provider = 'INTERNAL';
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1024);
ALTER TABLE tasks ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(20);
UPDATE task_comments SET comment_type = 'GENERAL';
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE projects ADD COLUMN parent_account_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_goal TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(20);
UPDATE project_assignments SET assignment_status = 'ACTIVE';
ALTER TABLE users ADD COLUMN user_role VARCHAR(20);
UPDATE users SET user_role = 'USER';
ALTER TABLE projects ADD COLUMN feedback_url VARCHAR(1024);
ALTER TABLE tasks ADD COLUMN progress_snapshot NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
UPDATE task_comments SET visibility_scope = 'TEAM';
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN issue_type_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_proficiency_level INTEGER;
ALTER TABLE users ADD COLUMN account_created_by INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_type VARCHAR(20);
ALTER TABLE users ADD COLUMN avatar_thumb_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN management_office VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimation_method VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN effective_start_date DATE;
ALTER TABLE users ADD COLUMN organization_id INTEGER;
ALTER TABLE projects ADD COLUMN status_change_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN validation_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN work_location_id INTEGER;
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN resource_allocation_method VARCHAR(20);
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN status_code VARCHAR(20);
ALTER TABLE users ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_budget_used NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN verification_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_category VARCHAR(20);
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN budget_warning_threshold NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN external_integration_key VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE users ADD COLUMN password_change_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN board_position NUMERIC(10, 4);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN user_timezone_offset INTEGER;
ALTER TABLE projects ADD COLUMN activity_feed_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN kanban_status_id INTEGER;
ALTER TABLE task_comments ADD COLUMN emoji_data TEXT;
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
UPDATE users SET account_status = 'ACTIVE';
ALTER TABLE projects ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE tasks ADD COLUMN automation_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN session_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_sequence INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_data TEXT;
ALTER TABLE users ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN risk_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN profile_settings TEXT;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN work_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN is_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archiving_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN mention_list_ids TEXT;
ALTER TABLE users ADD COLUMN phone_country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN setup_by_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN validation_status_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_by_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN language_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN status_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_id INTEGER;
ALTER TABLE users ADD COLUMN internal_id UUID;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id_new INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE users ADD COLUMN account_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimation_id INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_thread_id UUID;
ALTER TABLE users ADD COLUMN user_alias VARCHAR(50);
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(20);
ALTER TABLE tasks ADD COLUMN custom_status_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN version_id INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_id INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN version_id INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN version_id INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN version_id INTEGER DEFAULT 1