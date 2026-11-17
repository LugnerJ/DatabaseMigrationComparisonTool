DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance_cents INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget INTEGER DEFAULT 0,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_to INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    is_primary BOOLEAN DEFAULT TRUE
);
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;
INSERT INTO users (username, email, full_name, account_balance_cents) VALUES ('admin', 'admin@sys.local', 'System Admin', 100000);
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Initial Project', 'System migration project', 50000, 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Setup DB', 'completed', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Configure Roles', 'in-progress', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Optimize Indexing', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Verify Constraints', 'pending', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration step completed successfully.');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 1, 100.00);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_score NUMERIC(3, 1);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN project_role_desc TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_metadata TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(50);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(20) DEFAULT 'password';
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN effective_date DATE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN compliance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 4);
ALTER TABLE project_members ADD COLUMN department_access_level INTEGER;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN temporary_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_comments ADD COLUMN browser_agent TEXT;
ALTER TABLE project_members ADD COLUMN project_manager_id INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN project_type_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN original_content TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(4, 2);
ALTER TABLE users ADD COLUMN email_notifications_frequency VARCHAR(20);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN execution_time_ms BIGINT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN social_login_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN primary_contact_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_pass BOOLEAN;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN user_group_id INTEGER;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_ticket_ref VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_members ADD COLUMN permission_set_id INTEGER;
ALTER TABLE users ADD COLUMN security_question_hash TEXT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN owner_team_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history_log TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN project_leader_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_status_label VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_members ADD COLUMN override_role_permissions BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN pinned_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(4, 2);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_group_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100)