DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_settings;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_details;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app;
DROP USER IF EXISTS reporting_user;

CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE company_details (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    tax_id VARCHAR(50),
    established_date DATE,
    industry VARCHAR(100)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES company_details(company_id),
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_settings (
    setting_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    allow_notifications BOOLEAN DEFAULT TRUE,
    auto_archive BOOLEAN DEFAULT FALSE,
    theme_color VARCHAR(20) DEFAULT 'blue'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    action VARCHAR(255),
    ip_address VARCHAR(45),
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20)
);

INSERT INTO company_details (name, industry) VALUES ('Global Tech Solutions', 'Software Development');
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@tech.com');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'New York');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Migration', '2024-01-01', 50000.00);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app;

ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN social_link TEXT;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE company_details ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE company_details ADD COLUMN website_url TEXT;
ALTER TABLE company_details ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN raw_data TEXT;
ALTER TABLE users ADD COLUMN verified_email BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE company_details ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN component_type VARCHAR(50);
ALTER TABLE project_settings ADD COLUMN email_frequency VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN log_category VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE company_details ADD COLUMN legal_entity_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE user_profiles ADD COLUMN profile_visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(100);
ALTER TABLE project_settings ADD COLUMN dashboard_layout VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN trace_id UUID;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE company_details ADD COLUMN foundation_year INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE system_logs ADD COLUMN log_priority INTEGER;
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20) DEFAULT 'email';
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE company_details ADD COLUMN headquarters_address TEXT;
ALTER TABLE project_tasks ADD COLUMN label_color VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN client_id VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE company_details ADD COLUMN tax_jurisdiction VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE project_settings ADD COLUMN data_retention_days INTEGER DEFAULT 365;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN event_source VARCHAR(50)