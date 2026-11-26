DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS app_service_user;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    priority_level INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(512) NOT NULL,
    role_id INTEGER REFERENCES roles(role_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    avatar_url VARCHAR(2048),
    preferences TEXT
);
CREATE TABLE user_sessions (
    session_id VARCHAR(128) PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    login_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_activity TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    is_revoked BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    details TEXT,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_service_user;
GRANT SELECT, INSERT ON audit_logs TO app_service_user;
INSERT INTO roles (role_id, role_name, priority_level, description) VALUES (1, 'admin', 100, 'System Administrator');
INSERT INTO roles (role_id, role_name, priority_level, description) VALUES (2, 'editor', 50, 'Content Editor');
INSERT INTO roles (role_id, role_name, priority_level, description) VALUES (3, 'viewer', 10, 'Read only access');
INSERT INTO users (user_id, username, email, password_hash, role_id) VALUES (1, 'admin_user', 'admin@example.com', 'sha256_hash_value', 1);
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, bio) VALUES (1, 1, 'Super', 'Admin', 'Main administrator account');
INSERT INTO audit_logs (user_id, action_type, table_name, details) VALUES (1, 'CREATE', 'roles', 'Initial roles migration');
INSERT INTO audit_logs (user_id, action_type, table_name, details) VALUES (1, 'CREATE', 'users', 'Initial user migration');
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN can_delete_data BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN can_export_data BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN can_manage_users BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN metadata TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN country_code VARCHAR(3);
ALTER TABLE user_profiles ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE user_sessions ADD COLUMN device_type VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN browser_name VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN os_name VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN session_token VARCHAR(512);
ALTER TABLE user_sessions ADD COLUMN expiry_date TIMESTAMP WITH TIME ZONE;
INSERT INTO audit_logs (user_id, action_type, table_name, details) VALUES (1, 'ALTER', 'users', 'Added security columns');
INSERT INTO audit_logs (user_id, action_type, table_name, details) VALUES (1, 'ALTER', 'roles', 'Added permission columns');
INSERT INTO audit_logs (user_id, action_type, table_name, details) VALUES (1, 'ALTER', 'audit_logs', 'Added logging metadata columns');
INSERT INTO audit_logs (user_id, action_type, table_name, details) VALUES (1, 'ALTER', 'user_profiles', 'Added address columns');
INSERT INTO audit_logs (user_id, action_type, table_name, details) VALUES (1, 'ALTER', 'user_sessions', 'Added browser info columns');
UPDATE roles SET can_delete_data = TRUE, can_export_data = TRUE, can_manage_users = TRUE WHERE role_id = 1;
UPDATE roles SET can_delete_data = FALSE, can_export_data = TRUE, can_manage_users = FALSE WHERE role_id = 2;
UPDATE roles SET can_delete_data = FALSE, can_export_data = FALSE, can_manage_users = FALSE WHERE role_id = 3;
INSERT INTO audit_logs (user_id, action_type, table_name, details) VALUES (1, 'UPDATE', 'roles', 'Configured initial permissions');
UPDATE users SET email_verified = TRUE WHERE user_id = 1;
INSERT INTO audit_logs (user_id, action_type, table_name, details) VALUES (1, 'UPDATE', 'users', 'Verified default admin email');