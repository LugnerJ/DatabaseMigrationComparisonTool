DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    phone_number VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE department_staff (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    description TEXT,
    budget_allocated NUMERIC(15, 2),
    actual_spend NUMERIC(15, 2)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    contribution_hours INTEGER DEFAULT 0,
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    priority VARCHAR(20)
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_staff TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON department_staff TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN password_version INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN progress_log TEXT;
ALTER TABLE department_staff ADD COLUMN level_grade INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN security_question_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blockers_count INTEGER DEFAULT 0;
ALTER TABLE department_staff ADD COLUMN manager_report_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assigned_role_details TEXT;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE users ADD COLUMN account_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER DEFAULT 0;
ALTER TABLE department_staff ADD COLUMN department_access_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN work_history_json TEXT;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependencies_json TEXT;
ALTER TABLE department_staff ADD COLUMN employment_contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN corporate_entity_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN primary_contact_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log_summary TEXT;
ALTER TABLE department_staff ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN overhead_allocation_rate NUMERIC(5,2);
ALTER TABLE user_profiles ADD COLUMN mailing_address VARCHAR(255);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_pass BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN certification_list_json TEXT;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE department_staff ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN education_background_json TEXT;
ALTER TABLE users ADD COLUMN login_history_json TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE department_staff ADD COLUMN project_participation_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_building_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN awards_received_json TEXT;
ALTER TABLE users ADD COLUMN custom_theme_settings_json TEXT;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15,2);
ALTER TABLE department_staff ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN personal_web_url TEXT;
ALTER TABLE users ADD COLUMN notification_preferences_json TEXT;
ALTER TABLE projects ADD COLUMN project_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN linked_document_ids_json TEXT;
ALTER TABLE department_staff ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN skill_set_json TEXT;
ALTER TABLE users ADD COLUMN last_failed_attempt_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE department_staff ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN audit_trail_log_json TEXT;
ALTER TABLE user_profiles ADD COLUMN volunteer_activity_json TEXT;
ALTER TABLE users ADD COLUMN status_history_json TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_requirements_json TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_tasks_data_json TEXT;
ALTER TABLE department_staff ADD COLUMN training_hours_total INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region_head_user_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN travel_preferences_json TEXT;
ALTER TABLE users ADD COLUMN security_policy_version VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER DEFAULT 0;
ALTER TABLE department_staff ADD COLUMN termination_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN organization_structure_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN language_fluency_json TEXT;
ALTER TABLE users ADD COLUMN force_password_change_on_next_login BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_user_id INTEGER;
ALTER TABLE department_staff ADD COLUMN equipment_issued_json TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER DEFAULT 100;
ALTER TABLE user_profiles ADD COLUMN accessibility_needs_json TEXT;
ALTER TABLE users ADD COLUMN mfa_secret_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule_json TEXT;
ALTER TABLE department_staff ADD COLUMN role_description_long TEXT;
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN health_info_json TEXT;
ALTER TABLE users ADD COLUMN session_id_last VARCHAR(255)