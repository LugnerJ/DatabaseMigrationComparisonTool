DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS base_users;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    headquarters_city VARCHAR(100),
    revenue_usd NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50) UNIQUE
);
CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    department_name VARCHAR(150) NOT NULL,
    budget_allocation NUMERIC(12, 2),
    floor_number INT,
    contact_email VARCHAR(255)
);
CREATE TABLE base_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    account_status VARCHAR(20)
);
CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES base_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    phone_number VARCHAR(30),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    bio TEXT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    project_title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    priority_level INT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES base_users(user_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(10, 2)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES base_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1)
);
ALTER TABLE companies ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE base_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
INSERT INTO companies (company_id, name, industry, registration_date, headquarters_city, revenue_usd, is_active, tax_identifier, internal_code) VALUES (1, 'TechCorp', 'Software', '2023-01-01', 'San Francisco', 5000000.00, TRUE, 'TC-001', 'TC-INT-001');
INSERT INTO company_departments (department_id, company_id, department_name, budget_allocation, floor_number, contact_email) VALUES (1, 1, 'Engineering', 1200000.00, 5, 'eng@techcorp.com');
INSERT INTO base_users (user_id, username, email, created_at, last_login, account_status, preferred_language) VALUES (1, 'admin_user', 'admin@techcorp.com', CURRENT_TIMESTAMP, NULL, 'ACTIVE', 'EN');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, date_of_birth, phone_number, address_line_1, city, postal_code, bio) VALUES (1, 1, 'John', 'Doe', '1990-05-15', '555-0101', '123 Main St', 'San Francisco', '94105', 'Senior Developer');
INSERT INTO projects (project_id, company_id, project_title, description, start_date, end_date, estimated_cost, priority_level, project_manager_id) VALUES (1, 1, 'Migration V1', 'Infrastructure migration project', '2024-01-01', '2024-12-31', 250000.00, 1, 1);
INSERT INTO project_members (member_id, project_id, user_id, role_description, joined_date, hourly_rate) VALUES (1, 1, 1, 'Lead Architect', '2024-01-02', 150.00);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, task_description, due_date, is_completed, estimated_hours) VALUES (1, 1, 1, 'Setup DB', 'Initialize postgres tables', '2024-02-01 17:00:00', FALSE, 40.0);
INSERT INTO companies (company_id, name, industry, registration_date, headquarters_city, revenue_usd, is_active, tax_identifier, internal_code) VALUES (2, 'BioHealth', 'Biotech', '2022-06-15', 'Boston', 8000000.00, TRUE, 'BH-002', 'BH-INT-002');
INSERT INTO company_departments (department_id, company_id, department_name, budget_allocation, floor_number, contact_email) VALUES (2, 2, 'R&D', 3000000.00, 2, 'research@biohealth.com');
INSERT INTO base_users (user_id, username, email, created_at, last_login, account_status, preferred_language) VALUES (2, 'scientist_01', 'sci@biohealth.com', CURRENT_TIMESTAMP, NULL, 'ACTIVE', 'EN');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, date_of_birth, phone_number, address_line_1, city, postal_code, bio) VALUES (2, 2, 'Jane', 'Smith', '1985-09-20', '555-0202', '456 Lab Ave', 'Boston', '02108', 'Lead Researcher');
INSERT INTO projects (project_id, company_id, project_title, description, start_date, end_date, estimated_cost, priority_level, project_manager_id) VALUES (2, 2, 'Clinical Trials', 'Phase 3 trial analysis', '2024-03-01', '2025-03-01', 1000000.00, 2, 2);
INSERT INTO project_members (member_id, project_id, user_id, role_description, joined_date, hourly_rate) VALUES (2, 2, 2, 'Project Lead', '2024-03-05', 200.00);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, task_description, due_date, is_completed, estimated_hours) VALUES (2, 2, 2, 'Data Collection', 'Compile clinical trial results', '2024-06-01 12:00:00', FALSE, 120.5);
ALTER TABLE user_profiles ADD COLUMN internal_rating INT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE base_users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE company_departments ADD COLUMN management_level INT;
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_weight INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE base_users ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE companies ADD COLUMN global_region VARCHAR(50);
ALTER TABLE companies ADD COLUMN market_cap_category VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN github_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN office_building_name VARCHAR(255);
ALTER TABLE companies ADD COLUMN fiscal_year_end_month INT;
ALTER TABLE base_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_company_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE companies ADD COLUMN headquarters_zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_fully_virtual BOOLEAN;
ALTER TABLE base_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN stock_ticker_symbol VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE base_users ADD COLUMN ip_whitelist VARCHAR(1000);
ALTER TABLE project_members ADD COLUMN performance_metric_score NUMERIC(4, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE companies ADD COLUMN parent_company_id INT;
ALTER TABLE user_profiles ADD COLUMN internal_id_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE base_users ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE companies ADD COLUMN board_member_count INT;
ALTER TABLE projects ADD COLUMN billing_cycle_days INT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_user_id INT;
ALTER TABLE user_profiles ADD COLUMN office_room_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contractual_obligation_flag BOOLEAN;
ALTER TABLE companies ADD COLUMN public_disclosure_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN contract_template_id INT;
ALTER TABLE base_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN original_estimation_hours NUMERIC(5, 1);
ALTER TABLE companies ADD COLUMN incorporation_state VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN professional_certifications TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard_id INT;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_link VARCHAR(1000);
ALTER TABLE company_departments ADD COLUMN site_location_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_owner_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN annual_tax_filing_date DATE;
ALTER TABLE project_members ADD COLUMN project_access_level INT;
ALTER TABLE base_users ADD COLUMN notification_preferences JSON;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN blocking_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_model_version VARCHAR(20);
ALTER TABLE companies ADD COLUMN is_subsidiary BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feedback_score INT;
ALTER TABLE company_departments ADD COLUMN floor_area_sqft NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN template_used_id INT;
ALTER TABLE user_profiles ADD COLUMN previous_employer_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN full_time_equivalent_ratio NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE companies ADD COLUMN entity_type VARCHAR(50);
ALTER TABLE base_users ADD COLUMN user_level INT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_relationship VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_location_city VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN department_head_id INT;
ALTER TABLE base_users ADD COLUMN account_setup_complete BOOLEAN;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE companies ADD COLUMN primary_contact_id INT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN internal_reference_number VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN bio_summary VARCHAR(1000);
ALTER TABLE project_members ADD COLUMN utilization_percentage INT;
ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE companies ADD COLUMN legal_registration_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN escalation_level INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_members ADD COLUMN current_workload_hours NUMERIC(5, 1);
ALTER TABLE company_departments ADD COLUMN department_mission_statement TEXT;
ALTER TABLE base_users ADD COLUMN secondary_security_question VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN impact_assessment_score INT;
ALTER TABLE companies ADD COLUMN headquarters_country VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_client_reference VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN graduation_year INT;
ALTER TABLE project_members ADD COLUMN onboarding_status VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN energy_efficiency_rating INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE base_users ADD COLUMN session_timeout_minutes INT;
ALTER TABLE projects ADD COLUMN project_methodology VARCHAR(50);
ALTER TABLE companies ADD COLUMN sector_code VARCHAR(20)