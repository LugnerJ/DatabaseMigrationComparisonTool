DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;
CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    bio TEXT,
    preferences JSON,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES user_profiles(id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES user_profiles(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES user_profiles(id),
    task_name VARCHAR(500) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    status VARCHAR(50),
    due_date TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('admin_user', 'admin@company.com', 1, 'Main system administrator');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('dev_jane', 'jane@company.com', 1, 'Lead developer');
INSERT INTO projects (title, description, budget, manager_id) VALUES ('Cloud Migration', 'Moving infra to AWS', 50000.00, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Setup VPC', 1, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Configure RDS', 2, 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Data Sync', 3, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Security Audit', 1, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Logging setup', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'IAM roles', 1, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Backup strategy', 2, 12);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Monitoring', 3, 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'VPN config', 1, 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'SSL certs', 1, 2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS complexity_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_region VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS repo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS labels TEXT[];
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status_update_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_id UUID;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_of_dept INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS certifications TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS slack_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS work_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholders TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours_spent INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS language_prefs VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS contract_end_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS primary_language VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS arch_style VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS sprint_duration_days INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_test_run BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS reporting_to INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS release_version VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS linked_in_profile TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS domain_area VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS jira_ticket_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tech_stack TEXT[];
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_clearance_level INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_cost NUMERIC(10, 2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS business_unit VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS acceptance_criteria TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS full_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS creation_source VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_desk_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS template_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_points INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS access_level INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_priority INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS final_report_attached BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS skill_set TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_category VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS performance_rating INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS estimated_roi NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deployment_environment VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS manager_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS related_issue_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS active_features TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_engineer_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_security_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_matrix_value INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_modified_by INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS work_schedule_json TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS service_level_agreement TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS user_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS feedback_score INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS kpi_goals TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS migration_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_factor_score INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS custom_field_data TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS closure_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS exit_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_activity_log_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS execution_order INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_color_theme VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholder_contact_list TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS error_count INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tech_stack_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS biometric_id_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS original_task_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_relation VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_logo_path TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_milestone_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS retirement_plan_info TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_level_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_retry_count INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_remote_ip VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legal_contract_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_completion_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS favorite_tools TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ticket_type_category VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS personal_bio_text TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_summary_description TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS assigned_hardware_assets TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS regulatory_standard_compliance VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS parent_task_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS training_hours_completed INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS operational_readiness_score INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS jira_sprint_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_access_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS peer_reviewer_feedback TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_floor_number INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_allocation_method VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS total_work_log_minutes INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_visibility_setting VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_control_system VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_resolution_reason TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_medical_info TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_strategy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_recurrent_task BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_key_serial_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS final_archival_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_assurance_signoff_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS employee_handbook_ack BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_mitigation_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_sequence_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS personal_email_alias VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholder_feedback_url TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_variance_percentage NUMERIC(5, 2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_security_assessment_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS disaster_recovery_ref_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_workflow_state VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS employment_verification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS public_viewable_assets TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS performance_impact_rating INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS payroll_provider_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS bug_tracking_integration_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS employee_work_permits TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_policy_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS biometric_retry_count INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS secondary_lead_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS original_estimate_in_days INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS workspace_location_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_alert_threshold NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_visibility_level VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS assigned_license_keys TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_vendor_ids TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_deployment_log TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS career_level_rank INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_impact_score INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_template_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS data_access_scope VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS business_objectives_json TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_impact_value NUMERIC(15, 2);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contacts_json TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_classification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS QA_verification_history TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS performance_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS technical_debt_percentage INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS issue_reporter_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS system_access_expiry_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_review_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_execution_environment_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_notification_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS operational_metric_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_task_retry_limit INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS security_clearance_expiry DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholder_update_frequency_days INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS peer_review_completion_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS organizational_alignment_score INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_history_json TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_data_payload_json TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS user_security_profile_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS automated_reporting_channel VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS execution_priority_matrix_rank INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS digital_signature_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_utilization_forecast_json TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_dependency_chain_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS employee_onboarding_stage VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS business_value_roi_forecast NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_verification_evidence_blob_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_response_clearance_level INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_certification_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_pipeline_run_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS personal_development_plan_blob_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_risk_mitigation_data_json TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cross_team_dependency_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS cross_departmental_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS global_operational_compliance_rating INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_automated_test_suite_ref_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_emergency_contact_json TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS business_continuity_management_ref_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS system_integration_verification_payload_json TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS internal_security_policy_agreement_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS strategic_alignment_index INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_deployment_verification_status_code INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS specialized_clearance_access_json TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS international_data_transfer_agreement_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS end_to_end_validation_log_blob_id INT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS audit_trail_log_retention_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS performance_threshold_benchmark_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS root_cause_analysis_report_payload_json TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS system_access_revocation_event_payload_json TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lifecycle_management_event_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_metadata_schema_version VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_data_encryption_key_ref_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS automated_compliance_monitoring_config_json TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_execution_audit_trail_reference_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS user_authentication_flow_configuration_json TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS strategic_project_milestone_event_tracking_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_result_data_validation_payload_json TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS biometric_template_storage_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS business_intelligence_data_export_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_automated_cleanup_policy_configuration_json TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS organizational_permission_delegation_event_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cross_platform_sync_status_event_payload_json TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS end_user_acceptance_certification_reference_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS enterprise_access_management_token_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS automated_audit_compliance_report_generation_event_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS performance_optimization_analysis_log_reference_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS personal_data_protection_compliance_event_log_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS system_wide_operational_impact_assessment_payload_json TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS root_cause_analysis_automation_trigger_config_json TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS remote_session_security_telemetry_payload_json TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_closure_automated_workflow_execution_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_task_verification_security_signature_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS access_control_policy_version_sync_reference_id VARCHAR(100)