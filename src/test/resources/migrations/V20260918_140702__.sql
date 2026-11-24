DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    department_code VARCHAR(10),
    preferred_language VARCHAR(5) DEFAULT 'en',
    timezone_offset INTEGER DEFAULT 0,
    notification_enabled BOOLEAN DEFAULT TRUE,
    theme_preference VARCHAR(20) DEFAULT 'light',
    account_locked BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    tags VARCHAR(255)[],
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    repository_url VARCHAR(500),
    version_string VARCHAR(20)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    difficulty_score INTEGER DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0,
    task_type VARCHAR(50),
    is_blocking BOOLEAN DEFAULT FALSE,
    milestone_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completion_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    reaction_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO migration_app_user;

ALTER TABLE users ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN audit_performed_by VARCHAR(100);
ALTER TABLE users ADD COLUMN system_role VARCHAR(50) DEFAULT 'user';
ALTER TABLE users ADD COLUMN internal_note TEXT;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users ADD COLUMN login_ip_restriction VARCHAR(255);
ALTER TABLE users ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE users ADD COLUMN default_view_layout VARCHAR(50) DEFAULT 'grid';
ALTER TABLE users ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50) DEFAULT 'free';
ALTER TABLE users ADD COLUMN license_key VARCHAR(100);
ALTER TABLE users ADD COLUMN data_usage_limit_mb INTEGER DEFAULT 1024;
ALTER TABLE users ADD COLUMN backup_email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE users ADD COLUMN signup_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN user_agent_string TEXT;
ALTER TABLE users ADD COLUMN device_id VARCHAR(255);
ALTER TABLE users ADD COLUMN app_version VARCHAR(20);
ALTER TABLE users ADD COLUMN geo_location VARCHAR(100);
ALTER TABLE users ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE users ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN deleted_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE users ADD COLUMN storage_bucket_path VARCHAR(500);
ALTER TABLE users ADD COLUMN custom_theme_json TEXT;
ALTER TABLE users ADD COLUMN flag_reason TEXT;
ALTER TABLE users ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN verification_status VARCHAR(50) DEFAULT 'pending';
ALTER TABLE users ADD COLUMN verification_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN password_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN force_password_reset BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN email_verification_token VARCHAR(255);
ALTER TABLE users ADD COLUMN oauth_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN oauth_uid VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_privacy_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE users ADD COLUMN activity_stream_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN public_key TEXT;
ALTER TABLE users ADD COLUMN private_key_encrypted TEXT;
ALTER TABLE users ADD COLUMN api_key_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN api_key_created_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN api_key_expires_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN secondary_auth_method VARCHAR(50);
ALTER TABLE users ADD COLUMN biometric_id_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE users ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE users ADD COLUMN billing_address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN billing_address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN billing_city VARCHAR(100);
ALTER TABLE users ADD COLUMN billing_state VARCHAR(100);
ALTER TABLE users ADD COLUMN billing_country VARCHAR(100);
ALTER TABLE users ADD COLUMN billing_zip_code VARCHAR(20);
ALTER TABLE users ADD COLUMN payment_method_token VARCHAR(255);
ALTER TABLE users ADD COLUMN auto_renew_subscription BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN affiliate_id VARCHAR(50);
ALTER TABLE users ADD COLUMN campaign_source VARCHAR(100);
ALTER TABLE users ADD COLUMN signup_source VARCHAR(100);
ALTER TABLE users ADD COLUMN last_session_id VARCHAR(255);
ALTER TABLE users ADD COLUMN total_login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN avatar_color VARCHAR(10);
ALTER TABLE users ADD COLUMN status_message VARCHAR(255);
ALTER TABLE users ADD COLUMN online_status VARCHAR(20) DEFAULT 'offline';
ALTER TABLE users ADD COLUMN last_status_update TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN profile_views INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN karma_points INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN reputation_score INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN badges_earned VARCHAR(255)[];
ALTER TABLE users ADD COLUMN hidden_features_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN experimental_features_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN debug_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN session_fingerprint VARCHAR(255);
ALTER TABLE users ADD COLUMN user_agreement_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN user_agreement_version VARCHAR(20);
ALTER TABLE users ADD COLUMN privacy_policy_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN privacy_policy_version VARCHAR(20);
ALTER TABLE users ADD COLUMN data_sharing_consented BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN marketing_email_consented BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_marketing_email_sent TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN account_deactivation_reason TEXT;
ALTER TABLE users ADD COLUMN account_deactivation_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN preferred_date_format VARCHAR(20) DEFAULT 'YYYY-MM-DD';
ALTER TABLE users ADD COLUMN preferred_time_format VARCHAR(20) DEFAULT 'HH24:MI';
ALTER TABLE users ADD COLUMN first_name VARCHAR(100);
ALTER TABLE users ADD COLUMN last_name VARCHAR(100);
ALTER TABLE users ADD COLUMN display_name VARCHAR(200);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE users ADD COLUMN birthday DATE;
ALTER TABLE users ADD COLUMN gender VARCHAR(20);
ALTER TABLE users ADD COLUMN occupation VARCHAR(100);
ALTER TABLE users ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE users ADD COLUMN cv_file_path VARCHAR(500);
ALTER TABLE users ADD COLUMN signature_text TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE users ADD COLUMN emergency_contact_number VARCHAR(30);
ALTER TABLE users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE users ADD COLUMN allergies TEXT;
ALTER TABLE users ADD COLUMN medical_notes TEXT;
ALTER TABLE users ADD COLUMN preferred_language_locale VARCHAR(10);
ALTER TABLE users ADD COLUMN is_verified_professional BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN professional_license_number VARCHAR(100)