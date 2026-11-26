DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data VARCHAR(1000),
    preferences VARCHAR(1000),
    security_level INTEGER DEFAULT 1,
    department_code VARCHAR(50),
    manager_id INTEGER,
    timezone VARCHAR(100) DEFAULT 'UTC',
    account_status VARCHAR(50) DEFAULT 'verified',
    login_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_status VARCHAR(50),
    description VARCHAR(2000),
    priority_level INTEGER,
    client_name VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    tags VARCHAR(500),
    metadata VARCHAR(1000)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER,
    notes VARCHAR(500),
    is_external BOOLEAN DEFAULT FALSE,
    department VARCHAR(100)
);
CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    session_token VARCHAR(255) NOT NULL,
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    device_type VARCHAR(100),
    location_data VARCHAR(255)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    old_value VARCHAR(1000),
    new_value VARCHAR(1000),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    severity_level VARCHAR(50)
);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN bio VARCHAR(1000);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN state VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_reviewed_by INTEGER;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@system.local', 'System Administrator');
INSERT INTO projects (project_name, owner_id) VALUES ('Initial Project', 1);
UPDATE users SET is_active = TRUE WHERE username = 'admin';
DELETE FROM user_sessions WHERE expires_at < CURRENT_TIMESTAMP;
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_members;
SELECT * FROM user_sessions;
SELECT * FROM audit_logs;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes VARCHAR(1000);
ALTER TABLE projects ADD COLUMN milestones_count INTEGER;
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN assigned_tasks_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN contract_end_date DATE;
ALTER TABLE user_sessions ADD COLUMN session_metadata VARCHAR(1000);
ALTER TABLE user_sessions ADD COLUMN refresh_token VARCHAR(255);
ALTER TABLE user_sessions ADD COLUMN client_id VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN browser_info VARCHAR(500);
ALTER TABLE user_sessions ADD COLUMN os_info VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_message VARCHAR(1000);