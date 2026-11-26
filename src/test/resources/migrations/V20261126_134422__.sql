DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS session_data;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    bio TEXT,
    date_of_birth DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE session_data (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    session_token VARCHAR(512) NOT NULL,
    expires_at TIMESTAMP NOT NULL,
    last_login_ip VARCHAR(45),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(255),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Migration Project', 50000.00);

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON user_profiles TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON session_data TO app_user_read;
GRANT SELECT ON audit_logs TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON session_data TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO app_user_write;

GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO app_user_write;
GRANT USAGE, SELECT ON SEQUENCE user_profiles_profile_id_seq TO app_user_write;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_user_write;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO app_user_write;
GRANT USAGE, SELECT ON SEQUENCE session_data_session_id_seq TO app_user_write;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_user_write;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority INTEGER DEFAULT 1;
ALTER TABLE session_data ADD COLUMN device_info TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(50);
ALTER TABLE session_data ADD COLUMN is_persistent BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE session_data ADD COLUMN user_agent TEXT;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN request_id UUID DEFAULT gen_random_uuid();
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE user_profiles ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE session_data ADD COLUMN refresh_token VARCHAR(512);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN linked_profile_url TEXT;
ALTER TABLE projects ADD COLUMN metadata TEXT;
ALTER TABLE project_members ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE session_data ADD COLUMN mfa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN correlation_id UUID;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);