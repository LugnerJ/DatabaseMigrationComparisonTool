DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS system_roles;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE system_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    role_id INTEGER REFERENCES system_roles(role_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    industry VARCHAR(100),
    established_year INTEGER,
    tax_id VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INTEGER REFERENCES system_users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    title VARCHAR(255),
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(50),
    table_affected VARCHAR(100),
    record_id INTEGER,
    change_summary TEXT,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    modified_by INTEGER REFERENCES system_users(user_id),
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE api_keys (
    key_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    api_token VARCHAR(256),
    expires_at TIMESTAMP,
    is_revoked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO system_roles (role_name, access_level) VALUES ('Administrator', 10), ('User', 1), ('Analyst', 5);
INSERT INTO companies (company_name, industry) VALUES ('Global Tech', 'Software'), ('Cloud Solutions', 'IT Services');

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status_flag VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS preferences_theme VARCHAR(20);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS head_office_city VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS budget_allocation NUMERIC(15, 2);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS scope_permissions VARCHAR(255);
ALTER TABLE application_settings ADD COLUMN IF NOT EXISTS environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS notification_settings_json TEXT;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS market_cap_value NUMERIC(20, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE system_roles ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE api_keys ADD COLUMN IF NOT EXISTS usage_quota_remaining INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);