DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS service_account_user;
CREATE USER service_account_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES company_departments(department_id),
    last_login_date TIMESTAMP,
    bio_text TEXT,
    account_metadata JSON
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    task_owner_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(500) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    start_date DATE,
    deadline_date DATE,
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_severity VARCHAR(50),
    event_message TEXT,
    source_component VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE api_keys (
    key_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    api_key_secret VARCHAR(255) NOT NULL,
    is_revoked BOOLEAN DEFAULT FALSE,
    valid_until TIMESTAMP
);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO user_profiles (username, email_address, department_id) VALUES ('jdoe', 'john.doe@example.com', 1);
INSERT INTO user_profiles (username, email_address, department_id) VALUES ('asmith', 'alice.smith@example.com', 1);
INSERT INTO project_tasks (task_owner_id, title, priority_level, estimated_hours) VALUES (1, 'Design Database Schema', 5, 20);
INSERT INTO project_tasks (task_owner_id, title, priority_level, estimated_hours) VALUES (1, 'Configure CI/CD', 4, 15);
INSERT INTO project_tasks (task_owner_id, title, priority_level, estimated_hours) VALUES (2, 'Draft UI Wireframes', 3, 40);
INSERT INTO system_logs (event_severity, event_message, source_component) VALUES ('INFO', 'System boot sequence initiated', 'Kernel');
INSERT INTO system_logs (event_severity, event_message, source_component) VALUES ('WARN', 'High memory usage detected', 'MemoryManager');
INSERT INTO system_logs (event_severity, event_message, source_component) VALUES ('ERROR', 'Database connection timeout', 'DBConnector');
INSERT INTO api_keys (user_id, api_key_secret, valid_until) VALUES (1, 'sk-550e8400-e29b-41d4-a716-446655440000', '2025-12-31 23:59:59');
INSERT INTO api_keys (user_id, api_key_secret, valid_until) VALUES (2, 'sk-770e8400-e29b-41d4-a716-446655441111', '2025-06-01 12:00:00');
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_account_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_account_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_account_user;
GRANT SELECT, INSERT ON system_logs TO service_account_user;
GRANT SELECT ON api_keys TO service_account_user;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN transaction_id UUID DEFAULT gen_random_uuid();
ALTER TABLE api_keys ADD COLUMN key_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE api_keys ADD COLUMN rate_limit_tier INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE company_departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE api_keys ADD COLUMN last_used_at TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(1024);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE system_logs ADD COLUMN user_agent_info TEXT;
ALTER TABLE api_keys ADD COLUMN rotation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN employee_count INTEGER;
ALTER TABLE system_logs ADD COLUMN node_id VARCHAR(50);
ALTER TABLE api_keys ADD COLUMN description TEXT;
ALTER TABLE user_profiles ADD COLUMN nickname VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE company_departments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE system_logs ADD COLUMN cpu_usage_percent FLOAT;
ALTER TABLE api_keys ADD COLUMN allowed_origins TEXT;
ALTER TABLE user_profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN storage_disk_id VARCHAR(50);
ALTER TABLE api_keys ADD COLUMN access_scope TEXT;
ALTER TABLE user_profiles ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignment_count INTEGER;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN cache_hit_ratio FLOAT;
ALTER TABLE api_keys ADD COLUMN ip_whitelist TEXT;
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE system_logs ADD COLUMN error_code_category VARCHAR(20);
ALTER TABLE api_keys ADD COLUMN encryption_algorithm VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE company_departments ADD COLUMN web_portal_url VARCHAR(512);
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE api_keys ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN rejection_reason TEXT;
ALTER TABLE company_departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE system_logs ADD COLUMN database_name VARCHAR(100);
ALTER TABLE api_keys ADD COLUMN token_version INTEGER;