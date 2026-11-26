DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS session_data;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'pending',
    failed_login_attempts INT DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences_data TEXT,
    timezone VARCHAR(50) DEFAULT 'UTC',
    language_code VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    resource_name VARCHAR(100) NOT NULL,
    can_read BOOLEAN DEFAULT FALSE,
    can_write BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE session_data (
    session_id VARCHAR(128) PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    session_start TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_expiry TIMESTAMP WITH TIME ZONE,
    ip_address VARCHAR(45),
    user_agent TEXT,
    active_flag BOOLEAN DEFAULT TRUE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INT,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    row_id INT,
    change_description TEXT,
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@example.com', 'active');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Administrator', 'Primary system account.');
INSERT INTO user_permissions (user_id, resource_name, can_read, can_write, can_delete) VALUES (1, 'all', TRUE, TRUE, TRUE);
ALTER TABLE users ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN salt_value VARCHAR(64);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users ADD COLUMN display_name VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INT;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN social_twitter VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN social_linkedin VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN social_github VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN website_url TEXT;
ALTER TABLE user_profiles ADD COLUMN physical_address TEXT;
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE user_profiles ADD COLUMN gender VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN sms_notifications BOOLEAN DEFAULT FALSE;
ALTER TABLE session_data ADD COLUMN device_name VARCHAR(100);
ALTER TABLE session_data ADD COLUMN os_version VARCHAR(50);
ALTER TABLE session_data ADD COLUMN browser_name VARCHAR(50);
ALTER TABLE session_data ADD COLUMN browser_version VARCHAR(50);
ALTER TABLE session_data ADD COLUMN is_mobile BOOLEAN DEFAULT FALSE;
ALTER TABLE session_data ADD COLUMN is_tablet BOOLEAN DEFAULT FALSE;
ALTER TABLE session_data ADD COLUMN session_token_hash VARCHAR(255);
ALTER TABLE session_data ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE session_data ADD COLUMN token_version INT DEFAULT 1;
ALTER TABLE session_data ADD COLUMN last_activity TIMESTAMP WITH TIME ZONE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE audit_logs ADD COLUMN client_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN app_context_data TEXT;
ALTER TABLE audit_logs ADD COLUMN affected_rows INT;
ALTER TABLE audit_logs ADD COLUMN duration_ms INT;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN password_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN lockout_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN temporary_access_code VARCHAR(10);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(128);
ALTER TABLE users ADD COLUMN reset_token VARCHAR(128);
ALTER TABLE users ADD COLUMN reset_requested_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN marketing_consented BOOLEAN DEFAULT FALSE;
ALTER TABLE user_permissions ADD COLUMN scope_group VARCHAR(50);
ALTER TABLE user_permissions ADD COLUMN is_inherited BOOLEAN DEFAULT FALSE;
ALTER TABLE user_permissions ADD COLUMN valid_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_permissions ADD COLUMN policy_id INT;
ALTER TABLE user_permissions ADD COLUMN access_method VARCHAR(20);
ALTER TABLE user_permissions ADD COLUMN ip_whitelist TEXT;
ALTER TABLE user_permissions ADD COLUMN region_code VARCHAR(10);
ALTER TABLE user_permissions ADD COLUMN role_name VARCHAR(50);
ALTER TABLE user_permissions ADD COLUMN description TEXT;
ALTER TABLE user_permissions ADD COLUMN last_verified TIMESTAMP WITH TIME ZONE;