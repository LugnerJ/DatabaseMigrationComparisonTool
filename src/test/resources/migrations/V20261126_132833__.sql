DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_user_role_admin;
DROP USER IF EXISTS app_user_role_viewer;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE organization_departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    manager_email VARCHAR(255)
);

CREATE TABLE system_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    joined_date DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INT
);

CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_user_id INT REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    status VARCHAR(50)
);

CREATE TABLE task_dependencies (
    dependency_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    depends_on_task_id INT REFERENCES project_tasks(task_id)
);

CREATE TABLE work_logs (
    log_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES system_users(user_id),
    work_date DATE,
    hours_worked DECIMAL(5, 2),
    log_description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id INT PRIMARY KEY,
    event_name VARCHAR(255),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INT,
    target_table VARCHAR(100),
    target_id INT
);

CREATE USER app_user_role_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_role_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_role_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_role_viewer;

ALTER TABLE organizations ADD COLUMN metadata_key VARCHAR(255);
ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE organizations ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE organizations ADD COLUMN contact_number VARCHAR(50);
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(255);
ALTER TABLE organizations ADD COLUMN country_code CHAR(3);
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(100);
ALTER TABLE organizations ADD COLUMN foundation_year INT;
ALTER TABLE organizations ADD COLUMN legal_entity_type VARCHAR(100);
ALTER TABLE organizations ADD COLUMN primary_contact_name VARCHAR(255);
ALTER TABLE organizations ADD COLUMN office_address TEXT;
ALTER TABLE organizations ADD COLUMN license_status VARCHAR(50);
ALTER TABLE organizations ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE organizations ADD COLUMN annual_revenue_bracket VARCHAR(50);
ALTER TABLE organizations ADD COLUMN diversity_score INT;
ALTER TABLE organizations ADD COLUMN compliance_officer VARCHAR(255);
ALTER TABLE organizations ADD COLUMN audit_cycle_months INT;
ALTER TABLE organizations ADD COLUMN sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN cloud_region VARCHAR(100);
ALTER TABLE organizations ADD COLUMN support_level VARCHAR(50);

ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE system_users ADD COLUMN department_id INT;
ALTER TABLE system_users ADD COLUMN job_title VARCHAR(255);
ALTER TABLE system_users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN access_level INT;
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(255);
ALTER TABLE system_users ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN direct_manager_id INT;
ALTER TABLE system_users ADD COLUMN clearance_level INT;
ALTER TABLE system_users ADD COLUMN training_status VARCHAR(100);
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE system_users ADD COLUMN session_timeout_minutes INT;
ALTER TABLE system_users ADD COLUMN is_remote BOOLEAN;
ALTER TABLE system_users ADD COLUMN preferred_language CHAR(2);
ALTER TABLE system_users ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN building_access_id VARCHAR(100);
ALTER TABLE system_users ADD COLUMN parking_spot_id VARCHAR(100);
ALTER TABLE system_users ADD COLUMN locker_number VARCHAR(50);
ALTER TABLE system_users ADD COLUMN signature_path VARCHAR(500);

ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN;
ALTER TABLE projects ADD COLUMN sensitivity_level INT;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_reimbursable BOOLEAN;
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(255);
ALTER TABLE projects ADD COLUMN downtime_sla_hours INT;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);