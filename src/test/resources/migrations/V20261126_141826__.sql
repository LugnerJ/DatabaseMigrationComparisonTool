DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    biography TEXT,
    date_of_birth DATE
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(100) NOT NULL,
    tax_id VARCHAR(20),
    established_date DATE
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    dept_name VARCHAR(100),
    manager_id INTEGER REFERENCES application_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL REFERENCES organization_departments(dept_id),
    project_name VARCHAR(150),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role_assigned VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    status VARCHAR(20),
    assigned_user_id INTEGER REFERENCES application_users(user_id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_level VARCHAR(10),
    message TEXT,
    source_component VARCHAR(50)
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON application_users TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO service_admin;

GRANT SELECT ON application_users TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO organizations (org_name, tax_id) VALUES ('Global Tech Solutions', 'TX-998877');
INSERT INTO organization_departments (org_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO projects (dept_id, project_name, budget) VALUES (1, 'Cloud Migration', 500000.00);

INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Migration sequence initialized', 'DB_MIGRATOR');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Tables created successfully', 'DB_MIGRATOR');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Users and permissions applied', 'DB_MIGRATOR');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Initial test records inserted', 'DB_MIGRATOR');

ALTER TABLE projects ADD COLUMN status_code INTEGER DEFAULT 1;
ALTER TABLE application_users ADD COLUMN language_pref VARCHAR(5) DEFAULT 'en';
ALTER TABLE system_logs ADD COLUMN transaction_ref UUID DEFAULT gen_random_uuid();
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE organizations ADD COLUMN region VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 5;
ALTER TABLE system_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE user_profiles ADD COLUMN signature TEXT;
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE organization_departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE system_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE organizations ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE organization_departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE application_users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE user_profiles ADD COLUMN social_links TEXT;
ALTER TABLE organizations ADD COLUMN industry_type VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN vacation_status VARCHAR(20);
ALTER TABLE application_users ADD COLUMN sso_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN payload TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE organization_departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE system_logs ADD COLUMN severity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_tasks TEXT;
ALTER TABLE user_profiles ADD COLUMN resume_data TEXT;
ALTER TABLE organizations ADD COLUMN headquarters_city VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN secondary_contact_email VARCHAR(100);
ALTER TABLE project_members ADD COLUMN remote_status BOOLEAN DEFAULT TRUE;
ALTER TABLE application_users ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE organizations ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE organization_departments ADD COLUMN room_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN skills_required TEXT;
ALTER TABLE application_users ADD COLUMN account_expiry DATE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE organizations ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_departments ADD COLUMN is_open_office BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE application_users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE organizations ADD COLUMN foundation_charter_text TEXT;
ALTER TABLE organization_departments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE application_users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN nickname VARCHAR(50);
ALTER TABLE organizations ADD COLUMN is_publicly_traded BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE project_members ADD COLUMN project_lead_id INTEGER;
ALTER TABLE application_users ADD COLUMN security_answer TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN hobby_list TEXT;
ALTER TABLE organizations ADD COLUMN stock_symbol VARCHAR(10);
ALTER TABLE organization_departments ADD COLUMN ventilation_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE application_users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE system_logs ADD COLUMN environmental_context TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE user_profiles ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE organizations ADD COLUMN primary_market VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN parking_spot_id VARCHAR(10)