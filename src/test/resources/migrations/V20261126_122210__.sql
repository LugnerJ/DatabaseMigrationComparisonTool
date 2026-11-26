DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences VARCHAR(1000)
);
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    established_date DATE,
    industry_type VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    created_by INTEGER REFERENCES user_profiles(user_id)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_dev;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
INSERT INTO organizations (org_id, org_name, contact_email, established_date, industry_type) VALUES (1, 'Global Tech', 'contact@globaltech.com', '2000-01-01', 'Software');
INSERT INTO organizations (org_id, org_name, contact_email, established_date, industry_type) VALUES (2, 'Data Corp', 'info@datacorp.com', '2010-05-15', 'Data Analytics');
INSERT INTO user_profiles (user_id, username, email, created_at, is_active, preferences) VALUES (101, 'admin_user', 'admin@tech.com', CURRENT_TIMESTAMP, TRUE, 'dark_mode');
INSERT INTO user_profiles (user_id, username, email, created_at, is_active, preferences) VALUES (102, 'dev_user', 'dev@tech.com', CURRENT_TIMESTAMP, TRUE, 'light_mode');
INSERT INTO projects (project_id, org_id, project_name, budget, start_date, end_date, status) VALUES (5001, 1, 'Cloud Migration', 50000.00, '2023-01-01', '2023-12-31', 'IN_PROGRESS');
INSERT INTO projects (project_id, org_id, project_name, budget, start_date, end_date, status) VALUES (5002, 2, 'AI Integration', 75000.00, '2024-02-01', '2025-02-01', 'PLANNED');
INSERT INTO project_members (member_id, project_id, user_id, role_name, assigned_at) VALUES (9001, 5001, 102, 'Lead Developer', CURRENT_TIMESTAMP);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, created_by) VALUES (10001, 5001, 'Setup VPC', 'Configure network infrastructure', 1, '2023-03-01 09:00:00', 101);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, created_by) VALUES (10002, 5001, 'Migrate DB', 'Move legacy data', 2, '2023-06-01 17:00:00', 102);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, created_by) VALUES (10003, 5002, 'Data Collection', 'Gather training datasets', 1, '2024-03-15 12:00:00', 101);
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN department_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE organizations ADD COLUMN office_location VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN status_label VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER DEFAULT 0;
ALTER TABLE organizations ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_members ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE organizations ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_feedback_score NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE organizations ADD COLUMN parent_company_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_list VARCHAR(1000);
ALTER TABLE user_profiles ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE organizations ADD COLUMN branch_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_members ADD COLUMN skill_set VARCHAR(500);
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN bio_text VARCHAR(1000);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE organizations ADD COLUMN total_employees INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_members ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE organizations ADD COLUMN is_active_taxpayer BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE organizations ADD COLUMN headquarters_address VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deployment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE organizations ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_theme VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_onboarding_complete BOOLEAN;
ALTER TABLE organizations ADD COLUMN incorporation_country VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_access_level VARCHAR(20);
ALTER TABLE organizations ADD COLUMN annual_turnover NUMERIC(20, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE user_profiles ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE organizations ADD COLUMN ticker_symbol VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN password_last_changed DATE;
ALTER TABLE projects ADD COLUMN roadmap_file_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN is_team_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN legal_entity_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN security_questions_set BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_members ADD COLUMN internal_notes TEXT;
ALTER TABLE organizations ADD COLUMN core_values TEXT;
ALTER TABLE project_tasks ADD COLUMN closure_summary TEXT;
ALTER TABLE user_profiles ADD COLUMN account_created_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN archived_date DATE;
ALTER TABLE project_members ADD COLUMN is_internal_employee BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN oauth_provider VARCHAR(50)