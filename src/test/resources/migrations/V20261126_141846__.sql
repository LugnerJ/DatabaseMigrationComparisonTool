DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    biography TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    avatar_url TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES application_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    key_name VARCHAR(100) NOT NULL,
    key_value TEXT,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    deadline DATE,
    is_achieved BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    summary TEXT NOT NULL,
    task_details TEXT,
    difficulty_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON application_users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

ALTER TABLE application_users ADD COLUMN bio_length INTEGER;
ALTER TABLE application_users ADD COLUMN department VARCHAR(100);
ALTER TABLE application_users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE application_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE application_users ADD COLUMN manager_id INTEGER;
ALTER TABLE application_users ADD COLUMN access_level VARCHAR(20);
ALTER TABLE application_users ADD COLUMN encrypted_preferences TEXT;
ALTER TABLE application_users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE application_users ADD COLUMN notification_pref VARCHAR(10);
ALTER TABLE application_users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE application_users ADD COLUMN session_token VARCHAR(255);
ALTER TABLE application_users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE application_users ADD COLUMN sign_up_source VARCHAR(50);
ALTER TABLE application_users ADD COLUMN tos_accepted BOOLEAN;
ALTER TABLE application_users ADD COLUMN verified_email BOOLEAN;
ALTER TABLE application_users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE application_users ADD COLUMN mfa_type VARCHAR(20);
ALTER TABLE application_users ADD COLUMN preferred_currency VARCHAR(10);
ALTER TABLE application_users ADD COLUMN company_name VARCHAR(255);
ALTER TABLE application_users ADD COLUMN user_rating NUMERIC(3, 2);
ALTER TABLE application_users ADD COLUMN is_external BOOLEAN;
ALTER TABLE application_users ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE application_users ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE application_users ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE application_users ADD COLUMN contract_expiry DATE;
ALTER TABLE application_users ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE application_users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE application_users ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE application_users ADD COLUMN probation_end_date DATE;
ALTER TABLE application_users ADD COLUMN performance_rating INTEGER;
ALTER TABLE application_users ADD COLUMN skill_set TEXT;
ALTER TABLE application_users ADD COLUMN certifications TEXT;
ALTER TABLE application_users ADD COLUMN education_level VARCHAR(50);
ALTER TABLE application_users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE application_users ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE application_users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE application_users ADD COLUMN date_of_birth DATE;
ALTER TABLE application_users ADD COLUMN gender VARCHAR(20);
ALTER TABLE application_users ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE application_users ADD COLUMN home_address TEXT;
ALTER TABLE application_users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE application_users ADD COLUMN city VARCHAR(100);
ALTER TABLE application_users ADD COLUMN country VARCHAR(100);
ALTER TABLE application_users ADD COLUMN state_province VARCHAR(100);
ALTER TABLE application_users ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE application_users ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE application_users ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE application_users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE application_users ADD COLUMN ssn_masked VARCHAR(20);
ALTER TABLE application_users ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE application_users ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE application_users ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE application_users ADD COLUMN access_badge_number VARCHAR(50);
ALTER TABLE application_users ADD COLUMN system_role_description TEXT;
ALTER TABLE application_users ADD COLUMN custom_theme_json TEXT;
ALTER TABLE application_users ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE application_users ADD COLUMN bio_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE application_users ADD COLUMN profile_picture_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN banner_picture_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN social_linkedin VARCHAR(255);
ALTER TABLE application_users ADD COLUMN social_twitter VARCHAR(255);
ALTER TABLE application_users ADD COLUMN social_github VARCHAR(255);
ALTER TABLE application_users ADD COLUMN social_portfolio VARCHAR(255);
ALTER TABLE application_users ADD COLUMN tags TEXT;
ALTER TABLE application_users ADD COLUMN notes TEXT;
ALTER TABLE application_users ADD COLUMN archive_status BOOLEAN;
ALTER TABLE application_users ADD COLUMN linked_identity_provider VARCHAR(50);
ALTER TABLE application_users ADD COLUMN external_crm_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN zoom_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN teams_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN jira_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN confluence_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN gitlab_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN docker_hub_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN cloud_provider_account_id VARCHAR(100);
ALTER TABLE application_users ADD COLUMN preferred_region VARCHAR(50);
ALTER TABLE application_users ADD COLUMN auto_delete_after_days INTEGER;
ALTER TABLE application_users ADD COLUMN debug_mode BOOLEAN;
ALTER TABLE application_users ADD COLUMN telemetry_enabled BOOLEAN;
ALTER TABLE application_users ADD COLUMN newsletter_subscription BOOLEAN;
ALTER TABLE application_users ADD COLUMN marketing_consent BOOLEAN;
ALTER TABLE application_users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE application_users ADD COLUMN partner_id VARCHAR(50);
ALTER TABLE application_users ADD COLUMN subscription_plan VARCHAR(50);
ALTER TABLE application_users ADD COLUMN subscription_end_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE application_users ADD COLUMN last_invoice_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE application_users ADD COLUMN usage_limit_quota INTEGER;
ALTER TABLE application_users ADD COLUMN current_usage_count INTEGER;
ALTER TABLE application_users ADD COLUMN billing_cycle_start_day INTEGER;
ALTER TABLE application_users ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE application_users ADD COLUMN payment_method_token VARCHAR(255);
ALTER TABLE application_users ADD COLUMN region_code VARCHAR(10);
ALTER TABLE application_users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE application_users ADD COLUMN mac_address_whitelist TEXT;
ALTER TABLE application_users ADD COLUMN two_factor_backup_codes TEXT;
ALTER TABLE application_users ADD COLUMN security_question_encoded TEXT;
ALTER TABLE application_users ADD COLUMN last_security_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE application_users ADD COLUMN compliance_level VARCHAR(20)