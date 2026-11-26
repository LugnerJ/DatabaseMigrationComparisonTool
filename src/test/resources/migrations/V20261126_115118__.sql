DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_admin_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    bio TEXT,
    created_at TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSON,
    last_login TIMESTAMP
);

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    website_url VARCHAR(255)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    estimated_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER
);

INSERT INTO user_profiles (user_id, full_name, email, bio, created_at, preferences, last_login) 
VALUES (1, 'Alice Smith', 'alice@example.com', 'Lead Developer', NOW(), '{}', NOW());

INSERT INTO organizations (org_id, name, industry, established_date) 
VALUES (101, 'Global Tech', 'Software', '2020-01-01');

INSERT INTO projects (project_id, org_id, title, description, start_date, budget, priority, status) 
VALUES (1001, 101, 'Cloud Migration', 'Migrate on-prem servers', '2023-05-01', 50000.00, 1, 'Active');

INSERT INTO project_tasks (task_id, project_id, title, details, estimated_hours, due_date, complexity_level) 
VALUES (5001, 1001, 'Setup VPC', 'Configure network layers', 40, '2023-06-01', 5);

INSERT INTO project_tasks (task_id, project_id, title, details, estimated_hours, due_date, complexity_level) 
VALUES (5002, 1001, 'Setup IAM', 'Define user roles', 20, '2023-06-15', 3);

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE user_profiles ADD COLUMN salary_grade INTEGER;
ALTER TABLE user_profiles ADD COLUMN vacation_days INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN home_address TEXT;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN git_username VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN certifications TEXT;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN workspace_id INTEGER;

ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(100);
ALTER TABLE projects ADD COLUMN secondary_technology VARCHAR(100);
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN business_value INTEGER;
ALTER TABLE projects ADD COLUMN scalability_rating INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN testing_framework VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN build_server_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN monitoring_tool VARCHAR(100);
ALTER TABLE projects ADD COLUMN logging_tool VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN arch_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dev_environment_ready BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN performance_impact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN security_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN change_request_id VARCHAR(100);

ALTER TABLE organizations ADD COLUMN ceo_name VARCHAR(255);
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE organizations ADD COLUMN employee_count INTEGER;
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE organizations ADD COLUMN office_address TEXT;
ALTER TABLE organizations ADD COLUMN country_code VARCHAR(10);
ALTER TABLE organizations ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE organizations ADD COLUMN support_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN is_publicly_traded BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN stock_symbol VARCHAR(10);
ALTER TABLE organizations ADD COLUMN fiscal_year_end VARCHAR(10);
ALTER TABLE organizations ADD COLUMN parent_org_id INTEGER;
ALTER TABLE organizations ADD COLUMN sector VARCHAR(100);
ALTER TABLE organizations ADD COLUMN data_privacy_officer VARCHAR(255);
ALTER TABLE organizations ADD COLUMN dpo_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN service_level_agreement VARCHAR(255);
ALTER TABLE organizations ADD COLUMN contract_expiry_date DATE;
ALTER TABLE organizations ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE organizations ADD COLUMN currency_code VARCHAR(3);