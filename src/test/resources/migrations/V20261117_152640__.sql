DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_account_admin;
DROP USER IF EXISTS service_account_reader;

CREATE TABLE organizations (
    org_id UUID PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50)
);

CREATE TABLE departments (
    dept_id UUID PRIMARY KEY,
    org_id UUID NOT NULL REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_email VARCHAR(255),
    budget_code VARCHAR(20)
);

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id UUID PRIMARY KEY,
    user_id UUID NOT NULL UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url TEXT,
    phone_number VARCHAR(20),
    job_title VARCHAR(100)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    user_id UUID REFERENCES app_users(user_id),
    event_type VARCHAR(50),
    event_payload TEXT,
    severity_level INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id UUID PRIMARY KEY,
    org_id UUID NOT NULL REFERENCES organizations(org_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER
);

CREATE TABLE project_milestones (
    milestone_id UUID PRIMARY KEY,
    project_id UUID NOT NULL REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id UUID PRIMARY KEY,
    project_id UUID NOT NULL REFERENCES projects(project_id),
    user_id UUID NOT NULL REFERENCES app_users(user_id),
    role_type VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id UUID PRIMARY KEY,
    project_id UUID NOT NULL REFERENCES projects(project_id),
    assigned_to UUID REFERENCES app_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    status_state VARCHAR(50),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id UUID PRIMARY KEY,
    task_id UUID NOT NULL REFERENCES project_tasks(task_id),
    author_id UUID NOT NULL REFERENCES app_users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id UUID PRIMARY KEY,
    project_id UUID NOT NULL REFERENCES projects(project_id),
    dept_id UUID NOT NULL REFERENCES departments(dept_id),
    allocation_percentage INTEGER
);

CREATE USER service_account_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_account_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_reader;

ALTER TABLE organizations ADD COLUMN metadata_info TEXT;
ALTER TABLE app_users ADD COLUMN password_hash TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_pct INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN client_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(50);
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE app_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deadline_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id UUID;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_lead_id UUID;
ALTER TABLE project_milestones ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE organizations ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE app_users ADD COLUMN password_change_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id UUID;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_milestones ADD COLUMN description_notes TEXT;
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN thread_id UUID;
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_milestones ADD COLUMN sequence_number INTEGER;
ALTER TABLE organizations ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE app_users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(150);
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN template_id UUID;
ALTER TABLE task_comments ADD COLUMN attachment_id UUID;
ALTER TABLE system_logs ADD COLUMN internal_debug_info TEXT;
ALTER TABLE project_assignments ADD COLUMN status_flag VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN owner_user_id UUID;
ALTER TABLE organizations ADD COLUMN subscription_tier VARCHAR(20);
ALTER TABLE app_users ADD COLUMN temp_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags_list TEXT;
ALTER TABLE user_profiles ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_owner_id UUID;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN color_hex VARCHAR(7);
ALTER TABLE organizations ADD COLUMN terms_accepted BOOLEAN;
ALTER TABLE app_users ADD COLUMN invitation_code VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN site_id UUID;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN;
ALTER TABLE system_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN auto_renew BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN external_ref_id VARCHAR(100);
ALTER TABLE organizations ADD COLUMN parent_org_id UUID;
ALTER TABLE app_users ADD COLUMN reset_token_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN audit_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN fax_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN effective_date DATE;
ALTER TABLE project_milestones ADD COLUMN alert_threshold_days INTEGER;
ALTER TABLE organizations ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE app_users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE user_profiles ADD COLUMN work_address_id UUID;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE task_comments ADD COLUMN parent_comment_id UUID;
ALTER TABLE system_logs ADD COLUMN query_latency_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes_text TEXT;
ALTER TABLE project_milestones ADD COLUMN created_by_user_id UUID;
ALTER TABLE organizations ADD COLUMN data_residency_region VARCHAR(50);
ALTER TABLE app_users ADD COLUMN terms_of_service_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimation_methodology VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN photo_id UUID;
ALTER TABLE departments ADD COLUMN status_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN file_link_path TEXT;
ALTER TABLE system_logs ADD COLUMN source_application VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_index INTEGER;
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20)