DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    phone_number VARCHAR(20),
    department_code VARCHAR(10),
    access_level INTEGER DEFAULT 1,
    theme_setting VARCHAR(50) DEFAULT 'light',
    notification_flag BOOLEAN DEFAULT FALSE,
    avatar_url TEXT,
    employee_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES user_profiles(user_id),
    priority_level INTEGER,
    client_name VARCHAR(255),
    internal_ref_code VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    category_label VARCHAR(100),
    archive_status BOOLEAN DEFAULT FALSE,
    version_number INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_date DATE,
    contribution_score INTEGER DEFAULT 0,
    is_lead BOOLEAN DEFAULT FALSE,
    department_unit VARCHAR(100),
    workspace_loc VARCHAR(50),
    access_token TEXT,
    permission_scope TEXT,
    added_by_user INTEGER,
    status_flag VARCHAR(20),
    notes TEXT,
    last_review_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    deadline TIMESTAMP,
    status VARCHAR(50),
    difficulty_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    milestone_id INTEGER,
    feedback_provided BOOLEAN DEFAULT FALSE,
    created_by INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    comment_text TEXT,
    post_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_mode VARCHAR(20),
    attachment_ref TEXT,
    reply_to_comment_id INTEGER,
    reaction_score INTEGER DEFAULT 0,
    sentiment_rating INTEGER,
    is_pinned BOOLEAN DEFAULT FALSE,
    read_receipt_count INTEGER DEFAULT 0,
    system_log_info TEXT,
    client_visible BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completion_date TIMESTAMP,
    status_code INTEGER,
    hours_allocated INTEGER,
    manager_id INTEGER,
    is_verified BOOLEAN DEFAULT FALSE,
    priority_order INTEGER,
    task_phase VARCHAR(50),
    resource_type VARCHAR(50),
    workflow_step VARCHAR(50),
    audit_trail TEXT,
    last_updated TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON user_profiles, projects, project_tasks TO app_user;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_index FLOAT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS external_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score FLOAT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS security_clearance VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billing_rate NUMERIC(10,2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS ip_address_whitelist TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_hash TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS author_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS authentication_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS financial_quarter VARCHAR(10);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS auto_escalation BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS moderation_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocation_percent FLOAT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS password_expiry_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS sustainability_score INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS requirement_specs TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS flag_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS overtime_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_profile_link TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS geo_region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_start_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS testing_protocol_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS shift_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS revenue_forecast NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS team_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS daily_limit INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS activity_log_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_link TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS efficiency_rating FLOAT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS account_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_sequence INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_cost_base NUMERIC(10,2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS office_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_mime_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_phase_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_link TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS primary_skill VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blockers_list TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS comment_hash TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS task_weight INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_color VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_frequency VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_end_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automation_script_path TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS work_order_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_question_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS strategic_alignment_score INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS manager_approval_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS subtask_parent_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS client_feedback_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS custom_data_fields TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_classification VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS skill_proficiency_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resource_requirement_json TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS auto_notify BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS market_segment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_training_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS user_agent_info TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS hardware_token_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_count INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_cost NUMERIC(12,2);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS version_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assignment_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone_offset INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_audit_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS onboarding_step_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_matrix_score INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS read_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS secondary_resource_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS newsletter_subscription BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS reporting_currency VARCHAR(5);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS home_branch_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_log_summary TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS employment_start_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_color_theme VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS git_branch_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS system_event_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS task_deadline_buffer INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_contract_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS internal_scorecard_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_api_reference TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS validation_timestamp TIMESTAMP;