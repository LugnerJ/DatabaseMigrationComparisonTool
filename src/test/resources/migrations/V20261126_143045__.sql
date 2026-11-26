DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(100),
    preferred_language VARCHAR(10) DEFAULT 'en',
    last_login_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE
);
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'In Progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Beta', 75000.00, 'Planning');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Gamma', 120000.00, 'Completed');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Database Schema Setup', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Authentication Logic', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'API Endpoint Implementation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Load Testing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Documentation Writing', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Final Security Audit', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Refactor Legacy Code', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Deploy to Staging Environment', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Client Feedback Session', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cache Optimization', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Monitoring Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Post-Migration Cleanup', 1);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_code INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_rank INT DEFAULT 0;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
COMMENT ON TABLE users IS 'Master table for system users';
COMMENT ON TABLE projects IS 'List of all migration projects';
COMMENT ON TABLE project_tasks IS 'Detailed task tracking per project';
ALTER TABLE users ADD COLUMN security_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT DEFAULT 1;
ALTER TABLE users ADD COLUMN department_id INT;
ALTER TABLE project_members ADD COLUMN authorization_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN location_region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE project_tasks ADD COLUMN created_by INT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN audit_log_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN estimated_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_count INT DEFAULT 0;
ALTER TABLE users ADD COLUMN preferred_timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN public_facing_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN performance_metric_data TEXT;
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN account_recovery_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN password_expiry_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_count INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN authentication_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_group_id INT;
ALTER TABLE project_tasks ADD COLUMN original_estimation_hours INT;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN linked_services_json TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE users ADD COLUMN custom_theme_config TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN git_commit_hash VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN time_spent_total NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN account_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_impact_score INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN badge_list_array TEXT;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_status VARCHAR(50);
ALTER TABLE users ADD COLUMN session_timeout_seconds INT DEFAULT 3600;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE project_tasks ADD COLUMN automated_test_result BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN last_password_change_date DATE;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_override_date DATE;
ALTER TABLE users ADD COLUMN user_group_membership VARCHAR(255);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN final_delivery_date DATE;
ALTER TABLE user_profiles ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INT DEFAULT 0;
ALTER TABLE users ADD COLUMN user_notes TEXT;
ALTER TABLE projects ADD COLUMN contact_person_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_auto_scheduled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_edited_by INT;
ALTER TABLE users ADD COLUMN preferred_dashboard_layout VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_owner_id INT;
ALTER TABLE project_tasks ADD COLUMN priority_ranking INT;
ALTER TABLE user_profiles ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN setup_date DATE;
ALTER TABLE project_tasks ADD COLUMN archival_status VARCHAR(50);
ALTER TABLE users ADD COLUMN login_attempts_failed INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_shared_resource BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN career_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_status_update_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN linked_ticket_url VARCHAR(500);
ALTER TABLE users ADD COLUMN subscription_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_priority_score FLOAT DEFAULT 0.0;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id INT;
ALTER TABLE user_profiles ADD COLUMN professional_certs_text TEXT;
ALTER TABLE projects ADD COLUMN default_language_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN task_completion_percentage INT DEFAULT 0;
ALTER TABLE users ADD COLUMN is_bot BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_identifier_string VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_task_sync_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN preferred_units_system VARCHAR(10);
ALTER TABLE projects ADD COLUMN organization_unit_id INT;
ALTER TABLE project_tasks ADD COLUMN display_color_code VARCHAR(10);
ALTER TABLE users ADD COLUMN bio_summary TEXT;
ALTER TABLE projects ADD COLUMN project_completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN task_tag_list TEXT;
ALTER TABLE user_profiles ADD COLUMN public_profile_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status_code_int INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule_text TEXT;
ALTER TABLE users ADD COLUMN registration_channel VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_checkpoint_time TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN profile_completion_score INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN security_clearance_level INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN task_complexity_score INT DEFAULT 0;
ALTER TABLE users ADD COLUMN last_action_performed VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_vision_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN final_reviewer_id INT;
ALTER TABLE user_profiles ADD COLUMN account_status_flags INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE project_tasks ADD COLUMN notification_sent_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN custom_field_data TEXT;
ALTER TABLE projects ADD COLUMN project_location_coordinate_x NUMERIC(10,6);
ALTER TABLE projects ADD COLUMN project_location_coordinate_y NUMERIC(10,6);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN time_zone_offset_minutes INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN automated_billing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_sequence_index INT DEFAULT 0;
ALTER TABLE users ADD COLUMN audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_draft BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN external_profile_link VARCHAR(500)