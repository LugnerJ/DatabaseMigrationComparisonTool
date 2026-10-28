DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_reporter;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    full_name VARCHAR(200),
    department VARCHAR(100),
    office_location VARCHAR(100),
    biography TEXT,
    phone_number VARCHAR(50)
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_clearance INTEGER;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS failed_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS password_expiry DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS phase_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS registration_source VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_end_date DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS social_handle VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_units VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS archieved_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS milestone_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS acceptance_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_level VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS parent_milestone_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linked_id_provider VARCHAR(50);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS login_count INTEGER DEFAULT 0;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS sequence_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS verified_status BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS account_status VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS internal_ref_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS target_output_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS compliance_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS description_note TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_signature VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_visibility VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS session_timeout_mins INTEGER DEFAULT 30;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS launch_date DATE;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS cost_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_phone VARCHAR(50);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS owner_department VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS weight_factor DECIMAL(5,2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_verified_by INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS mention_list VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS signature_image_path TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS bio_metadata TEXT;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS industry_sector VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS milestone_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS rework_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS work_site_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS avatar_id VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS quarterly_plan_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS critical_path BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS flag_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_score INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE system_projects ADD COLUMN IF NOT EXISTS project_visibility_level VARCHAR(20)