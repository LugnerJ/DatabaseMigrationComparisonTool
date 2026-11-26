DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS project_admin;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login_date DATE,
    department_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    client_name VARCHAR(200),
    description TEXT,
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assignment VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(300),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_notes TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_rank INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT manager_role TO project_admin;
INSERT INTO user_profiles (username, email, department_code) VALUES ('admin_user', 'admin@company.com', 'MGMT');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration Alpha', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('System Security Audit', 25000.00, 'PLANNED');
INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Infrastructure Scaling', 120000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('Legacy Code Refactor', 45000.00, 'COMPLETED');
INSERT INTO projects (project_name, budget, status) VALUES ('Frontend Redesign', 75000.00, 'PLANNED');
INSERT INTO projects (project_name, budget, status) VALUES ('Internal Tool Development', 30000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('API Gateway Setup', 55000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('Data Pipeline Optimization', 65000.00, 'PLANNED');
INSERT INTO projects (project_name, budget, status) VALUES ('User Feedback Portal', 20000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('Compliance Reporting', 40000.00, 'COMPLETED');
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN mobile_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_owner VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN employee_id_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN remote_worker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN uptime_requirement_percentage NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE projects ADD COLUMN backup_enabled_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE user_profiles ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE user_profiles ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_status_update_time TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN social_security_fragment VARCHAR(4);
ALTER TABLE projects ADD COLUMN support_contract_expiry DATE;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN encryption_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN storage_limit_gb INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window_start_time TIME;
ALTER TABLE project_tasks ADD COLUMN task_metadata TEXT;
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN maintenance_window_end_time TIME;
ALTER TABLE project_tasks ADD COLUMN source_repository_url TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN global_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN legal_hold_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(4,2);
ALTER TABLE user_profiles ADD COLUMN exit_interview_date DATE;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN execution_order INTEGER;
ALTER TABLE user_profiles ADD COLUMN badge_access_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN hardware_requirements_description TEXT;
ALTER TABLE project_tasks ADD COLUMN duration_days INTEGER;
ALTER TABLE user_profiles ADD COLUMN access_key_identifier VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN slack_channel_name VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN user_photo_blob_ref VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN git_commit_hash VARCHAR(40);
ALTER TABLE user_profiles ADD COLUMN active_directory_guid VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email_list TEXT;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE user_profiles ADD COLUMN security_question_one TEXT;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN security_question_two TEXT;
ALTER TABLE projects ADD COLUMN total_lines_of_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_logic_expression TEXT;
ALTER TABLE user_profiles ADD COLUMN mfa_enabled_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cluster_node_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN traffic_load_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN password_last_change_date DATE;
ALTER TABLE projects ADD COLUMN downtime_tolerance_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_tags TEXT;
ALTER TABLE user_profiles ADD COLUMN time_zone_offset_str VARCHAR(10);
ALTER TABLE projects ADD COLUMN disaster_recovery_site VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN user_title_name VARCHAR(50)