DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporting_user;
CREATE TABLE organization_units (
    unit_id INT PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    parent_unit_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE department_hierarchy (
    hierarchy_id SERIAL PRIMARY KEY,
    unit_id INT NOT NULL,
    depth_level INT DEFAULT 0,
    manager_id INT,
    regional_code VARCHAR(10)
);
CREATE TABLE user_accounts (
    account_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status_flag CHAR(1) DEFAULT 'A',
    login_count INT DEFAULT 0,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    account_id INT UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    bio_text TEXT,
    theme_preference VARCHAR(50)
);
CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    priority_level INT DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    task_description VARCHAR(500),
    assigned_user_id INT,
    due_date TIMESTAMP,
    status_code VARCHAR(20)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    milestone_name VARCHAR(200),
    completion_date TIMESTAMP,
    is_reached BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_name VARCHAR(50),
    hours_allocated INT
);
CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    account_id INT,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    change_detail TEXT,
    performed_by VARCHAR(100)
);
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organization_units TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_hierarchy TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_accounts TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_metadata TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE access_logs TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_trails TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS last_password_reset TIMESTAMP;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS security_question_hash VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS project_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS started_at TIMESTAMP;
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS office_location VARCHAR(200);
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS transaction_id UUID;
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS session_token VARCHAR(255);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS account_lock_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS completion_notes TEXT;
ALTER TABLE department_hierarchy ADD COLUMN IF NOT EXISTS organizational_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS account_creation_method VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags VARCHAR(255);
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS user_agent TEXT;
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS affected_row_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS business_tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_lead_id INT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS priority_score INT;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS forced_password_change BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS sponsor_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(150);
ALTER TABLE department_hierarchy ADD COLUMN IF NOT EXISTS operational_currency VARCHAR(5);
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS request_duration_ms INT;
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS sql_command_executed TEXT;
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS department_id INT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS target_budget_utilization NUMERIC(5, 2);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS project_description TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(200);
ALTER TABLE department_hierarchy ADD COLUMN IF NOT EXISTS fiscal_year_start_month INT;
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS http_status_code INT;
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS application_version VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS established_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS milestone_type VARCHAR(50);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS last_failed_login TIMESTAMP;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS iteration_number INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_phone_extension VARCHAR(10);
ALTER TABLE department_hierarchy ADD COLUMN IF NOT EXISTS manager_type VARCHAR(50);
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS request_path VARCHAR(500);
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS system_node_id VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS unit_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assignment_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS risk_assessment_level VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS account_deactivation_reason VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocking_task_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linkedin_url VARCHAR(255);
ALTER TABLE department_hierarchy ADD COLUMN IF NOT EXISTS budget_approval_limit NUMERIC(15, 2);
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS response_bytes INT;
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS environment_name VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS manager_account_id INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocated_resource_id INT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS phase_code VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS authentication_provider VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS storage_quota_gb INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_assurance_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_security_last4 VARCHAR(4);
ALTER TABLE department_hierarchy ADD COLUMN IF NOT EXISTS reports_to_unit_id INT;
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS request_method VARCHAR(10);
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS exception_message TEXT;
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS operational_hours_id INT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS shift_identifier VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS preferred_locale VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS project_archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS retry_count INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS clearance_level INT;
ALTER TABLE department_hierarchy ADD COLUMN IF NOT EXISTS target_headcount INT;
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS client_device_type VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS user_role_during_event VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS legal_entity_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_status_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS dependencies_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS audit_group_id INT;
ALTER TABLE project_metadata ADD COLUMN IF NOT EXISTS cloud_provider_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_sequence_number INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS certification_list TEXT;
ALTER TABLE department_hierarchy ADD COLUMN IF NOT EXISTS payroll_cycle_day INT;
ALTER TABLE access_logs ADD COLUMN IF NOT EXISTS api_version VARCHAR(20);
ALTER TABLE audit_trails ADD COLUMN IF NOT EXISTS schema_name VARCHAR(100);
ALTER TABLE organization_units ADD COLUMN IF NOT EXISTS support_desk_extension VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS verification_user_id INT;