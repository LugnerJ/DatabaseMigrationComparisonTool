DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    security_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    internal_ref_id UUID
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP,
    metadata_info TEXT,
    archive_status BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(10)
);

CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP,
    parent_category_id INTEGER REFERENCES project_categories(category_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP,
    access_level INTEGER,
    notifications_enabled BOOLEAN DEFAULT TRUE,
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_department VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    progress_percentage INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocking_reason TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    task_type VARCHAR(50),
    reviewer_id INTEGER REFERENCES users(user_id)
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO migration_app_user;

ALTER TABLE users ADD COLUMN login_attempts_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE users ADD COLUMN temporary_token VARCHAR(255);
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE users ADD COLUMN billing_cycle_start DATE;
ALTER TABLE users ADD COLUMN verification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN contact_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line_one TEXT;
ALTER TABLE users ADD COLUMN address_city VARCHAR(100);
ALTER TABLE users ADD COLUMN address_zipcode VARCHAR(20);
ALTER TABLE users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN bio_length_limit INTEGER;
ALTER TABLE users ADD COLUMN is_verified_partner BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(50);
ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE users ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE users ADD COLUMN data_usage_consent BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN release_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN dependency_graph TEXT;
ALTER TABLE projects ADD COLUMN storage_bucket_uri TEXT;
ALTER TABLE projects ADD COLUMN encryption_key_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN sentiment_analysis_result TEXT;
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN automated_testing_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_frequency_goal VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_blob_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN access_control_list_data TEXT;
ALTER TABLE projects ADD COLUMN project_owner_backup_id INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN attached_files_manifest TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_weighting NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN visual_color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN recurring_pattern_definition TEXT;
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_link TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_modifier NUMERIC(3, 1);
ALTER TABLE project_tasks ADD COLUMN verification_step_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_close_after_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN legacy_system_migration_id VARCHAR(100)