DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    role_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    priority INTEGER,
    project_code VARCHAR(20) UNIQUE,
    manager_employee_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    role_in_project VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id),
    difficulty_score INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget, office_location, description) VALUES ('Engineering', 500000.00, 'Building A', 'Software development and R&D');
INSERT INTO departments (name, budget, office_location, description) VALUES ('Marketing', 200000.00, 'Building B', 'Brand awareness and campaigns');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role_title) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 85000, 'Junior Developer');
INSERT INTO projects (title, department_id, status, priority, project_code) VALUES ('Website Redesign', 1, 'In Progress', 1, 'WEB-001');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'Initial wireframes', 3, 'Focus on mobile first');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'API integration', 8, 'Use standard REST protocols');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'Database schema update', 5, 'Requires migration tests');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'User Auth Implementation', 7, 'Use OIDC');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'Unit testing suite', 4, 'Coverage goal 80%');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'Deployment pipeline', 6, 'GitHub Actions');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'Documentation', 2, 'Swagger/OpenAPI');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'Security Audit', 9, 'External review');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'Load testing', 5, 'Scale to 10k users');
INSERT INTO project_tasks (project_id, task_name, difficulty_score, notes) VALUES (1, 'Performance tuning', 7, 'Query analysis');
INSERT INTO project_members (project_id, employee_id, hours_allocated, role_in_project) VALUES (1, 1, 120, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, hours_allocated, role_in_project) VALUES (1, 2, 80, 'Backend Developer');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;
ALTER TABLE projects ADD COLUMN last_reviewed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN devops_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN qa_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN;
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE project_tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_square_footage INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_fully_funded BOOLEAN;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_desk_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN is_open_source BOOLEAN;
ALTER TABLE projects ADD COLUMN license_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN downtime_tolerance_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_case_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN user_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_value_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_external_facing BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN regulatory_compliance_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN cert_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN training_required_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN office_branch_id INTEGER;
ALTER TABLE project_members ADD COLUMN laptop_asset_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level_code INTEGER;
ALTER TABLE project_members ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN keycard_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN retirement_fund_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN reporting_line_lead VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_service_based BOOLEAN;
ALTER TABLE departments ADD COLUMN service_level_agreement_target VARCHAR(50);
ALTER TABLE departments ADD COLUMN disaster_recovery_site VARCHAR(100);
ALTER TABLE projects ADD COLUMN backup_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN archive_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_list_id INTEGER;
ALTER TABLE projects ADD COLUMN marketing_campaign_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN partner_org_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN integration_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_audit_date DATE;
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_approver_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN analytics_event_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN performance_benchmark_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN stakeholder_feedback_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN ticket_system_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dev_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN staging_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN production_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN perf_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN uat_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sandbox_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN demo_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN training_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dr_environment_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN disaster_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN failover_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN load_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN penetration_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN code_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN architecture_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN security_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN legal_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN accessibility_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN internationalization_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN localization_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN branding_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN user_experience_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN design_system_compliance_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN database_schema_change_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN api_contract_change_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN client_side_change_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN third_party_integration_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN external_api_usage_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN internal_dependency_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN shared_service_call_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN cloud_infrastructure_change_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN storage_bucket_access_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN secret_key_management_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN monitoring_alert_configuration_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN logging_configuration_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN backup_policy_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN maintenance_window_requirement_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN release_note_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN user_manual_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN internal_wiki_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN support_kb_article_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sales_training_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN marketing_announcement_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN customer_notification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN executive_briefing_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN post_mortem_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN retrospective_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_recognition_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN career_growth_credit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN mentorship_opportunity_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN remote_pairing_enabled_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN synchronous_comm_only_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN async_comm_preferred_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN pair_programming_required_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN mob_programming_planned_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN screen_sharing_required_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN whiteboarding_session_required_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN architecture_diagram_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN build_script_optimization_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN test_data_generation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dummy_account_setup_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN synthetic_transaction_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN end_to_end_flow_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN stress_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN endurance_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN latency_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN throughput_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reliability_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN availability_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN security_patch_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN regression_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sanity_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN smoke_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN alpha_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN beta_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN user_acceptance_test_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN field_trial_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN pilot_program_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN production_verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN operational_readiness_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN capacity_planning_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN scalability_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN cost_estimation_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN return_on_investment_analysis_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN project_charter_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN steering_committee_presentation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN board_level_reporting_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN compliance_certification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN industry_standard_alignment_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN open_source_contribution_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN community_feedback_loop_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN roadmap_impact_assessment_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN cross_team_dependency_resolved_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN budget_transfer_request_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_adjustment_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN timeline_slippage_mitigation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN risk_register_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_priority_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_velocity_impact_analysis_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN burn_down_chart_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN epic_assignment_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN user_story_mapping_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria_finalized_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN definition_of_done_met_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_goal_alignment_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN backlog_refinement_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN daily_standup_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN demo_preparation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN retrospective_action_item_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN team_velocity_target_reached_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN security_scan_passed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN license_check_passed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN performance_threshold_met_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN coverage_minimum_met_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_completeness_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN release_candidate_approved_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN hotfix_path_available_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN revert_mechanism_tested_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feature_toggle_enabled_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN canary_deployment_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blue_green_deployment_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rolling_update_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN post_deployment_health_check_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN auto_scaling_configured_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN self_healing_enabled_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN circuit_breaker_configured_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rate_limiting_configured_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN observability_enabled_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN distributed_tracing_enabled_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN error_budget_monitored_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN uptime_slo_monitored_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN latency_slo_monitored_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN availability_slo_monitored_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN durability_slo_monitored_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN throughput_slo_monitored_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN error_rate_slo_monitored_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_version_matched_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_version_locked_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN security_vulnerability_cleared_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN technical_debt_reduced_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN architectural_integrity_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN design_principles_adhered_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN coding_standards_applied_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN code_style_linted_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN unit_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN integration_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN smoke_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN regression_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN performance_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN load_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN penetration_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN accessibility_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN usability_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN visual_regression_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN browser_compatibility_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN mobile_responsiveness_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN api_compatibility_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN database_migration_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN infrastructure_as_code_tests_run_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN container_image_scan_passed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN secret_rotation_validated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN log_redaction_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_trail_populated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN pii_encryption_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN data_sovereignty_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN disaster_recovery_tested_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN backup_integrity_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN system_restore_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN high_availability_failover_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN scalability_limit_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_leak_check_passed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN thread_safety_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN memory_safety_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN concurrent_access_safe_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN distributed_lock_tested_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN idempotent_api_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN replay_protection_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rate_limit_enforcement_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN circuit_breaker_trip_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN failover_time_measured_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN recovery_point_objective_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN recovery_time_objective_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_rollback_tested_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feature_toggle_on_tested_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feature_toggle_off_tested_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN kill_switch_tested_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN monitoring_alert_fired_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN log_aggregation_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN metric_export_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN trace_span_exported_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN error_exception_captured_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN profiling_data_collected_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN debugging_symbols_available_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN environment_configuration_locked_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN infrastructure_immutable_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN configuration_as_code_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN artifact_signed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN container_registry_pinned_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_pipeline_parallelized_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN build_cache_enabled_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN build_matrix_expanded_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN unit_test_parallelized_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN integration_test_isolated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN staging_smoke_test_passed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN production_deployment_authorized_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN post_deployment_smoke_test_passed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN incident_response_plan_updated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN service_catalog_updated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN knowledge_base_article_created_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN customer_support_ticket_created_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN release_announcement_sent_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN retrospective_minutes_published_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN action_items_assigned_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN technical_debt_added_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN refactoring_plan_created_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN performance_baseline_updated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN capacity_forecast_updated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN budget_actual_reconciled_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN project_closure_report_created_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN stakeholder_satisfaction_survey_sent_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN lessons_learned_documented_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN final_code_archive_completed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN temporary_access_revoked_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN license_compliance_report_generated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN security_audit_report_archived_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN pii_purge_scheduled_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN cloud_resource_cleanup_scheduled_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN devops_pipeline_archived_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN support_handover_completed_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_final_review_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN release_version_tagged_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN changelog_updated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN manifest_updated_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN checksum_verified_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN final_sign_off_received_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN project_status_closed_flag BOOLEAN