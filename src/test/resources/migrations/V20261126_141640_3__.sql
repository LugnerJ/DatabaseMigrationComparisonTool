DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS organization_logs;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user_role;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    billing_email VARCHAR(255),
    tax_id VARCHAR(50),
    headquarters_country VARCHAR(100),
    registration_number VARCHAR(100),
    parent_org_id INT,
    industry_type VARCHAR(100),
    annual_revenue DECIMAL(18, 2),
    support_tier VARCHAR(50) DEFAULT 'basic'
);
CREATE TABLE app_users (
    user_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    account_status VARCHAR(50),
    phone_number VARCHAR(20),
    preferred_language CHAR(2),
    mfa_enabled BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(512),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_limit DECIMAL(18, 2),
    project_status VARCHAR(50),
    priority_level INT,
    description TEXT,
    manager_id INT REFERENCES app_users(user_id),
    is_archived BOOLEAN DEFAULT FALSE,
    tags VARCHAR(255)
);
CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES app_users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    contribution_percentage INT,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES app_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP,
    completion_status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    priority VARCHAR(50),
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INT,
    notes TEXT
);
CREATE TABLE users_metadata (
    metadata_id INT PRIMARY KEY,
    user_id INT REFERENCES app_users(user_id),
    login_attempt_count INT,
    last_ip_address VARCHAR(45),
    theme_preference VARCHAR(50),
    notification_frequency VARCHAR(50),
    profile_picture_url VARCHAR(500),
    is_email_verified BOOLEAN DEFAULT FALSE,
    reset_token VARCHAR(255),
    reset_token_expiry TIMESTAMP
);
CREATE TABLE organization_logs (
    log_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    log_level VARCHAR(20),
    log_message TEXT,
    created_by_user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_component VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE ON app_users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users_metadata TO app_admin;
GRANT SELECT, INSERT, UPDATE ON organization_logs TO app_admin;
GRANT SELECT ON organizations TO app_user_role;
GRANT SELECT ON projects TO app_user_role;
GRANT SELECT ON project_members TO app_user_role;
GRANT SELECT ON project_tasks TO app_user_role;
ALTER TABLE organizations ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE app_users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE users_metadata ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE organizations ALTER COLUMN org_name TYPE VARCHAR(300);
ALTER TABLE app_users ALTER COLUMN email TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_title TYPE VARCHAR(300);
ALTER TABLE users_metadata ALTER COLUMN secondary_email TYPE VARCHAR(300);
ALTER TABLE organizations ADD COLUMN custom_config TEXT;
ALTER TABLE app_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN roadmap_path VARCHAR(1000);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE organization_logs ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE organizations ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN avatar_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN epic_id INT;
ALTER TABLE users_metadata ADD COLUMN ssh_public_key TEXT;
ALTER TABLE organizations ADD COLUMN api_key_hashed VARCHAR(255);
ALTER TABLE app_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE organization_logs ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE organizations ADD COLUMN maintenance_window_start TIME;
ALTER TABLE app_users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE users_metadata ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE organizations ADD COLUMN storage_quota_gb INT;
ALTER TABLE app_users ADD COLUMN office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_cost DECIMAL(18, 2);
ALTER TABLE users_metadata ADD COLUMN session_timeout_seconds INT;
ALTER TABLE organization_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE organizations ADD COLUMN regional_office_code VARCHAR(20);
ALTER TABLE app_users ADD COLUMN department_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE users_metadata ADD COLUMN last_backup_timestamp TIMESTAMP;
ALTER TABLE organization_logs ADD COLUMN error_code INT;
ALTER TABLE organizations ADD COLUMN federation_id VARCHAR(100);
ALTER TABLE app_users ADD COLUMN direct_manager_id INT;
ALTER TABLE projects ADD COLUMN owner_team_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE users_metadata ADD COLUMN data_usage_bytes BIGINT;
ALTER TABLE organization_logs ADD COLUMN execution_time_ms BIGINT;
ALTER TABLE organizations ADD COLUMN domain_whitelist TEXT;
ALTER TABLE app_users ADD COLUMN linked_github_account VARCHAR(100);
ALTER TABLE projects ADD COLUMN qa_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE users_metadata ADD COLUMN agreement_signed_date DATE;
ALTER TABLE organization_logs ADD COLUMN client_browser_agent VARCHAR(500);
ALTER TABLE organizations ADD COLUMN contract_expiry_date DATE;
ALTER TABLE app_users ADD COLUMN remote_work_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN is_high_priority_flag BOOLEAN;
ALTER TABLE users_metadata ADD COLUMN two_factor_backup_codes TEXT;
ALTER TABLE organization_logs ADD COLUMN api_version VARCHAR(20)