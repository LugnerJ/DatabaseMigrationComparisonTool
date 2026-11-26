DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_viewer;
CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_system(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    due_date DATE,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users_system(user_id)
);
INSERT INTO users_system (username, email, account_level) VALUES ('admin_user', 'admin@example.com', 10);
INSERT INTO users_system (username, email, account_level) VALUES ('dev_user', 'dev@example.com', 5);
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Alpha', 'Core Infrastructure', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Beta', 'Customer Portal', 75000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Setup DB', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Configure Auth', 2, 'Pending');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Design UI', 1, 'Completed');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Setup API', 3, 'In Progress');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Contributor');
GRANT SELECT ON users_system TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT ALL PRIVILEGES ON users_system TO project_admin;
GRANT ALL PRIVILEGES ON projects TO project_admin;
GRANT ALL PRIVILEGES ON project_tasks TO project_admin;
GRANT ALL PRIVILEGES ON project_members TO project_admin;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS address TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS vacation_days INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_review_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS availability_percentage INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_factor VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS skill_level INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_gate_passed BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS certifications TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS objective TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS years_experience INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS time_zone VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS vision_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS reporting_line VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS key_milestone DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS iteration_number INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS employment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS logo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ticket_link TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS direct_supervisor VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS social_handle VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS steering_committee_members TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS developer_notes TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS probation_period_end DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS profile_color VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS governance_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS performance_rating NUMERIC(3, 2);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS job_title VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS work_location VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS related_task_ids TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS team_identifier VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_quota_gb INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS original_estimate_hours INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS daily_standup_status VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS access_card_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_cycle VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours_spent INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hardware_assets TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS software_license_key TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS onboarding_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS legal_entity VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS acceptance_criteria TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_allocation_pct INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_log TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS team_lead_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS training_completed_count INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_analyst_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS clearance_expiration_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS disciplinary_actions_count INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_health_color VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS office_floor_number INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS mentor_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS environmental_notes TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS seat_number VARCHAR(10);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS personal_website TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_frequency_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS buddy_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS final_test_report_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS remote_access_enabled BOOLEAN;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS password_reset_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS bug_tracking_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS security_badge_id VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS ip_restriction_range VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS support_sla_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS testing_framework_version VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_access_granted BOOLEAN;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS authentication_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_log_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_log_flag BOOLEAN;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS user_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archival_date DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_role_notes TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS federation_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_limit_cpu INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_modifier NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS local_manager_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_audit_log_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS automated_alert_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS business_value_score INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS temporary_access_end_date TIMESTAMP;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS primary_language_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_asset_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS primary_skill_code VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS account_status_change_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_subtasks_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_update_author_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS secondary_role_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS data_sharing_consent BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS daily_commute_mode VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS kpi_target_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS technical_debt_indicator BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS workstation_ip_address VARCHAR(45);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS digital_signature_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS migration_source_system VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS test_coverage_pct INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS data_classification_level VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_pipeline_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hardware_return_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS two_factor_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_summary_blob TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_template_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_membership_id_legacy VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS session_timeout_minutes INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_source_origin VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_test_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level_code INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_failed_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_window_hour INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS code_review_passed_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_membership_notes TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS user_group_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS infrastructure_cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_graph_path TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS external_vendor_reference VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS legacy_id_system VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS auto_scale_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_owner_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS active_membership_status BOOLEAN;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS user_license_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_owner_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_log_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS membership_type_code VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS account_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS data_encryption_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_override_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS team_allocation_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS mfa_backup_code_used BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_note_author_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_performance_check_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS user_avatar_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_classification_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_link TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS membership_activation_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS account_locked_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_currency_symbol VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_log_archive_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS assignment_priority INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_api_key_rotation DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_metadata_snapshot_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_audit_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_member_audit_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS email_notifications_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_governance_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS release_version_tag VARCHAR(20);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_role_hierarchy_level INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS user_registration_source VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS environmental_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_impact_analysis_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_team_sync_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS custom_settings_blob TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_start_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_due_reminder_sent BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS member_timezone_offset VARCHAR(10);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS user_last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_visibility_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_sequence_index INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_join_method VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS account_deletion_requested_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_logo_storage_path TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_estimated_cost NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_member_notes_blob TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS primary_work_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_optimization_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_final_approval_user_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_project_task_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_login_session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_history_blob TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_complexity_mapping_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_member_auth_token_id VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS user_preferences_json_data TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_kpi_monitoring_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_cleanup_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_member_kpi_score INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS data_processing_agreement_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_custom_fields_blob TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_resource_requirements_blob TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_member_history_blob TEXT;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS user_risk_profile_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_audit_log_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_dependency_chain_blob TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS project_member_activity_status VARCHAR(50)