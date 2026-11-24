DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    manager_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    role VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INT REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    estimated_hours INT,
    actual_hours INT,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    meta_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    assigned_role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assignee_id INT REFERENCES users(id),
    task_name VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    dependency_task_id INT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    estimated_duration_days INT,
    actual_duration_days INT,
    resolution_notes TEXT,
    priority_level VARCHAR(20)
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN head_count_capacity INT;
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(128);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building B', 250000.00, 'MKT-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Human Resources', 'Building C', 150000.00, 'HR-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Finance', 'Building A', 300000.00, 'FIN-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Research', 'Building D', 750000.00, 'RND-001');
INSERT INTO users (username, email, first_name, last_name, role) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin', 'SUPERUSER');
INSERT INTO users (username, email, first_name, last_name, role) VALUES ('dev_lead', 'dev@corp.com', 'John', 'Developer', 'LEAD');
INSERT INTO projects (title, owner_id, status, priority) VALUES ('Core Migration', 1, 'IN_PROGRESS', 1);
INSERT INTO projects (title, owner_id, status, priority) VALUES ('Cloud Shift', 2, 'PLANNED', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Database Schema Design', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'User Auth Implementation', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'Network Config', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'Load Balancer Setup', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'Monitoring Integration', 'LOW');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Backup Strategy', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Documentation Draft', 'LOW');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'External Testing', 'MEDIUM');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'CI/CD Pipeline', 'HIGH');
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Performance Tuning', 'MEDIUM');
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_score INT;
ALTER TABLE project_members ADD COLUMN is_active_contributor BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE departments ADD COLUMN tier_level INT;
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qc_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automated_test_result VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE users ADD COLUMN security_clearance_level INT;
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE projects ADD COLUMN sprint_length_weeks INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_members ADD COLUMN current_workload_percentage INT;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN related_jira_ticket VARCHAR(50);
ALTER TABLE project_members ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users ADD COLUMN account_activation_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE projects ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN last_review_date DATE;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_external_task BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_status VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_satisfaction_score INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_members ADD COLUMN performance_rating VARCHAR(10);
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN leave_status VARCHAR(50);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_extension VARCHAR(20);
ALTER TABLE projects ADD COLUMN delivery_deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN sequence_order INT;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE users ADD COLUMN preferred_workspace_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_centralized BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN task_template_id INT;
ALTER TABLE project_members ADD COLUMN total_hours_logged FLOAT;
ALTER TABLE users ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT[];
ALTER TABLE project_tasks ADD COLUMN sub_task_of_id INT;
ALTER TABLE project_members ADD COLUMN access_level_code INT;
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(128);
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN resource_group_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN time_spent_total FLOAT;
ALTER TABLE project_members ADD COLUMN skill_tags TEXT[];
ALTER TABLE users ADD COLUMN login_attempts_count INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN internal_designation VARCHAR(100);
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN annual_review_month INT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN impact_score INT;
ALTER TABLE project_members ADD COLUMN team_lead_id INT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN access_control_group_id INT;
ALTER TABLE projects ADD COLUMN legacy_project_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN active_session_count INT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN assigned_manager_name VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_communication_channel VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_start_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN onboarding_date DATE;
ALTER TABLE users ADD COLUMN is_service_account BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_zone_id INT;
ALTER TABLE projects ADD COLUMN development_methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_icon_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN status_update_frequency VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_reference VARCHAR(255);
ALTER TABLE project_members ADD COLUMN team_rank INT;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_units VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_index FLOAT;
ALTER TABLE users ADD COLUMN geo_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN administrative_unit_id INT;
ALTER TABLE projects ADD COLUMN audit_trail_log_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN team_capacity_factor FLOAT;
ALTER TABLE users ADD COLUMN is_subscribed_to_newsletter BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_head_id INT;
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE project_tasks ADD COLUMN risk_severity VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assigned_workstation_id VARCHAR(50);
ALTER TABLE users ADD COLUMN organization_unit_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_owner_id INT;
ALTER TABLE projects ADD COLUMN integration_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN work_in_progress_limit INT;
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_velocity_points INT;
ALTER TABLE project_members ADD COLUMN active_since DATE;
ALTER TABLE users ADD COLUMN is_restricted_user BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN infrastructure_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN bug_tracking_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contribution_weight FLOAT;
ALTER TABLE users ADD COLUMN identity_provider_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_office_location_id INT;
ALTER TABLE projects ADD COLUMN deployment_frequency_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance_expiry DATE;
ALTER TABLE users ADD COLUMN last_security_update TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN service_catalog_id INT;
ALTER TABLE projects ADD COLUMN project_phase_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INT;
ALTER TABLE project_members ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE users ADD COLUMN account_verification_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_management_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_folder_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN task_estimation_methodology VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_lead_assignment_date DATE;
ALTER TABLE users ADD COLUMN is_mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_critical_infrastructure BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_management_plan_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_commitment_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN task_assignment_priority INT;
ALTER TABLE users ADD COLUMN security_policy_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN cross_functional_lead_id INT;
ALTER TABLE projects ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria_text TEXT;
ALTER TABLE project_members ADD COLUMN team_collaboration_status VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_secret_key VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_outsourced BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_compliance_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_automation_script_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN project_access_expiry_date DATE;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN budget_approval_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN peer_feedback_score INT;
ALTER TABLE users ADD COLUMN failed_login_reset_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN fiscal_quarter_start VARCHAR(10);
ALTER TABLE projects ADD COLUMN technical_debt_score INT;
ALTER TABLE project_tasks ADD COLUMN is_sprint_task BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN project_participation_type VARCHAR(50);
ALTER TABLE users ADD COLUMN password_history_array TEXT[];
ALTER TABLE departments ADD COLUMN local_time_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_health_index FLOAT;
ALTER TABLE project_tasks ADD COLUMN task_urgency_score INT;
ALTER TABLE project_members ADD COLUMN project_contribution_percentage FLOAT;
ALTER TABLE users ADD COLUMN primary_team_id INT;
ALTER TABLE departments ADD COLUMN office_access_card_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders_approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN technical_specification_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN project_involvement_history TEXT;
ALTER TABLE users ADD COLUMN is_temp_user BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_budget_currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN automation_pipeline_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN bug_severity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN team_role_assignment_id VARCHAR(50);
ALTER TABLE users ADD COLUMN last_activity_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN project_owner_backup_id INT;
ALTER TABLE project_tasks ADD COLUMN task_complexity_description TEXT;
ALTER TABLE project_members ADD COLUMN contributor_notes TEXT;
ALTER TABLE users ADD COLUMN user_display_theme VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_access_level INT;
ALTER TABLE projects ADD COLUMN business_goal_alignment VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_completion_time_estimate INT;
ALTER TABLE project_members ADD COLUMN participation_status_change_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN notification_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN resource_management_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_id_sequence_number INT;
ALTER TABLE project_members ADD COLUMN assignment_type_code VARCHAR(20);
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN vendor_relationship_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_template_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qc_check_by_user_id INT;
ALTER TABLE project_members ADD COLUMN engagement_type VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_completion_percentage INT;
ALTER TABLE departments ADD COLUMN environmental_compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN status_change_reason_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_tracking_method VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_lead_notes TEXT;
ALTER TABLE users ADD COLUMN security_question_id INT;
ALTER TABLE departments ADD COLUMN service_manager_id INT;
ALTER TABLE projects ADD COLUMN client_project_identifier VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automated_deployment_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_request_id VARCHAR(50);
ALTER TABLE users ADD COLUMN security_answer_hash VARCHAR(128);
ALTER TABLE departments ADD COLUMN last_renovation_year INT;
ALTER TABLE projects ADD COLUMN project_visibility_tier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_priority_score INT;
ALTER TABLE project_members ADD COLUMN peer_reviewer_id INT;
ALTER TABLE users ADD COLUMN last_password_reset_by_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN emergency_evacuation_floor_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_collaboration_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_on_critical_path BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN project_access_method VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_settings_json TEXT;
ALTER TABLE departments ADD COLUMN department_head_signature_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_contract_expiry_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_dependency_sequence INT;
ALTER TABLE project_members ADD COLUMN project_contributor_seniority INT;
ALTER TABLE users ADD COLUMN last_failed_attempt_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN facility_usage_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_metadata_config_json TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_qa_test_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contributor_performance_notes TEXT;
ALTER TABLE users ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN organizational_unit_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_resource_tag_prefix VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_completion_condition_text TEXT;
ALTER TABLE project_members ADD COLUMN assignment_request_date DATE;
ALTER TABLE users ADD COLUMN account_locked_reason VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_management_contact_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_risk_mitigation_score INT;
ALTER TABLE project_tasks ADD COLUMN is_technical_debt_task BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN team_lead_assignment_notes TEXT;
ALTER TABLE users ADD COLUMN mfa_backup_codes_hash TEXT;
ALTER TABLE departments ADD COLUMN is_offsite BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_workflow_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN project_role_assignment_expiry DATE;
ALTER TABLE users ADD COLUMN security_logging_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN last_security_assessment_date DATE;
ALTER TABLE projects ADD COLUMN integration_environment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN task_automation_retry_limit INT;
ALTER TABLE project_members ADD COLUMN contributor_access_level_description TEXT;
ALTER TABLE users ADD COLUMN preferred_login_method VARCHAR(20);
ALTER TABLE departments ADD COLUMN service_continuity_plan_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_phase_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_validation_user_id INT;
ALTER TABLE project_members ADD COLUMN team_lead_role_id VARCHAR(50);
ALTER TABLE users ADD COLUMN password_expiry_date DATE;
ALTER TABLE departments ADD COLUMN physical_access_level_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_governance_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_rejection_reason_text TEXT;
ALTER TABLE project_members ADD COLUMN access_request_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN last_successful_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN environmental_safety_score INT;
ALTER TABLE projects ADD COLUMN client_representative_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_qa_test_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN project_contributor_rank_index INT;
ALTER TABLE users ADD COLUMN login_failure_count_total INT;
ALTER TABLE departments ADD COLUMN facility_maintenance_schedule_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_steering_committee_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN team_collaboration_notes TEXT;
ALTER TABLE users ADD COLUMN user_security_clearance_expiry DATE;
ALTER TABLE departments ADD COLUMN budget_tracking_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN resource_allocation_strategy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_validation_result_json TEXT;
ALTER TABLE project_members ADD COLUMN project_role_notes TEXT;
ALTER TABLE users ADD COLUMN last_failed_ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN regional_office_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_archival_reason_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_task_result_summary TEXT;
ALTER TABLE project_members ADD COLUMN participation_level_code INT;
ALTER TABLE users ADD COLUMN account_setup_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN physical_infrastructure_audit_date DATE;
ALTER TABLE projects ADD COLUMN client_billing_cycle_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_rejection_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN contributor_status_change_reason TEXT;
ALTER TABLE users ADD COLUMN identity_verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_management_notes TEXT;
ALTER TABLE projects ADD COLUMN project_template_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_estimation_units_count INT;
ALTER TABLE project_members ADD COLUMN team_lead_override_id INT;
ALTER TABLE users ADD COLUMN is_suspended BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN service_level_agreement_expiry DATE;
ALTER TABLE projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_impact_description TEXT;
ALTER TABLE project_members ADD COLUMN project_contributor_category VARCHAR(50);
ALTER TABLE users ADD COLUMN security_policy_consent_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN internal_department_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_objective_description TEXT;
ALTER TABLE project_tasks ADD COLUMN task_priority_category VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assignment_status_history TEXT;
ALTER TABLE users ADD COLUMN registration_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN physical_security_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_update_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN task_validation_status_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN member_access_status_change_date DATE;
ALTER TABLE users ADD COLUMN secondary_identity_provider_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN renovation_history_json TEXT;
ALTER TABLE projects ADD COLUMN resource_utilization_goal_percentage INT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_report_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN project_role_seniority_level INT;
ALTER TABLE users ADD COLUMN account_deactivation_reason TEXT;
ALTER TABLE departments ADD COLUMN service_continuity_contact_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN development_lifecycle_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_completion_verification_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_lead_assignment_notes_text TEXT;
ALTER TABLE users ADD COLUMN mfa_authentication_method_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_compliance_status_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN task_priority_weight_index INT;
ALTER TABLE project_members ADD COLUMN contributor_access_expiry_date DATE;
ALTER TABLE users ADD COLUMN security_training_completed_date DATE;
ALTER TABLE departments ADD COLUMN environmental_safety_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN resource_group_assignment_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_task_dependency_met BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN participation_seniority_index INT;
ALTER TABLE users ADD COLUMN last_security_audit_date DATE;
ALTER TABLE departments ADD COLUMN facility_access_card_policy_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_governance_committee_meeting_schedule TEXT;
ALTER TABLE project_tasks ADD COLUMN task_validation_result_description TEXT;
ALTER TABLE project_members ADD COLUMN team_lead_review_date DATE;
ALTER TABLE users ADD COLUMN account_last_password_change_source VARCHAR(50)