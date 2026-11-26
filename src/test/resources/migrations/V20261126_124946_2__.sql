DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS profile_settings;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_attempt TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    security_level INTEGER DEFAULT 1,
    department_code CHAR(3),
    account_status VARCHAR(20) DEFAULT 'verified'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    date_of_birth DATE,
    timezone VARCHAR(50) DEFAULT 'UTC',
    language_pref VARCHAR(10) DEFAULT 'en',
    theme_preference VARCHAR(20) DEFAULT 'light',
    FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);
CREATE TABLE profile_settings (
    setting_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    receive_email_notifications BOOLEAN DEFAULT TRUE,
    show_online_status BOOLEAN DEFAULT TRUE,
    auto_save_drafts BOOLEAN DEFAULT FALSE,
    max_items_per_page INTEGER DEFAULT 20,
    font_size INTEGER DEFAULT 12,
    enable_two_factor BOOLEAN DEFAULT FALSE,
    api_key_enabled BOOLEAN DEFAULT FALSE,
    preferred_view_mode VARCHAR(20) DEFAULT 'grid',
    FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);
CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id INTEGER NOT NULL,
    ip_address VARCHAR(45),
    user_agent VARCHAR(1000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP,
    is_revoked BOOLEAN DEFAULT FALSE,
    device_id VARCHAR(100),
    location_country VARCHAR(100),
    session_token VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);
CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    user_id INTEGER,
    target_table VARCHAR(50),
    target_id INTEGER,
    old_value TEXT,
    new_value TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER,
    operation_context VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
INSERT INTO application_users (username, email, department_code) VALUES ('admin_root', 'root@company.local', 'ADM');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO audit_logs (event_type, user_id, severity_level) VALUES ('MIGRATION_EXECUTION', 1, 1);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS password_hash VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS lockout_time TIMESTAMP;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS temporary_access_token VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS mfa_secret VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS preferred_contact_method VARCHAR(20);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS profile_completion_percentage INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS physical_address TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS country_code CHAR(2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS company_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_linkedin VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_github VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS newsletter_subscription BOOLEAN DEFAULT FALSE;
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS data_sharing_agreement BOOLEAN DEFAULT FALSE;
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS custom_css_snippet TEXT;
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS homepage_layout VARCHAR(50);
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS dashboard_refresh_interval INTEGER DEFAULT 60;
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS analytics_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS experimental_features_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS accessibility_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE profile_settings ADD COLUMN IF NOT EXISTS high_contrast_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS last_activity_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS browser_name VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS operating_system VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS is_mobile BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS session_duration_seconds INTEGER DEFAULT 0;
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS request_count INTEGER DEFAULT 0;
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS connection_type VARCHAR(20);
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS security_score INTEGER DEFAULT 100;
ALTER TABLE user_sessions ADD COLUMN IF NOT EXISTS authentication_provider VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_path VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS client_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS server_node_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS duration_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS status_code INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS stack_trace TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS resource_consumption_bytes BIGINT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS trace_id VARCHAR(100)