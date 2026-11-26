DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS editor_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft',
    priority INTEGER DEFAULT 1,
    category VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE,
    version_number INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER DEFAULT 0,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(100),
    tags TEXT[],
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_members TO editor_user;
GRANT SELECT ON users TO editor_user;
INSERT INTO users (username, email, profile_bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO users (username, email, profile_bio) VALUES ('editor', 'editor@sys.local', 'Content Editor');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Alpha Project', 'Initial development phase', 50000.00, 'active');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Beta Project', 'Market research phase', 25000.00, 'active');
INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 2, 'manager', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, estimated_hours) VALUES (1, 2, 'Setup Infrastructure', 'Provision servers and database', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, estimated_hours) VALUES (1, 2, 'Database Design', 'Define schemas and relations', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, estimated_hours) VALUES (2, 2, 'Competitor Analysis', 'Review top 10 competitors', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, estimated_hours) VALUES (2, 1, 'Budget Planning', 'Outline financial requirements', 10);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_tracker INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE project_tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN MFA_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN team_capacity INTEGER;
ALTER TABLE projects ADD COLUMN growth_index NUMERIC(10, 4);
ALTER TABLE project_tasks ADD COLUMN source_repository VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN issue_reference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_expiry TIMESTAMP;
ALTER TABLE project_members ADD COLUMN team_id INTEGER;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_members ADD COLUMN location_region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN working_hours_weekly INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(30);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN escalation_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id UUID;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN security_question_answer TEXT;
ALTER TABLE users ADD COLUMN fallback_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN next_occurrence TIMESTAMP;
ALTER TABLE project_members ADD COLUMN remote_access_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE users ADD COLUMN user_group_id INTEGER;
ALTER TABLE users ADD COLUMN company_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_close_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN skills_array TEXT[];
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN profile_picture_id INTEGER;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE projects ADD COLUMN custom_metadata_json TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_log_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_flags INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_provider_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN terraform_state_path TEXT;
ALTER TABLE project_tasks ADD COLUMN log_file_path TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_members ADD COLUMN direct_report_id INTEGER;
ALTER TABLE users ADD COLUMN license_key VARCHAR(100);
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN api_key_hashed VARCHAR(255);
ALTER TABLE projects ADD COLUMN webhook_url TEXT;
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN ip_whitelist TEXT;
ALTER TABLE project_members ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE users ADD COLUMN privacy_settings_mask INTEGER;
ALTER TABLE users ADD COLUMN data_usage_consent BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_manager VARCHAR(255)