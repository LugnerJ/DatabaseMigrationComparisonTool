DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organization_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_credentials;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS report_generator;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organization_metadata (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    region_code VARCHAR(10),
    industry_sector VARCHAR(100),
    headquarters_address TEXT,
    contact_email VARCHAR(255),
    employee_count INT,
    annual_revenue NUMERIC(20, 2),
    stock_ticker VARCHAR(10),
    is_public_traded BOOLEAN,
    last_audit_date DATE
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    email VARCHAR(255) UNIQUE NOT NULL,
    date_of_birth DATE,
    account_status VARCHAR(20) DEFAULT 'pending',
    bio TEXT,
    profile_picture_url VARCHAR(500),
    last_login_timestamp TIMESTAMP,
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    organization_id INT REFERENCES organization_metadata(org_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_credentials (
    credential_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users_profiles(user_id),
    password_hash VARCHAR(255) NOT NULL,
    mfa_enabled BOOLEAN DEFAULT FALSE,
    failed_login_attempts INT DEFAULT 0,
    last_password_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    password_expiry_date DATE,
    recovery_email VARCHAR(255)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INT REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_status VARCHAR(50),
    priority_level INT DEFAULT 1,
    is_template BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_assignment VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_user_id INT REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    completion_percentage INT DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    task_priority VARCHAR(20),
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users_profiles(user_id),
    action_type VARCHAR(100),
    table_affected VARCHAR(100),
    affected_row_id INT,
    change_details TEXT,
    ip_address VARCHAR(45),
    user_agent VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON organization_metadata TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT ON audit_logs TO service_app_user;
GRANT SELECT ON organization_metadata TO report_generator;
GRANT SELECT ON users_profiles TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;
GRANT SELECT ON project_members TO report_generator;
ALTER TABLE users_profiles ADD COLUMN internal_rank INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN configuration_snapshot TEXT;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE organization_metadata ADD COLUMN parent_org_id INT;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
INSERT INTO organization_metadata (org_id, org_name, is_active) VALUES (1, 'Primary Enterprise', TRUE);
INSERT INTO users_profiles (username, email, full_name, is_admin) VALUES ('admin_root', 'admin@enterprise.com', 'System Administrator', TRUE);
INSERT INTO projects (project_name, owner_id) VALUES ('Initialization Migration', 1);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id) VALUES (1, 'Schema Setup', 1);
INSERT INTO audit_logs (action_type, table_affected) VALUES ('CREATE', 'TABLE_SCHEMA');
INSERT INTO organization_metadata (org_id, org_name) VALUES (2, 'Secondary Branch');
INSERT INTO projects (project_name, owner_id) VALUES ('Alpha Phase', 1);
INSERT INTO project_tasks (project_id, task_title) VALUES (2, 'Design Phase');
INSERT INTO project_tasks (project_id, task_title) VALUES (2, 'Implementation Phase');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('INSERT', 'projects');
INSERT INTO organization_metadata (org_id, org_name) VALUES (3, 'Tertiary Branch');
INSERT INTO projects (project_name, owner_id) VALUES ('Beta Phase', 1);
INSERT INTO project_tasks (project_id, task_title) VALUES (3, 'Testing Phase');
INSERT INTO project_tasks (project_id, task_title) VALUES (3, 'Deployment Phase');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('INSERT', 'project_tasks');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('INSERT', 'organization_metadata');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('UPDATE', 'users_profiles');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('UPDATE', 'projects');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('UPDATE', 'project_tasks');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('DELETE', 'non_existent_row');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('SYSTEM', 'INIT');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('SYSTEM', 'SETUP');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('SYSTEM', 'COMPLETE');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('SYSTEM', 'VERIFY');
INSERT INTO audit_logs (action_type, table_affected) VALUES ('SYSTEM', 'SECURE');