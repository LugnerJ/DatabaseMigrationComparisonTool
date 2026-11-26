DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_audit_log;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS department_groups;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS api_user_dev;

CREATE TABLE organization_metadata (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    max_concurrent_sessions INT,
    internal_ref_id UUID
);

CREATE TABLE department_groups (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    head_of_department VARCHAR(100),
    active_status BOOLEAN,
    parent_dept_id INT,
    fiscal_start_month INT,
    office_location VARCHAR(100)
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    email_address VARCHAR(255),
    dept_id INT REFERENCES department_groups(dept_id),
    role_level INT,
    last_login TIMESTAMP,
    is_admin BOOLEAN,
    created_on DATE,
    account_status VARCHAR(20)
);

CREATE TABLE users_audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    action_type VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    severity_level INT,
    affected_rows INT,
    details TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    owner_id INT REFERENCES system_users(user_id),
    priority_index INT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_description VARCHAR(100),
    assigned_date DATE,
    access_level INT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    completion_percentage INT,
    task_priority VARCHAR(20),
    tags TEXT[],
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE api_user_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON department_groups TO manager_role;
GRANT SELECT ON system_users TO manager_role;

GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON users_audit_log TO analyst_role;

GRANT SELECT, INSERT ON users_audit_log TO api_user_dev;
GRANT SELECT ON system_users TO api_user_dev;

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE system_users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE system_users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE system_users ADD COLUMN desk_number INT;
ALTER TABLE system_users ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE system_users ADD COLUMN certification_level INT;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE system_users ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE system_users ADD COLUMN hourly_rate_multiplier NUMERIC(5, 2);
ALTER TABLE system_users ADD COLUMN tax_id_number VARCHAR(30);
ALTER TABLE system_users ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE system_users ADD COLUMN performance_score INT;
ALTER TABLE system_users ADD COLUMN years_of_service INT;
ALTER TABLE system_users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE system_users ADD COLUMN medical_clearance BOOLEAN;
ALTER TABLE system_users ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE system_users ADD COLUMN emergency_pin INT;
ALTER TABLE system_users ADD COLUMN security_clearance_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_milestone_count INT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN review_cycle_days INT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN contingency_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN license_agreement_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE projects ADD COLUMN software_stack_version VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_color_code VARCHAR(10);