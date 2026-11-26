DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS web_app_user;

CREATE ROLE app_user_role;
CREATE ROLE web_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_role TO web_app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    last_login_ip VARCHAR(45)
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    session_token VARCHAR(512) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    user_agent TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    change_summary TEXT,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON users TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_user_role;
GRANT SELECT ON audit_logs TO app_user_role;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX idx_sessions_token ON user_sessions(session_token);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);

INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

COMMENT ON TABLE users IS 'Core table for user authentication';
COMMENT ON COLUMN users.is_active IS 'Flag to disable user accounts';

ALTER TABLE users ADD COLUMN last_access TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);

ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN gender VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE user_profiles ADD COLUMN website_url TEXT;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);

ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN metadata TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN client_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN host_name VARCHAR(255);

ALTER TABLE user_sessions ADD COLUMN device_name VARCHAR(255);
ALTER TABLE user_sessions ADD COLUMN browser_name VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN os_name VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN is_remember_me BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN last_heartbeat TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_sessions ADD COLUMN session_context TEXT;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_user_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_role;