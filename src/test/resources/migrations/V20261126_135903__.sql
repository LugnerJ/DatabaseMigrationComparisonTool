DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    timezone VARCHAR(100) DEFAULT 'UTC',
    language_code VARCHAR(10) DEFAULT 'en',
    phone_number VARCHAR(50),
    bio TEXT,
    profile_picture_url VARCHAR(500)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users_system(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft',
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_code VARCHAR(10),
    archive_status BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    notifications_enabled BOOLEAN DEFAULT TRUE,
    daily_digest BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    effort_hours INT,
    severity_level INT,
    is_completed BOOLEAN DEFAULT FALSE,
    completed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    category VARCHAR(100),
    tags TEXT,
    version_number INT DEFAULT 1,
    reference_id VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS full_legal_name VARCHAR(511);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS verification_token VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS verified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS login_history_count INT DEFAULT 0;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS ip_address_last VARCHAR(45);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS mfa_secret VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS security_question_1 VARCHAR(500);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS security_answer_1 VARCHAR(500);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS security_question_2 VARCHAR(500);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS security_answer_2 VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_iso VARCHAR(3);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_spent NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS metadata_config TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tracking_pixel_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_storage_bucket VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachments_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS comment_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_comment_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_alpha VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_beta VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_gamma VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_delta VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_epsilon VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_log_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS execution_log_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS platform_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deploy_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS release_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS build_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS epic_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS story_points INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS impact_score INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS business_value INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS kpi_target_value NUMERIC(15, 4);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS kpi_actual_value NUMERIC(15, 4);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS kpi_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS data_source_origin VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS data_processing_pipeline VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS data_validation_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cache_key_hash VARCHAR(128);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ttl_seconds INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS compression_algorithm VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS privacy_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS retention_policy_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS owner_org_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS access_control_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feature_flag_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS experimental_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS beta_tester_group_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_received_text TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS satisfaction_score INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS troubleshooting_steps TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS support_ticket_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS related_articles_ids TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS branch_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS commit_sha VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS pull_request_number INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_user_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS approved_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deployment_pipeline_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS failure_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS rollback_possible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS downtime_expected BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS downtime_window_start TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS downtime_window_end TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS monitoring_dashboard_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS alerting_group_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS incident_reference_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS root_cause_analysis_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS post_mortem_report_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_compliance_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS compliance_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS data_residency_requirement VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS legal_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS legal_department_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS export_control_classification VARCHAR(100)