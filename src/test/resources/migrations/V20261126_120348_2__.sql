DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS reporting_service;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INT DEFAULT 1
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    full_name VARCHAR(255),
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    bio TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    deadline DATE,
    priority INT,
    status VARCHAR(50)
);

CREATE TABLE user_projects (
    mapping_id INT PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    project_id INT REFERENCES projects(project_id),
    role_description VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    estimated_hours INT,
    assigned_to INT REFERENCES users(user_id)
);

CREATE USER reporting_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO reporting_service;
GRANT SELECT ON users TO reporting_service;
GRANT SELECT ON projects TO reporting_service;
GRANT SELECT ON project_tasks TO reporting_service;

GRANT SELECT, INSERT, UPDATE ON departments TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO data_analyst;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN created_by INT;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE users ADD COLUMN authentication_token VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN office_building VARCHAR(100);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(512);
ALTER TABLE employee_profiles ADD COLUMN skills_array TEXT;
ALTER TABLE employee_profiles ADD COLUMN years_of_experience INT;
ALTER TABLE users ADD COLUMN password_expiry_date DATE;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN project_sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN medical_notes TEXT;
ALTER TABLE users ADD COLUMN security_question_one TEXT;
ALTER TABLE users ADD COLUMN security_answer_one TEXT;
ALTER TABLE departments ADD COLUMN compliance_officer_id INT;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_log_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN regression_test_suite_id VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN primary_skill_category VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN secondary_skill_category VARCHAR(100);
ALTER TABLE users ADD COLUMN biometric_id_reference VARCHAR(255);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_manager_id INT;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN critical_path_indicator BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN clearance_level_id INT;
ALTER TABLE users ADD COLUMN session_timeout_duration INT;
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN environmental_policy_compliant BOOLEAN;
ALTER TABLE projects ADD COLUMN sustainability_rating FLOAT;
ALTER TABLE projects ADD COLUMN carbon_offset_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN ergonomic_equipment_id VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_reset_date DATE;
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN procurement_lead_id INT;
ALTER TABLE departments ADD COLUMN vendor_portal_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN partner_org_id INT;
ALTER TABLE projects ADD COLUMN contract_signed_date DATE;
ALTER TABLE project_tasks ADD COLUMN user_story_points INT;
ALTER TABLE project_tasks ADD COLUMN kanban_column_index INT;
ALTER TABLE employee_profiles ADD COLUMN project_preferences_notes TEXT;
ALTER TABLE employee_profiles ADD COLUMN mentor_user_id INT;
ALTER TABLE users ADD COLUMN avatar_image_url VARCHAR(512);
ALTER TABLE users ADD COLUMN signature_file_reference VARCHAR(512);
ALTER TABLE departments ADD COLUMN internal_wiki_page_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_signature VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_mitigation_strategy TEXT;
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN task_verification_signature VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN code_review_passed BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN education_degree_title VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN university_name VARCHAR(255);
ALTER TABLE users ADD COLUMN two_factor_backup_codes TEXT;
ALTER TABLE users ADD COLUMN identity_verification_score INT;
ALTER TABLE departments ADD COLUMN emergency_evacuation_point VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN project_type_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_internal_id INT;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;