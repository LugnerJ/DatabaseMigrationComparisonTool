DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    headquarters_address TEXT,
    industry_sector VARCHAR(100),
    annual_revenue NUMERIC(20, 2),
    compliance_level INT DEFAULT 1
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    organization_id INT REFERENCES organizations(id),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    account_status VARCHAR(20) DEFAULT 'active',
    last_login_at TIMESTAMP WITH TIME ZONE,
    preferred_language VARCHAR(5),
    is_admin BOOLEAN DEFAULT FALSE,
    date_of_birth DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    organization_id INT REFERENCES organizations(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INT DEFAULT 1,
    description TEXT,
    manager_id INT REFERENCES profiles(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES profiles(id),
    role_assigned VARCHAR(50),
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assignee_id INT REFERENCES profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    severity_rank INT,
    task_details TEXT,
    category_tag VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    worker_id INT REFERENCES profiles(id),
    allocation_percentage NUMERIC(5, 2),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES profiles(id),
    event_type VARCHAR(100),
    target_table VARCHAR(50),
    action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INT,
    ip_address VARCHAR(45),
    details TEXT
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT INSERT ON audit_logs TO app_user;

GRANT SELECT ON organizations TO analyst_user;
GRANT SELECT ON profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;

ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE profiles ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN configuration_string TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN note_reference TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE organizations ADD COLUMN fallback_contact VARCHAR(255);
ALTER TABLE profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN project_slug VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE organizations ADD COLUMN integration_key VARCHAR(100);
ALTER TABLE profiles ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE audit_logs ADD COLUMN system_module VARCHAR(50);
ALTER TABLE organizations ADD COLUMN billing_cycle_day INT;
ALTER TABLE profiles ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN time_spent_total INT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE organizations ADD COLUMN custom_theme_settings TEXT;
ALTER TABLE profiles ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN subtask_count INT;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE organizations ADD COLUMN white_label_name VARCHAR(100);
ALTER TABLE profiles ADD COLUMN display_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags_array TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN source_ip_range VARCHAR(50);
ALTER TABLE organizations ADD COLUMN api_limit INT;
ALTER TABLE profiles ADD COLUMN mfa_status BOOLEAN;
ALTER TABLE projects ADD COLUMN owner_team_id INT;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INT;
ALTER TABLE project_assignments ADD COLUMN labor_cost_rate NUMERIC(10,2);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INT;
ALTER TABLE organizations ADD COLUMN data_retention_days INT;
ALTER TABLE profiles ADD COLUMN login_attempts_count INT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN work_in_progress BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN user_agent_string TEXT;
ALTER TABLE organizations ADD COLUMN partner_reference VARCHAR(50);
ALTER TABLE profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN error_code_trace TEXT;