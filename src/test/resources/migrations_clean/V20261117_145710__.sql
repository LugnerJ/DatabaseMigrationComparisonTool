DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS access_control_lists;
DROP TABLE IF EXISTS resource_usage;
DROP USER IF EXISTS service_account_admin;
DROP USER IF EXISTS service_account_read;

CREATE USER service_account_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    priority INTEGER,
    start_date DATE,
    end_date DATE,
    description TEXT
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER,
    last_login_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN,
    complexity_score INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    target_date TIMESTAMP,
    is_achieved BOOLEAN
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    actor_id INTEGER,
    target_table VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    environment VARCHAR(50),
    updated_at TIMESTAMP
);

CREATE TABLE access_control_lists (
    acl_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100),
    permission_mask INTEGER,
    user_id INTEGER REFERENCES user_profiles(user_id),
    granted_at TIMESTAMP
);

CREATE TABLE resource_usage (
    usage_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100),
    cpu_usage_pct FLOAT,
    memory_usage_mb INTEGER,
    recorded_at TIMESTAMP
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    assigned_role VARCHAR(100)
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_account_admin;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_note TEXT;
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);

ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN office_room VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);

ALTER TABLE projects ADD COLUMN budget_approved_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technologies TEXT;
ALTER TABLE projects ADD COLUMN delivery_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_threshold FLOAT;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_path VARCHAR(500);

ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN director_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_remote_workers BOOLEAN;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN public_contact_email VARCHAR(255);

ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN affected_rows INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN source_module VARCHAR(100);