DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_read_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    tax_id TEXT UNIQUE NOT NULL,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name TEXT NOT NULL,
    floor_number INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    status TEXT DEFAULT 'pending',
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    avatar_url TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    title TEXT NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_read_user;

INSERT INTO companies (name, tax_id, founded_date) VALUES ('TechCorp', 'TC12345', '2000-01-01');
INSERT INTO companies (name, tax_id, founded_date) VALUES ('DataFlow', 'DF98765', '2010-05-15');
INSERT INTO companies (name, tax_id, founded_date) VALUES ('InnovateX', 'IX44556', '2015-11-20');
INSERT INTO company_departments (company_id, department_name, floor_number) VALUES (1, 'Engineering', 2);
INSERT INTO company_departments (company_id, department_name, floor_number) VALUES (1, 'Marketing', 3);
INSERT INTO application_users (username, email) VALUES ('alice', 'alice@example.com');
INSERT INTO application_users (username, email) VALUES ('bob', 'bob@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Alice', 'Smith');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Bob', 'Jones');
INSERT INTO projects (company_id, title, budget, status) VALUES (1, 'Migration Alpha', 50000.00, 'in-progress');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup DB', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Write SQL', 1);

ALTER TABLE companies ADD COLUMN industry TEXT;
ALTER TABLE companies ADD COLUMN headquarters_city TEXT;
ALTER TABLE application_users ADD COLUMN is_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE company_departments ADD COLUMN manager_name TEXT;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN phone_number TEXT;
ALTER TABLE companies ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE application_users ADD COLUMN preferred_language TEXT;
ALTER TABLE company_departments ADD COLUMN is_open_space BOOLEAN;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact TEXT;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE application_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN external_reference_id TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN budget_allocation NUMERIC(12, 2);
ALTER TABLE user_profiles ADD COLUMN address_line_1 TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE companies ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase TEXT;
ALTER TABLE project_members ADD COLUMN department_reference TEXT;
ALTER TABLE company_departments ADD COLUMN target_capacity INTEGER;
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code TEXT;
ALTER TABLE user_profiles ADD COLUMN last_profile_update_ip TEXT;
ALTER TABLE companies ADD COLUMN certification_level TEXT;
ALTER TABLE application_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level TEXT;
ALTER TABLE company_departments ADD COLUMN office_phone_extension TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_theme TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP;
ALTER TABLE application_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE companies ADD COLUMN contact_email TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_members ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE company_departments ADD COLUMN location_code TEXT;
ALTER TABLE user_profiles ADD COLUMN linkedin_profile TEXT;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE project_tasks ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN terms_accepted BOOLEAN DEFAULT TRUE;
ALTER TABLE companies ADD COLUMN legal_name TEXT;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_members ADD COLUMN engagement_type TEXT;
ALTER TABLE company_departments ADD COLUMN room_count INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN client_representative TEXT;
ALTER TABLE project_tasks ADD COLUMN blocking_issues TEXT;
ALTER TABLE application_users ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN stock_ticker TEXT;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN reminder_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_status TEXT;
ALTER TABLE company_departments ADD COLUMN heating_zone TEXT;
ALTER TABLE user_profiles ADD COLUMN marital_status TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE application_users ADD COLUMN temporary_token TEXT;
ALTER TABLE companies ADD COLUMN branch_count INTEGER;
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_adjustment TEXT;
ALTER TABLE project_members ADD COLUMN payroll_id TEXT;
ALTER TABLE company_departments ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE user_profiles ADD COLUMN nationality TEXT;
ALTER TABLE projects ADD COLUMN contract_type TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE application_users ADD COLUMN last_ip_address TEXT;
ALTER TABLE companies ADD COLUMN primary_currency TEXT;
ALTER TABLE projects ADD COLUMN budget_currency TEXT;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern TEXT;
ALTER TABLE project_members ADD COLUMN start_assignment_date DATE;
ALTER TABLE company_departments ADD COLUMN access_key_card_id TEXT;
ALTER TABLE user_profiles ADD COLUMN identity_card_number TEXT;
ALTER TABLE projects ADD COLUMN kpi_threshold NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN final_approval_by TEXT;
ALTER TABLE application_users ADD COLUMN security_question_hash TEXT;
ALTER TABLE companies ADD COLUMN founding_member_count INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_contact_list TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_members ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE company_departments ADD COLUMN cleaning_schedule_id TEXT;
ALTER TABLE user_profiles ADD COLUMN home_country_code TEXT;
ALTER TABLE projects ADD COLUMN testing_phase_duration INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_close_date TIMESTAMP;
ALTER TABLE application_users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE companies ADD COLUMN rating_score INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE project_tasks ADD COLUMN custom_metadata_json TEXT;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE company_departments ADD COLUMN fire_safety_contact TEXT;
ALTER TABLE user_profiles ADD COLUMN medical_condition_alert BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE application_users ADD COLUMN public_profile_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE companies ADD COLUMN duns_number TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE project_tasks ADD COLUMN task_color_code TEXT;
ALTER TABLE project_members ADD COLUMN promotion_eligibility_date DATE;
ALTER TABLE company_departments ADD COLUMN key_access_restrictions TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE application_users ADD COLUMN account_verified_at TIMESTAMP;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_project_code TEXT;
ALTER TABLE project_tasks ADD COLUMN status_history_log TEXT;
ALTER TABLE project_members ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE company_departments ADD COLUMN server_room_access BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN employment_start_date DATE;
ALTER TABLE projects ADD COLUMN team_capacity_used INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_assign_tag TEXT;
ALTER TABLE application_users ADD COLUMN custom_ui_layout_id INTEGER;
ALTER TABLE companies ADD COLUMN global_reach_status TEXT;
ALTER TABLE projects ADD COLUMN project_color_theme TEXT;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_performance_review DATE;
ALTER TABLE company_departments ADD COLUMN power_consumption_unit TEXT;
ALTER TABLE user_profiles ADD COLUMN office_desk_number TEXT;
ALTER TABLE projects ADD COLUMN client_satisfaction_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE application_users ADD COLUMN theme_preference_id INTEGER;
ALTER TABLE companies ADD COLUMN regulatory_body_code TEXT;
ALTER TABLE projects ADD COLUMN primary_stakeholder_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE user_profiles ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_code TEXT;
ALTER TABLE project_tasks ADD COLUMN time_logged_total INTEGER;
ALTER TABLE application_users ADD COLUMN two_factor_backup_code TEXT;
ALTER TABLE companies ADD COLUMN sustainability_rating TEXT;
ALTER TABLE projects ADD COLUMN migration_status TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_updated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN bonus_tier INTEGER;
ALTER TABLE company_departments ADD COLUMN air_quality_sensor_id TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_font_size INTEGER;
ALTER TABLE projects ADD COLUMN budget_warning_threshold INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_logic_id INTEGER;
ALTER TABLE application_users ADD COLUMN last_sync_date TIMESTAMP;
ALTER TABLE companies ADD COLUMN regional_head_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_compliance_id TEXT;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id TEXT;
ALTER TABLE project_members ADD COLUMN access_logs_id INTEGER;
ALTER TABLE company_departments ADD COLUMN capacity_utilization_percent INTEGER;
ALTER TABLE user_profiles ADD COLUMN signature_url TEXT;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE application_users ADD COLUMN profile_privacy_level INTEGER;
ALTER TABLE companies ADD COLUMN corporate_entity_type TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_members ADD COLUMN sub_team_id INTEGER;
ALTER TABLE company_departments ADD COLUMN exit_emergency_door_id TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_time_format TEXT;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_comment TEXT;
ALTER TABLE application_users ADD COLUMN account_deletion_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN primary_market_region TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard_code TEXT;
ALTER TABLE project_tasks ADD COLUMN linked_document_id TEXT;
ALTER TABLE project_members ADD COLUMN clearance_expiry_date DATE;
ALTER TABLE company_departments ADD COLUMN heating_system_type TEXT;
ALTER TABLE user_profiles ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN total_hours_budgeted INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN language_code_iso TEXT;
ALTER TABLE companies ADD COLUMN entity_legal_status TEXT;
ALTER TABLE projects ADD COLUMN primary_objective TEXT;
ALTER TABLE project_tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_role_id INTEGER;
ALTER TABLE company_departments ADD COLUMN lighting_automation_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN accessibility_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN completion_rate_target INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE application_users ADD COLUMN multi_factor_method_type TEXT;
ALTER TABLE companies ADD COLUMN founding_year INTEGER;
ALTER TABLE projects ADD COLUMN client_id_reference INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN weekly_max_hours INTEGER;
ALTER TABLE company_departments ADD COLUMN visitor_capacity INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_relation TEXT;
ALTER TABLE projects ADD COLUMN impact_analysis_id TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_date TIMESTAMP;
ALTER TABLE application_users ADD COLUMN api_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN market_sector_id INTEGER;
ALTER TABLE projects ADD COLUMN primary_language_code TEXT;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_link TEXT;
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE company_departments ADD COLUMN maintenance_contact_number TEXT;
ALTER TABLE user_profiles ADD COLUMN home_office_setup_status TEXT;
ALTER TABLE projects ADD COLUMN project_manager_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE application_users ADD COLUMN last_password_reset_request TIMESTAMP;
ALTER TABLE companies ADD COLUMN holding_company_name TEXT;
ALTER TABLE projects ADD COLUMN risk_management_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN linked_incident_report_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_review_cycle_id INTEGER;
ALTER TABLE company_departments ADD COLUMN environmental_certified BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN parking_spot_number TEXT;
ALTER TABLE projects ADD COLUMN target_market_segment TEXT;
ALTER TABLE project_tasks ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE application_users ADD COLUMN user_timezone_offset INTEGER;
ALTER TABLE companies ADD COLUMN annual_report_url TEXT;
ALTER TABLE projects ADD COLUMN lifecycle_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_group_id INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE company_departments ADD COLUMN building_code_id TEXT;
ALTER TABLE user_profiles ADD COLUMN personal_webpage_url TEXT;
ALTER TABLE projects ADD COLUMN feasibility_study_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status TEXT;
ALTER TABLE application_users ADD COLUMN login_attempts_count INTEGER DEFAULT 0;
ALTER TABLE companies ADD COLUMN is_subsidiary BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN status_code_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_assessment_id INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE company_departments ADD COLUMN fire_extinguisher_count INTEGER;
ALTER TABLE user_profiles ADD COLUMN biometric_data_ref_id TEXT;
ALTER TABLE projects ADD COLUMN funding_source_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_group_id INTEGER;
ALTER TABLE application_users ADD COLUMN password_history_mask TEXT;
ALTER TABLE companies ADD COLUMN compliance_certification_code TEXT;
ALTER TABLE projects ADD COLUMN budget_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_code_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_membership_expiry DATE;
ALTER TABLE company_departments ADD COLUMN ventilation_system_id TEXT;
ALTER TABLE user_profiles ADD COLUMN social_security_number_mask TEXT;
ALTER TABLE projects ADD COLUMN launch_date_estimate DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed_by_user_id INTEGER;
ALTER TABLE application_users ADD COLUMN session_token_hash TEXT;
ALTER TABLE companies ADD COLUMN core_values_statement TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_management_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_dependency_chain_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_assignment_id INTEGER;
ALTER TABLE company_departments ADD COLUMN noise_cancellation_rating INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_alias_name TEXT;
ALTER TABLE projects ADD COLUMN governance_framework_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_end_date TIMESTAMP;
ALTER TABLE application_users ADD COLUMN last_seen_location_code TEXT;
ALTER TABLE companies ADD COLUMN headquarters_address_id INTEGER;
ALTER TABLE projects ADD COLUMN strategic_importance_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_step_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_level_id INTEGER;
ALTER TABLE company_departments ADD COLUMN security_zone_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_data_id INTEGER;
ALTER TABLE projects ADD COLUMN architectural_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN linked_bug_id INTEGER;
ALTER TABLE application_users ADD COLUMN account_lockout_until TIMESTAMP;
ALTER TABLE companies ADD COLUMN business_registration_date DATE;
ALTER TABLE projects ADD COLUMN development_methodology_code TEXT;
ALTER TABLE project_tasks ADD COLUMN task_priority_code TEXT;
ALTER TABLE project_members ADD COLUMN contract_id INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_accessibility_rating INTEGER;
ALTER TABLE user_profiles ADD COLUMN photo_id_ref_number TEXT;
ALTER TABLE projects ADD COLUMN delivery_status_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_dependency_id INTEGER;
ALTER TABLE application_users ADD COLUMN access_profile_template_id INTEGER;
ALTER TABLE companies ADD COLUMN total_employee_count INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_members ADD COLUMN resource_group_id INTEGER;
ALTER TABLE company_departments ADD COLUMN maintenance_contractor_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN contact_consent_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE application_users ADD COLUMN security_policy_version TEXT;
ALTER TABLE companies ADD COLUMN entity_registration_number TEXT;
ALTER TABLE projects ADD COLUMN scope_creep_risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN linked_meeting_id INTEGER;
ALTER TABLE project_members ADD COLUMN skill_set_id INTEGER;
ALTER TABLE company_departments ADD COLUMN thermal_comfort_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN data_processing_consent BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN approval_workflow_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_reviewer_user_id INTEGER;
ALTER TABLE application_users ADD COLUMN two_factor_phone_number TEXT;
ALTER TABLE companies ADD COLUMN regional_market_presence_code TEXT;
ALTER TABLE projects ADD COLUMN project_charter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_verification_status_code TEXT;
ALTER TABLE project_members ADD COLUMN working_calendar_id INTEGER;
ALTER TABLE company_departments ADD COLUMN building_security_manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_dashboard_layout_id INTEGER;
ALTER TABLE projects ADD COLUMN contingency_fund_amount NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_type_code TEXT;
ALTER TABLE application_users ADD COLUMN oauth_provider_id TEXT;
ALTER TABLE companies ADD COLUMN business_classification_code TEXT;
ALTER TABLE projects ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_notification_id INTEGER;
ALTER TABLE project_members ADD COLUMN payroll_cycle_id INTEGER;
ALTER TABLE company_departments ADD COLUMN signage_code_id TEXT;
ALTER TABLE user_profiles ADD COLUMN document_verification_status TEXT;
ALTER TABLE projects ADD COLUMN primary_kpi_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_priority_level INTEGER;
ALTER TABLE application_users ADD COLUMN last_api_key_refresh TIMESTAMP;
ALTER TABLE companies ADD COLUMN organizational_structure_id INTEGER;
ALTER TABLE projects ADD COLUMN performance_monitoring_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_logic_id INTEGER;
ALTER TABLE project_members ADD COLUMN assignment_status_code TEXT;
ALTER TABLE company_departments ADD COLUMN environmental_sensor_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN profile_completion_percent INTEGER;
ALTER TABLE projects ADD COLUMN exit_strategy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_package_id INTEGER;
ALTER TABLE application_users ADD COLUMN user_status_code TEXT;
ALTER TABLE companies ADD COLUMN operational_status_code TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_communication_plan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_template_version_number TEXT;
ALTER TABLE project_members ADD COLUMN role_description_id INTEGER;
ALTER TABLE company_departments ADD COLUMN lighting_type_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_display_language_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_check_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_status_code TEXT;
ALTER TABLE application_users ADD COLUMN password_strength_score INTEGER;
ALTER TABLE companies ADD COLUMN infrastructure_type_id INTEGER;
ALTER TABLE projects ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN activity_stream_id INTEGER;
ALTER TABLE project_members ADD COLUMN onboarding_status_code TEXT;
ALTER TABLE company_departments ADD COLUMN internal_mail_code TEXT;
ALTER TABLE user_profiles ADD COLUMN notification_preference_id INTEGER;
ALTER TABLE projects ADD COLUMN financial_model_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_metadata_schema_id INTEGER;
ALTER TABLE application_users ADD COLUMN last_terms_agreement_date DATE;
ALTER TABLE companies ADD COLUMN entity_hierarchy_level INTEGER;
ALTER TABLE projects ADD COLUMN scope_management_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_feedback_cycle_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_bonus_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN ventilation_zone_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN bio_verified_status TEXT;
ALTER TABLE projects ADD COLUMN project_value_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN linked_project_id INTEGER;
ALTER TABLE application_users ADD COLUMN two_factor_email_code TEXT;
ALTER TABLE companies ADD COLUMN sector_specific_code TEXT;
ALTER TABLE projects ADD COLUMN operational_risk_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_feedback_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_assignment_type_id INTEGER;
ALTER TABLE company_departments ADD COLUMN workspace_type_code TEXT;
ALTER TABLE user_profiles ADD COLUMN access_request_id INTEGER;
ALTER TABLE projects ADD COLUMN communication_channel_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type_code TEXT;
ALTER TABLE application_users ADD COLUMN user_session_id TEXT;
ALTER TABLE companies ADD COLUMN audit_frequency_days INTEGER;
ALTER TABLE projects ADD COLUMN strategic_alignment_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE project_members ADD COLUMN department_assignment_id INTEGER;
ALTER TABLE company_departments ADD COLUMN furniture_type_code TEXT;
ALTER TABLE user_profiles ADD COLUMN verification_expiry_date DATE;
ALTER TABLE projects ADD COLUMN benefit_realization_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_method_id INTEGER;
ALTER TABLE application_users ADD COLUMN account_tier_id INTEGER;
ALTER TABLE companies ADD COLUMN region_code_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN linked_asset_id INTEGER;
ALTER TABLE project_members ADD COLUMN engagement_category_id INTEGER;
ALTER TABLE company_departments ADD COLUMN occupancy_threshold INTEGER;
ALTER TABLE user_profiles ADD COLUMN profile_color_theme_id INTEGER;
ALTER TABLE projects ADD COLUMN change_request_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_priority_weighting INTEGER;
ALTER TABLE application_users ADD COLUMN user_consent_id INTEGER;
ALTER TABLE companies ADD COLUMN legal_jurisdiction_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_mapping_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_hierarchy_id INTEGER;
ALTER TABLE company_departments ADD COLUMN access_restriction_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN user_security_token TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_estimation_method_id INTEGER;
ALTER TABLE application_users ADD COLUMN account_status_id INTEGER;
ALTER TABLE companies ADD COLUMN annual_audit_date DATE;
ALTER TABLE projects ADD COLUMN delivery_phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_log_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_review_id INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_maintenance_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_info_id INTEGER;
ALTER TABLE projects ADD COLUMN project_status_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_automation_rule_id INTEGER;
ALTER TABLE application_users ADD COLUMN user_identity_provider_id INTEGER;
ALTER TABLE companies ADD COLUMN parent_organization_id INTEGER;
ALTER TABLE projects ADD COLUMN governance_model_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_testing_suite_id INTEGER;
ALTER TABLE project_members ADD COLUMN assignment_priority_id INTEGER;
ALTER TABLE company_departments ADD COLUMN fire_safety_training_date DATE;
ALTER TABLE user_profiles ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_status_id INTEGER;
ALTER TABLE application_users ADD COLUMN session_management_id INTEGER;
ALTER TABLE companies ADD COLUMN global_entity_code TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_documentation_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_structure_id INTEGER;
ALTER TABLE company_departments ADD COLUMN layout_design_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN privacy_settings_id INTEGER;
ALTER TABLE projects ADD COLUMN communication_protocol_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_transition_id INTEGER;
ALTER TABLE application_users ADD COLUMN account_level_id INTEGER;
ALTER TABLE companies ADD COLUMN entity_type_code TEXT;
ALTER TABLE projects ADD COLUMN project_governance_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN linked_resource_id INTEGER;
ALTER TABLE project_members ADD COLUMN membership_type_id INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_safety_protocol_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_access_method_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_compliance_status_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_logic_version INTEGER;
ALTER TABLE application_users ADD COLUMN user_dashboard_config_id INTEGER;
ALTER TABLE companies ADD COLUMN entity_status_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_completion_logic_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_testing_phase_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_assignment_logic_id INTEGER;
ALTER TABLE company_departments ADD COLUMN power_management_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN user_verification_level_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_participation_level_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_management_id INTEGER;
ALTER TABLE application_users ADD COLUMN account_migration_id INTEGER;
ALTER TABLE companies ADD COLUMN region_management_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_management_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_item_category_id INTEGER;
ALTER TABLE project_members ADD COLUMN role_hierarchy_id INTEGER;
ALTER TABLE company_departments ADD COLUMN lighting_management_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN user_profile_management_id INTEGER;
ALTER TABLE projects ADD COLUMN project_template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_automation_id INTEGER;
ALTER TABLE application_users ADD COLUMN session_security_id INTEGER;
ALTER TABLE companies ADD COLUMN parent_entity_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_management_framework_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_workflow_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_membership_level_id INTEGER;
ALTER TABLE company_departments ADD COLUMN safety_management_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN data_security_id INTEGER;
ALTER TABLE projects ADD COLUMN status_management_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_lifecycle_management_id INTEGER;
ALTER TABLE application_users ADD COLUMN user_account_management_id INTEGER;
ALTER TABLE companies ADD COLUMN entity_management_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_management_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_management_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_management_id INTEGER;
ALTER TABLE company_departments ADD COLUMN environment_management_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN profile_management_id INTEGER