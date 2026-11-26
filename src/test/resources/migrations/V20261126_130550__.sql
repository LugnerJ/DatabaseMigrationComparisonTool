DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    founded_date DATE,
    industry_type VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    department_name VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    manager_email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    account_status VARCHAR(50),
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    preferred_language VARCHAR(10),
    notification_enabled BOOLEAN DEFAULT TRUE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    department_id INT REFERENCES company_departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    description TEXT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    assigned_user_id INT REFERENCES users(user_id),
    status VARCHAR(50),
    difficulty_score INT
);
CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    event_type VARCHAR(100),
    target_table VARCHAR(100),
    target_id INT,
    changed_by_user VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    environment_name VARCHAR(50),
    is_encrypted BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
INSERT INTO companies (company_id, company_name, tax_id) VALUES (1, 'Global Tech Solutions', 'TAX-1001');
INSERT INTO company_departments (department_id, company_id, department_name) VALUES (1, 1, 'Engineering');
INSERT INTO users (user_id, username, email) VALUES (1, 'admin_user', 'admin@tech.com');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('maintenance_mode', 'false', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('max_connections', '100', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('timeout_ms', '30000', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('retry_limit', '3', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('log_level', 'info', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('backup_path', '/mnt/backups', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('theme_color', 'blue', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('auto_sync', 'true', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('debug_mode', 'false', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('region', 'us-east-1', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('timezone', 'UTC', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('cache_enabled', 'true', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('compression', 'gzip', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('api_version', 'v1', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('cdn_provider', 'cloudflare', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('session_duration', '3600', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('db_driver', 'pg', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('ssl_enabled', 'true', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('auth_provider', 'ldap', 'production');
INSERT INTO system_configurations (config_key, config_value, environment_name) VALUES ('max_upload_size', '10MB', 'production');
ALTER TABLE companies ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE companies ADD COLUMN region_code VARCHAR(10);
ALTER TABLE companies ADD COLUMN country_code VARCHAR(5);
ALTER TABLE companies ADD COLUMN business_type VARCHAR(50);
ALTER TABLE companies ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE companies ADD COLUMN support_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN employee_count INT;
ALTER TABLE companies ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE companies ADD COLUMN street_address VARCHAR(255);
ALTER TABLE companies ADD COLUMN city VARCHAR(100);
ALTER TABLE companies ADD COLUMN state VARCHAR(100);
ALTER TABLE companies ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE companies ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE companies ADD COLUMN fiscal_year_end INT;
ALTER TABLE companies ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE companies ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE companies ADD COLUMN rating INT;
ALTER TABLE companies ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN partner_status VARCHAR(50);