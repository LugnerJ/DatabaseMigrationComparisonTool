DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS readonly_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE readonly_user;
CREATE USER api_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_name VARCHAR(255),
    notes TEXT,
    internal_ref_id INTEGER,
    priority_level INTEGER DEFAULT 1,
    contact_email VARCHAR(255),
    office_phone VARCHAR(50),
    archive_date DATE
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    is_active BOOLEAN DEFAULT TRUE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    profile_picture_url TEXT,
    bio TEXT,
    status_message VARCHAR(500),
    security_question TEXT,
    security_answer TEXT,
    employee_number VARCHAR(50) UNIQUE,
    hire_date DATE,
    termination_date DATE,
    salary_grade INTEGER,
    last_password_change TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    owner_id INTEGER REFERENCES users_profiles(id),
    budget_allocated NUMERIC(15, 2),
    is_completed BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    category VARCHAR(100),
    phase VARCHAR(50),
    risk_level VARCHAR(20),
    tags VARCHAR(255),
    meta_info TEXT,
    version_number INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    external_reference VARCHAR(255)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_name VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER,
    notes TEXT,
    access_level VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    due_date DATE,
    priority VARCHAR(20),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    completion_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    resolution_details TEXT,
    approved_by INTEGER REFERENCES users_profiles(id)
);
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON users_profiles TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_tasks TO readonly_user;
GRANT SELECT ON project_members TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO api_service;
ALTER TABLE users_profiles ADD COLUMN internal_metadata TEXT;
ALTER TABLE projects ADD COLUMN configuration_data TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN authentication_token TEXT;
ALTER TABLE projects ADD COLUMN encryption_key TEXT;
ALTER TABLE project_members ADD COLUMN permission_set TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users_profiles(id);
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES users_profiles(id);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_history TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers_reason TEXT;
ALTER TABLE project_members ADD COLUMN workload_factor NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN confidential_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department_assignment_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE users_profiles ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reassign_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE users_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN legacy_project_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_result TEXT;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE users_profiles ADD COLUMN password_reset_token TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN reporting_group VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN last_activity_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN travel_availability BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN local_holiday_calendar_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN account_locked_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN success_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN mentor_assigned_id INTEGER REFERENCES users_profiles(id);
ALTER TABLE departments ADD COLUMN virtual_office_link TEXT;
ALTER TABLE users_profiles ADD COLUMN subscription_plan_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_reference_list TEXT;
ALTER TABLE project_members ADD COLUMN direct_report_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER;
ALTER TABLE users_profiles ADD COLUMN profile_completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_id_reference INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_workflow_config TEXT;
ALTER TABLE project_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN recovery_code_hash TEXT;
ALTER TABLE projects ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE project_members ADD COLUMN overtime_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER REFERENCES users_profiles(id);
ALTER TABLE users_profiles ADD COLUMN last_notification_read_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_code_ref VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN service_level_agreement_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN oauth_provider_id TEXT;
ALTER TABLE projects ADD COLUMN auto_close_after_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN industry_segment VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN display_timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_gates_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN time_tracking_id INTEGER;
ALTER TABLE project_members ADD COLUMN resource_group_id INTEGER;
ALTER TABLE departments ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN push_notification_token TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN user_story_link TEXT;
ALTER TABLE project_members ADD COLUMN project_specific_notes TEXT;
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN avatar_color_code VARCHAR(7);
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_step_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN temporary_access_expiry_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN external_crm_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN resource_management_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_link TEXT;
ALTER TABLE project_members ADD COLUMN manager_approval_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_service_department BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN bio_last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20)