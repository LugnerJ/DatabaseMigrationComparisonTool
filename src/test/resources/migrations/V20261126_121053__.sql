DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    date_of_birth DATE,
    preferences TEXT,
    theme_setting VARCHAR(50) DEFAULT 'light'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    tags TEXT[],
    meta_data TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    old_value TEXT,
    new_value TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT INSERT ON audit_logs TO service_app;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN language_code VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE profiles ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE profiles ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE profiles ADD COLUMN display_email_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN invitation_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN last_contributed TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN permission_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN server_node VARCHAR(50);
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO users (username, email) VALUES ('guest', 'guest@system.local');
INSERT INTO profiles (user_id, first_name) SELECT user_id, 'System' FROM users WHERE username = 'admin';
INSERT INTO projects (owner_id, project_name, budget) SELECT user_id, 'Migration Project', 10000.00 FROM users WHERE username = 'admin';
INSERT INTO audit_logs (action_type, table_name) VALUES ('INIT', 'system_setup');
COMMENT ON TABLE users IS 'Core system users';
COMMENT ON TABLE profiles IS 'Extended user profile details';
COMMENT ON TABLE projects IS 'Business project containers';
COMMENT ON TABLE project_members IS 'Link between users and projects';
COMMENT ON TABLE audit_logs IS 'System activity records';