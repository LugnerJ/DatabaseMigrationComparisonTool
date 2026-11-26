DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_location VARCHAR(100),
    department_description TEXT
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hashed_password VARCHAR(255) DEFAULT 'iAmAHighlySecure!Password!1',
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    status VARCHAR(20) DEFAULT 'active',
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    years_of_experience INTEGER,
    phone_number VARCHAR(20),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER,
    project_lead INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    documentation_url VARCHAR(500),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20),
    category VARCHAR(50),
    phase VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    priority VARCHAR(20),
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    is_milestone BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP WITH TIME ZONE,
    task_complexity INTEGER,
    dependencies_mask VARCHAR(255),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assignment_role VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    commentary TEXT,
    hours_allocated NUMERIC(5, 2),
    reporting_line VARCHAR(100),
    efficiency_score NUMERIC(3, 2)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_type VARCHAR(50),
    joined_at DATE,
    left_at DATE,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER,
    notes TEXT,
    last_review_date DATE,
    manager_id INTEGER
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

ALTER TABLE users ADD COLUMN last_audit_id UUID DEFAULT gen_random_uuid();
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_rate_of_return NUMERIC(5, 4);
ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE users ADD COLUMN login_attempts_limit INTEGER DEFAULT 5;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_members ADD COLUMN assigned_department_id INTEGER;
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN risk_score NUMERIC(4, 2);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE users ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN shadow_user_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN architecture_diagram_path VARCHAR(500);
ALTER TABLE users ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN sprint_duration_days INTEGER;
ALTER TABLE tasks ADD COLUMN attachment_reference_id VARCHAR(100);
ALTER TABLE users ADD COLUMN sso_provider_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_code_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_graph_path VARCHAR(500);
ALTER TABLE users ADD COLUMN user_security_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN board_access_token VARCHAR(255);
ALTER TABLE tasks ADD COLUMN review_deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN security_question_1 VARCHAR(255);
ALTER TABLE departments ADD COLUMN climate_control_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_branch_strategy VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE users ADD COLUMN security_question_2 VARCHAR(255);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_mode VARCHAR(20);
ALTER TABLE tasks ADD COLUMN original_estimation_hours NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN last_failed_password_attempt TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN occupancy_capacity INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN is_flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN data_privacy_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_audit_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_active_ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN waste_management_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN licensing_agreement_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE users ADD COLUMN custom_theme_settings TEXT;
ALTER TABLE departments ADD COLUMN seating_plan_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_support_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_reason_text TEXT;
ALTER TABLE users ADD COLUMN device_id_binding VARCHAR(100);
ALTER TABLE departments ADD COLUMN hardware_inventory_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN service_level_agreement_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN testing_environment_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN two_factor_backup_code VARCHAR(255);
ALTER TABLE departments ADD COLUMN air_quality_sensor_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN deployment_priority_index INTEGER;
ALTER TABLE users ADD COLUMN account_recovery_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN furniture_asset_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN reporting_frequency_days INTEGER;
ALTER TABLE tasks ADD COLUMN technical_debt_indicator NUMERIC(3, 1);
ALTER TABLE users ADD COLUMN application_usage_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN janitorial_service_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN resource_allocation_method VARCHAR(50);
ALTER TABLE tasks ADD COLUMN change_request_ticket_id VARCHAR(50)