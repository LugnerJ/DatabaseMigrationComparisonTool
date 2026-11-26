DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_demo;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_demo WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20) DEFAULT 'PLANNING',
    manager_id INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(300) NOT NULL,
    task_priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    task_status VARCHAR(20) DEFAULT 'PENDING'
);

INSERT INTO users_profiles (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users_profiles (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Alpha Project', 50000.00, 'ACTIVE');
INSERT INTO projects (project_name, budget, status_code) VALUES ('Beta Project', 75000.00, 'COMPLETED');

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO app_user_demo;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN created_by_user INTEGER;
ALTER TABLE users_profiles ADD COLUMN internal_code CHAR(10);
ALTER TABLE users_profiles ADD COLUMN bio TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN vacation_days_available INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating SMALLINT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_index SMALLINT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN climate_impact_score SMALLINT;
ALTER TABLE users_profiles ADD COLUMN access_level_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_intensity_level SMALLINT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(200);
ALTER TABLE project_members ADD COLUMN project_clearance_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_control_passed BOOLEAN;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN operational_cost_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN assigned_room_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN manual_override_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN maintenance_cycle_months INTEGER;
ALTER TABLE users_profiles ADD COLUMN notification_preference_mask INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hardware_id_issued VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_data TEXT;
ALTER TABLE projects ADD COLUMN backup_server_ip VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN password_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN incident_report_log TEXT;
ALTER TABLE projects ADD COLUMN data_retention_period_days INTEGER;
ALTER TABLE project_members ADD COLUMN office_building_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retest_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN analytics_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN two_factor_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN owner_group_id INTEGER;
ALTER TABLE projects ADD COLUMN encryption_algorithm_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimation_variance_percent SMALLINT;
ALTER TABLE projects ADD COLUMN service_level_agreement_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN uptime_requirement_percent NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN transit_method VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN auto_delete_after_expiry BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN preferred_language_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN time_spent_total_minutes INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN entry_security_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN last_reviewed_date DATE;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN last_password_change_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider_identifier VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vehicle_plate_number VARCHAR(15);
ALTER TABLE project_tasks ADD COLUMN comment_thread_id INTEGER;
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN primary_tech_stack_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN locker_assignment_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_shift_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN domain_name_mapping VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN ip_whitelist_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN patch_version_required VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_environment_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN testing_environment_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_center_location_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN sso_provider_identifier VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_summary_short VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE project_members ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_body_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN profile_completion_score SMALLINT;
ALTER TABLE project_tasks ADD COLUMN expected_output_format VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle_type VARCHAR(20)