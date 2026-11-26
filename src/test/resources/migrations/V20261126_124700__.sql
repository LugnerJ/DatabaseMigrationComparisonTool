DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    fk_user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    full_name VARCHAR(255),
    bio_text TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);
CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry_type VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    fk_org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    fk_dept_id INTEGER NOT NULL REFERENCES company_departments(dept_id),
    project_title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    fk_project_id INTEGER NOT NULL REFERENCES projects(project_id),
    fk_user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role_description VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    fk_project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    priority_level INTEGER,
    assigned_to_user_id INTEGER REFERENCES application_users(user_id)
);
INSERT INTO application_users (username, email_address) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO organizations (org_name, industry_type) VALUES ('Tech Innovations', 'Software');
INSERT INTO company_departments (fk_org_id, dept_name, dept_code) VALUES (1, 'Development', 'DEV');
INSERT INTO projects (fk_dept_id, project_title, budget) VALUES (1, 'Core Architecture', 50000.00);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'Database Schema Setup', 1);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'API Documentation', 2);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'CI/CD Pipeline', 3);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'Security Audit', 1);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'Frontend Integration', 2);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'Testing Framework', 3);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'Cloud Deployment', 4);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'User Authentication', 1);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'Data Migration', 2);
INSERT INTO project_tasks (fk_project_id, task_name, priority_level) VALUES (1, 'Monitoring Setup', 3);
GRANT SELECT, INSERT, UPDATE ON application_users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON organizations TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_app_user;
ALTER TABLE application_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'open';
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE project_members ADD COLUMN joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE application_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE organizations ADD COLUMN street_address VARCHAR(255);
ALTER TABLE organizations ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE company_departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE organizations ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE application_users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN access_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN budget_center_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE application_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE organizations ADD COLUMN description_text TEXT;
ALTER TABLE company_departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE application_users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN label_tags TEXT;
ALTER TABLE organizations ADD COLUMN founded_year INTEGER;
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN task_authorization_key VARCHAR(50);
ALTER TABLE application_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN reporting_manager VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN daily_capacity_limit NUMERIC(5, 2);
ALTER TABLE application_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE user_profiles ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN subsidiary_count INTEGER;
ALTER TABLE company_departments ADD COLUMN access_restriction_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN primary_skillset VARCHAR(255);
ALTER TABLE application_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assignment_source VARCHAR(50);
ALTER TABLE application_users ADD COLUMN force_password_reset BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN personal_web_page VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN related_jira_ticket VARCHAR(50);
ALTER TABLE organizations ADD COLUMN global_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated_weekly NUMERIC(5, 2);
ALTER TABLE application_users ADD COLUMN terms_accepted_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN blockers_found_count INTEGER DEFAULT 0;
ALTER TABLE organizations ADD COLUMN corporate_tier VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN is_virtual_team BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hourly_billing_rate NUMERIC(12, 2);
ALTER TABLE application_users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN ticker_symbol VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN primary_language VARCHAR(5);
ALTER TABLE project_members ADD COLUMN feedback_rating_avg NUMERIC(3, 2);
ALTER TABLE application_users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE user_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN flag_reason VARCHAR(255);
ALTER TABLE organizations ADD COLUMN stock_exchange VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN support_channel_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE application_users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN estimated_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE organizations ADD COLUMN legal_registration_number VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN holiday_calendar_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_end_date DATE;
ALTER TABLE application_users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN signature_text TEXT;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours NUMERIC(10, 2);
ALTER TABLE organizations ADD COLUMN contact_person_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN remote_work_policy_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN bonus_tier VARCHAR(20);
ALTER TABLE application_users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN profile_privacy_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN access_group_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE organizations ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN project_engagement_start_date DATE;
ALTER TABLE application_users ADD COLUMN oauth_provider_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN alias_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN work_log_summary TEXT;
ALTER TABLE organizations ADD COLUMN holding_company_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN project_management_tool_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN role_seniority_level VARCHAR(20);
ALTER TABLE application_users ADD COLUMN mfa_recovery_codes TEXT;
ALTER TABLE user_profiles ADD COLUMN bio_visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN board_view_configuration TEXT;
ALTER TABLE project_tasks ADD COLUMN task_color_code VARCHAR(7)