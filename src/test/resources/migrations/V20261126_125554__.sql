DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_credentials;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS metadata_store;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS resource_allocation;
DROP TABLE IF EXISTS data_processing_jobs;
DROP TABLE IF EXISTS network_nodes;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    internal_notes TEXT
);

CREATE TABLE user_credentials (
    user_id INTEGER PRIMARY KEY REFERENCES user_profiles(id),
    hashed_password VARCHAR(500) NOT NULL,
    password_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE company_profiles (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(200) NOT NULL,
    registration_code VARCHAR(50) UNIQUE,
    established_date DATE,
    industry_type VARCHAR(100)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES company_profiles(company_id),
    dept_name VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_level VARCHAR(20),
    event_message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_module VARCHAR(100)
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    actor_id INTEGER,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    previous_state TEXT,
    new_state TEXT
);

CREATE TABLE metadata_store (
    meta_key VARCHAR(255) PRIMARY KEY,
    meta_value TEXT,
    last_updated TIMESTAMP
);

CREATE TABLE configuration_settings (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(150),
    config_value VARCHAR(150),
    is_enabled BOOLEAN
);

CREATE TABLE resource_allocation (
    allocation_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(150),
    quantity INTEGER,
    allocation_date DATE
);

CREATE TABLE data_processing_jobs (
    job_id SERIAL PRIMARY KEY,
    job_name VARCHAR(255),
    priority_level INTEGER,
    execution_start TIMESTAMP,
    execution_end TIMESTAMP,
    current_status VARCHAR(50)
);

CREATE TABLE network_nodes (
    node_id SERIAL PRIMARY KEY,
    node_address VARCHAR(45),
    node_type VARCHAR(50),
    is_online BOOLEAN
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

ALTER TABLE user_profiles ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN region_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE company_profiles ADD COLUMN contact_person VARCHAR(150);
ALTER TABLE company_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE company_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE company_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE resource_allocation ADD COLUMN storage_location VARCHAR(100);
ALTER TABLE resource_allocation ADD COLUMN last_maintenance DATE;
ALTER TABLE data_processing_jobs ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE data_processing_jobs ADD COLUMN error_log TEXT;
ALTER TABLE network_nodes ADD COLUMN firmware_version VARCHAR(20);
ALTER TABLE network_nodes ADD COLUMN last_heartbeat TIMESTAMP;
ALTER TABLE network_nodes ADD COLUMN cpu_load_avg REAL;
ALTER TABLE network_nodes ADD COLUMN mem_usage_avg REAL;
ALTER TABLE metadata_store ADD COLUMN created_by VARCHAR(100);
ALTER TABLE metadata_store ADD COLUMN is_volatile BOOLEAN DEFAULT FALSE;
ALTER TABLE configuration_settings ADD COLUMN category VARCHAR(50);
ALTER TABLE configuration_settings ADD COLUMN description TEXT;
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN application_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours REAL;
ALTER TABLE project_tasks ADD COLUMN actual_hours REAL;
ALTER TABLE project_tasks ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN head_of_department VARCHAR(150);
ALTER TABLE company_departments ADD COLUMN office_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE user_credentials ADD COLUMN salt_value VARCHAR(100);
ALTER TABLE user_credentials ADD COLUMN reset_token VARCHAR(255);
ALTER TABLE user_credentials ADD COLUMN token_expiry TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN preferences_json TEXT;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN host_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_logs ADD COLUMN http_status_code INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE network_nodes ADD COLUMN rack_position INTEGER;
ALTER TABLE network_nodes ADD COLUMN power_consumption REAL;
ALTER TABLE data_processing_jobs ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE data_processing_jobs ADD COLUMN node_assignment VARCHAR(50);