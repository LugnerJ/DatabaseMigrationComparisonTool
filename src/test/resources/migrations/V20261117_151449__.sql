DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    budget NUMERIC(15, 2),
    department_head TEXT
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    role_level INTEGER DEFAULT 1,
    hire_date DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    bio TEXT,
    skills TEXT[]
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    budget_allocated NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER DEFAULT 1,
    task_notes TEXT,
    estimated_hours NUMERIC(5, 2)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_logged NUMERIC(6, 2) DEFAULT 0.00
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG-01', 'North Wing', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT-01', 'South Wing', 250000.00);

INSERT INTO users_profiles (username, email, department_id, role_level) VALUES ('alice_eng', 'alice@company.com', 1, 5);
INSERT INTO users_profiles (username, email, department_id, role_level) VALUES ('bob_mkt', 'bob@company.com', 2, 3);

INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Migration Alpha', 'System database migration', 'active', 10, 1, 10000.00);
INSERT INTO projects (title, description, status, priority, manager_id, budget_allocated) VALUES ('Web Redesign', 'Frontend overhaul', 'active', 5, 2, 5000.00);

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Initial Schema Setup', 1, CURRENT_DATE + INTERVAL '7 days', 20.00);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'User Migration Script', 1, CURRENT_DATE + INTERVAL '14 days', 15.00);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'CSS Grid Layout', 2, CURRENT_DATE + INTERVAL '3 days', 8.50);

INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned) VALUES (1, 1, 'Starting primary schema definitions.', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_pinned) VALUES (1, 1, 'Adding constraints for data integrity.', FALSE);

INSERT INTO project_assignments (project_id, user_id, role_name, hours_logged) VALUES (1, 1, 'Lead Developer', 40.00);
INSERT INTO project_assignments (project_id, user_id, role_name, hours_logged) VALUES (2, 2, 'Project Coordinator', 12.00);

ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level TEXT DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN department_email TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE users_profiles ADD COLUMN office_phone TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE tasks ADD COLUMN created_by TEXT;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE users_profiles ADD COLUMN access_key TEXT;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_mode TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users_profiles ADD COLUMN salary_band TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE users_profiles ADD COLUMN status_code INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN estimated_end_date DATE;
ALTER TABLE users_profiles ADD COLUMN time_zone TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN category_tag TEXT;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE departments ADD COLUMN primary_product_line TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_reference TEXT;
ALTER TABLE project_assignments ADD COLUMN vendor_code TEXT;
ALTER TABLE users_profiles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN financial_code TEXT;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flag_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_duration_days INTEGER;
ALTER TABLE users_profiles ADD COLUMN legacy_system_id TEXT;
ALTER TABLE departments ADD COLUMN tax_entity_id TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE task_comments ADD COLUMN original_message_id TEXT;
ALTER TABLE project_assignments ADD COLUMN insurance_provider TEXT;
ALTER TABLE users_profiles ADD COLUMN hardware_id_assigned TEXT;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE projects ADD COLUMN security_policy_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code TEXT;
ALTER TABLE task_comments ADD COLUMN platform_source TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN training_status_id INTEGER;
ALTER TABLE departments ADD COLUMN fleet_management_code TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN incident_priority INTEGER;
ALTER TABLE task_comments ADD COLUMN verification_hash TEXT;
ALTER TABLE project_assignments ADD COLUMN workspace_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN security_zone_level INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN root_cause_analysis TEXT;
ALTER TABLE task_comments ADD COLUMN author_signature TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_certified BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN pension_fund_id TEXT;
ALTER TABLE departments ADD COLUMN local_gov_registration TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN moderation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN tax_deduction_rate NUMERIC(5, 2);
ALTER TABLE users_profiles ADD COLUMN certification_expiry_date DATE;
ALTER TABLE departments ADD COLUMN infrastructure_cost_center TEXT;
ALTER TABLE projects ADD COLUMN risk_rating_id INTEGER;
ALTER TABLE tasks ADD COLUMN ticket_system_reference TEXT;
ALTER TABLE task_comments ADD COLUMN system_log_id TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE users_profiles ADD COLUMN badge_id TEXT;
ALTER TABLE departments ADD COLUMN hazardous_material_handled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE tasks ADD COLUMN completion_verification_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN travel_allowance NUMERIC(8, 2);
ALTER TABLE users_profiles ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN sustainability_initiative_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN sprint_goal_tag TEXT;
ALTER TABLE task_comments ADD COLUMN is_private_note BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN remote_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN language_preference TEXT;
ALTER TABLE departments ADD COLUMN secondary_location_code TEXT;
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id TEXT;
ALTER TABLE tasks ADD COLUMN emergency_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_history_reference TEXT;
ALTER TABLE project_assignments ADD COLUMN clearance_verification_date DATE;
ALTER TABLE users_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE departments ADD COLUMN audit_frequency_days INTEGER;
ALTER TABLE projects ADD COLUMN storage_bucket_path TEXT;
ALTER TABLE tasks ADD COLUMN verification_token TEXT;
ALTER TABLE task_comments ADD COLUMN mention_list_ids INTEGER[];
ALTER TABLE project_assignments ADD COLUMN task_authorization_level INTEGER;
ALTER TABLE users_profiles ADD COLUMN onboarding_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN maintenance_priority INTEGER;
ALTER TABLE projects ADD COLUMN archival_policy_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_status_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_type TEXT;
ALTER TABLE project_assignments ADD COLUMN user_rating_score INTEGER;
ALTER TABLE users_profiles ADD COLUMN password_expiry_date DATE;
ALTER TABLE departments ADD COLUMN management_style_code TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_status TEXT;
ALTER TABLE tasks ADD COLUMN task_group_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN biometric_reference_hash TEXT;
ALTER TABLE departments ADD COLUMN waste_disposal_protocol_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_body_name TEXT;
ALTER TABLE tasks ADD COLUMN automation_pipeline_id INTEGER;
ALTER TABLE task_comments ADD COLUMN archival_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workstation_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN preferred_notification_method TEXT;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_blob_key TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id_reference TEXT;
ALTER TABLE users_profiles ADD COLUMN work_history_summary TEXT;
ALTER TABLE departments ADD COLUMN public_safety_level INTEGER;
ALTER TABLE projects ADD COLUMN financial_year_reference TEXT;
ALTER TABLE tasks ADD COLUMN time_spent_manual NUMERIC(6, 2);
ALTER TABLE task_comments ADD COLUMN formatting_template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN login_attempts_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN regional_sales_territory TEXT;
ALTER TABLE projects ADD COLUMN resource_planning_model_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_classification_id INTEGER;
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN compliance_certification_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN security_question_id INTEGER;
ALTER TABLE departments ADD COLUMN building_management_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_sequence_number INTEGER;
ALTER TABLE tasks ADD COLUMN recurring_pattern_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN ip_address_whitelist TEXT;
ALTER TABLE departments ADD COLUMN emergency_contact_number TEXT;
ALTER TABLE projects ADD COLUMN migration_status_code TEXT;
ALTER TABLE tasks ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_link_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN resource_manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN access_token_id TEXT;
ALTER TABLE departments ADD COLUMN building_capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN project_type_classification TEXT;
ALTER TABLE tasks ADD COLUMN dependency_chain_order INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_visibility_scope_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_billable_rate NUMERIC(10, 2);
ALTER TABLE users_profiles ADD COLUMN secondary_phone_number TEXT;
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN total_assets_required INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes_reference TEXT;
ALTER TABLE task_comments ADD COLUMN source_ip_address TEXT;
ALTER TABLE project_assignments ADD COLUMN internal_billable_code TEXT;
ALTER TABLE users_profiles ADD COLUMN account_status_id INTEGER;
ALTER TABLE departments ADD COLUMN accessibility_index_rating NUMERIC(4, 2);
ALTER TABLE projects ADD COLUMN master_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN external_id_reference TEXT;
ALTER TABLE task_comments ADD COLUMN auto_delete_at DATE;
ALTER TABLE project_assignments ADD COLUMN project_role_level_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN login_location_tracking BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN hazardous_waste_limit_id INTEGER;
ALTER TABLE projects ADD COLUMN governance_model_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_visibility_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN personal_web_page_url TEXT;
ALTER TABLE departments ADD COLUMN secondary_budget_code TEXT;
ALTER TABLE projects ADD COLUMN project_outcome_summary TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate_type_id INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent_string TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_start_time TIME;
ALTER TABLE users_profiles ADD COLUMN multi_factor_auth_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_wiki_url TEXT;
ALTER TABLE projects ADD COLUMN vendor_sla_level INTEGER;
ALTER TABLE tasks ADD COLUMN prerequisite_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_checksum_hash TEXT;
ALTER TABLE project_assignments ADD COLUMN team_size_assignment_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN profile_picture_blob_key TEXT;
ALTER TABLE departments ADD COLUMN facility_maintenance_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN impact_assessment_id INTEGER;
ALTER TABLE tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE task_comments ADD COLUMN author_timezone_offset_seconds INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_start_constraint_date DATE;
ALTER TABLE users_profiles ADD COLUMN last_password_change_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN fire_safety_rating_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_code TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_status_type_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_allocation_limit_hours NUMERIC(4, 2);
ALTER TABLE users_profiles ADD COLUMN secondary_security_token TEXT;
ALTER TABLE departments ADD COLUMN waste_reduction_target_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market_segment_id INTEGER;
ALTER TABLE tasks ADD COLUMN work_item_type_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_summary_data TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_priority_score INTEGER;
ALTER TABLE users_profiles ADD COLUMN profile_completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN carbon_footprint_id INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE tasks ADD COLUMN test_case_id_reference INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_protocol_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_patrol_zone_id INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria_reference_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN employee_type_category_id INTEGER;
ALTER TABLE departments ADD COLUMN air_quality_sensor_id INTEGER;
ALTER TABLE projects ADD COLUMN business_priority_id INTEGER;
ALTER TABLE tasks ADD COLUMN definition_of_done_id INTEGER;
ALTER TABLE task_comments ADD COLUMN formatting_style_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_cycle_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_rank_title TEXT;
ALTER TABLE departments ADD COLUMN power_consumption_id INTEGER;
ALTER TABLE projects ADD COLUMN project_owner_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_weighting_factor INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_user_id_array INTEGER[];
ALTER TABLE project_assignments ADD COLUMN project_access_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN local_time_zone_id INTEGER;
ALTER TABLE departments ADD COLUMN building_maintenance_schedule_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN performance_metric_id_ref INTEGER;
ALTER TABLE task_comments ADD COLUMN content_checksum_value TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_period_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN notification_preference_mask INTEGER;
ALTER TABLE departments ADD COLUMN regional_hub_id INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_id INTEGER;
ALTER TABLE tasks ADD COLUMN work_item_tag_ids INTEGER[];
ALTER TABLE task_comments ADD COLUMN attachment_id_list INTEGER[];
ALTER TABLE project_assignments ADD COLUMN assignment_priority_level INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_security_role_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_access_level_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lifecycle_stage_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_completion_condition_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_audit_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN internal_department_code TEXT;
ALTER TABLE departments ADD COLUMN waste_management_category_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_management_id INTEGER;
ALTER TABLE tasks ADD COLUMN work_item_status_type_id INTEGER;
ALTER TABLE task_comments ADD COLUMN response_link_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_floor_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN account_activation_code TEXT;
ALTER TABLE departments ADD COLUMN safety_inspection_report_id INTEGER;
ALTER TABLE projects ADD COLUMN project_governance_framework_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_template_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_tracking_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN emergency_notification_list_ids INTEGER[];
ALTER TABLE departments ADD COLUMN facility_operational_status_id INTEGER;
ALTER TABLE projects ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE tasks ADD COLUMN issue_tracking_id INTEGER;
ALTER TABLE task_comments ADD COLUMN moderation_score_data TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_log_ref_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_experience_score_id INTEGER;
ALTER TABLE departments ADD COLUMN building_climate_control_id INTEGER;
ALTER TABLE projects ADD COLUMN project_impact_score_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_automation_rule_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_metadata_json_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_audit_ref_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN communication_preference_id INTEGER;
ALTER TABLE departments ADD COLUMN emergency_evacuation_route_id INTEGER;
ALTER TABLE projects ADD COLUMN project_documentation_archive_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_validation_logic_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_assignment_type_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN accessibility_feature_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_energy_audit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_risk_management_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_error_handling_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_encryption_key_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_resource_role_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_engagement_metric_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_reporting_zone_id INTEGER;
ALTER TABLE projects ADD COLUMN project_financial_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_execution_sequence_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_formatting_config_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_allocation_period_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_profile_settings_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_utility_management_id INTEGER;
ALTER TABLE projects ADD COLUMN project_data_compliance_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_performance_benchmark_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_moderation_logic_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_work_location_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_authorization_config_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_maintenance_schedule_id INTEGER;
ALTER TABLE projects ADD COLUMN project_delivery_framework_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_dependency_mapping_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_attachment_policy_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_config_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_activity_log_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_safety_certification_id INTEGER;
ALTER TABLE projects ADD COLUMN project_audit_compliance_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_automation_pipeline_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_visibility_logic_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_resource_allocation_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_security_settings_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_utility_consumption_id INTEGER;
ALTER TABLE projects ADD COLUMN project_governance_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_work_item_history_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_encryption_policy_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_type_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_access_policy_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_operational_audit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_data_lifecycle_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_execution_pipeline_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_thread_config_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_logic_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_authentication_policy_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_resource_management_id INTEGER;
ALTER TABLE projects ADD COLUMN project_operational_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_resource_management_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_archival_policy_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_tracking_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_compliance_audit_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_environmental_audit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_risk_mitigation_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_deployment_pipeline_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_privacy_policy_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_audit_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_preference_audit_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_maintenance_history_id INTEGER;
ALTER TABLE projects ADD COLUMN project_security_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_performance_audit_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_encryption_key_rotation_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_validation_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_access_audit_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_compliance_audit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_resource_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_validation_pipeline_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_access_audit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_reporting_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_audit_policy_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_audit_summary_id INTEGER;
ALTER TABLE projects ADD COLUMN project_compliance_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_execution_audit_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_retention_audit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_summary_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_data_audit_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_safety_audit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_documentation_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_dependency_audit_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_moderation_audit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_notification_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_access_policy_audit_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_energy_efficiency_audit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_operational_metrics_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_workflow_audit_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_system_audit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_allocation_audit_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_onboarding_audit_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_infrastructure_audit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lifecycle_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_resource_allocation_audit_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_encryption_audit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_resource_usage_audit_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_notification_audit_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_maintenance_compliance_audit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_stakeholder_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_automation_audit_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_visibility_audit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_access_audit_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_security_config_audit_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_management_audit_id INTEGER;
ALTER TABLE projects ADD COLUMN project_delivery_audit_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_compliance_audit_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_archival_audit_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_resource_optimization_audit_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_preference_audit_log_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_audit_log_id INTEGER;
ALTER TABLE projects ADD COLUMN project_audit_log_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_audit_log_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_audit_log_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_assignment_audit_log_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN user_audit_log_id INTEGER