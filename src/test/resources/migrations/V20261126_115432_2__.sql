DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_svc;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences_theme VARCHAR(50) DEFAULT 'dark',
    CONSTRAINT fk_user_profile FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    budget_allocation NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    tags VARCHAR(255)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    milestone_name VARCHAR(255),
    completion_percentage INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_project_milestone FOREIGN KEY (project_id) REFERENCES project_metadata(project_id)
);

CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_description VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES system_users(user_id),
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES project_metadata(project_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255),
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_user_id INTEGER,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES project_metadata(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_user_id) REFERENCES system_users(user_id)
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_user_id INTEGER,
    event_type VARCHAR(50),
    table_affected VARCHAR(100),
    row_id INTEGER,
    change_summary TEXT
);

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users, user_profiles, project_metadata, project_milestones, user_projects, project_tasks, system_audit_logs TO application_svc;
GRANT SELECT ON system_users, project_metadata, project_milestones, user_projects, project_tasks, system_audit_logs TO reporting_svc;

ALTER TABLE system_users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN status_code VARCHAR(20);
ALTER TABLE user_projects ADD COLUMN access_level INTEGER;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE project_metadata ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE system_audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN reviewer_id INTEGER;
ALTER TABLE user_projects ADD COLUMN department_id INTEGER;
ALTER TABLE system_users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN currency_type VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_audit_logs ADD COLUMN session_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN progress_notes TEXT;
ALTER TABLE user_projects ADD COLUMN manager_id INTEGER;
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE project_milestones ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_projects ADD COLUMN status VARCHAR(20);
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE system_audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE user_projects ADD COLUMN is_lead BOOLEAN;
ALTER TABLE system_users ADD COLUMN hire_date DATE;
ALTER TABLE project_metadata ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN linked_social_id VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE user_projects ADD COLUMN effective_date DATE;
ALTER TABLE system_users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_milestones ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE user_projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN categorization VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(150);
ALTER TABLE project_milestones ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE user_projects ADD COLUMN bonus_tier VARCHAR(20);
ALTER TABLE system_users ADD COLUMN retirement_date DATE;
ALTER TABLE project_metadata ADD COLUMN is_public BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN environment_info VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN privacy_setting VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN constraint_info VARCHAR(255);
ALTER TABLE user_projects ADD COLUMN probation_end_date DATE;
ALTER TABLE system_users ADD COLUMN skill_set TEXT;
ALTER TABLE project_metadata ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN source_ip_range VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE user_projects ADD COLUMN assignment_notes TEXT;
ALTER TABLE system_users ADD COLUMN office_phone VARCHAR(30);
ALTER TABLE project_metadata ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archival_date DATE;
ALTER TABLE system_audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE user_profiles ADD COLUMN account_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN release_date DATE;
ALTER TABLE user_projects ADD COLUMN termination_date DATE;
ALTER TABLE system_users ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE user_profiles ADD COLUMN profile_visibility VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE user_projects ADD COLUMN review_period VARCHAR(50);
ALTER TABLE system_users ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_metadata ADD COLUMN project_lead_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_comment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_audit_logs ADD COLUMN resource_uri TEXT;
ALTER TABLE user_profiles ADD COLUMN login_attempts INTEGER;
ALTER TABLE project_milestones ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE user_projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE system_users ADD COLUMN geo_region VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN automation_script_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN is_secure_request BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN marketing_opt_in BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN objective_key_result VARCHAR(255);
ALTER TABLE user_projects ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE system_users ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN project_type_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE system_audit_logs ADD COLUMN response_size_bytes INTEGER;