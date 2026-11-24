DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo'
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path VARCHAR(500),
    file_type VARCHAR(50),
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES departments(department_id),
    allocated_hours INTEGER,
    start_date DATE,
    end_date DATE
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE users ADD COLUMN active_directory_guid UUID;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN approved_by INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_attachments ADD COLUMN file_size_bytes BIGINT;
ALTER TABLE task_attachments ADD COLUMN checksum_sha256 VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate_hours DECIMAL(10,2);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN location_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocked_by_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_attachments ADD COLUMN creator_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN linked_in_profile VARCHAR(500);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN office_building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN functional_lead_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_start_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_attachments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN billable_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN workflow_id VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN quality_control_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN shadow_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN system_role VARCHAR(50);
ALTER TABLE departments ADD COLUMN external_partner_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_attachments ADD COLUMN storage_bucket_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_definition_json TEXT;
ALTER TABLE users ADD COLUMN authentication_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN reminder_interval_minutes INTEGER DEFAULT 60;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE users_profiles ADD COLUMN work_hours_preference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN reporting_line_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN organizational_unit_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_start_offset_days INTEGER;
ALTER TABLE tasks ADD COLUMN automated_deployment_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN original_filename VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER DEFAULT 100;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN audit_trail_group_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE project_members ADD COLUMN time_zone_offset_minutes INTEGER;
ALTER TABLE users ADD COLUMN is_mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN environmental_impact_score DECIMAL(5,2);
ALTER TABLE tasks ADD COLUMN critical_path_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN thumbnail_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier DECIMAL(5,2);
ALTER TABLE projects ADD COLUMN project_lifecycle_state VARCHAR(50);
ALTER TABLE users ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_segment_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_score DECIMAL(3,2);
ALTER TABLE users_profiles ADD COLUMN dietary_preferences VARCHAR(255);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN user_security_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN legacy_system_identifier VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN task_category_id VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN encryption_algorithm_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_reason_text TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE users ADD COLUMN current_work_location_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN acceptance_criteria_text TEXT;
ALTER TABLE task_comments ADD COLUMN file_link_id INTEGER REFERENCES task_attachments(attachment_id);
ALTER TABLE users_profiles ADD COLUMN github_username VARCHAR(255);
ALTER TABLE project_members ADD COLUMN last_active_in_project TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN onboarding_status_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN physical_address_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_certificate_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sub_task_dependency_mode VARCHAR(50);
ALTER TABLE task_attachments ADD COLUMN owner_group_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_type_classification VARCHAR(50)