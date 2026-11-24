DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_read;

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES users_app(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    assigned_to INT REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES users_app(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_app(user_id),
    assignment_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users_app (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (name, description, budget) VALUES ('Migration Alpha', 'Initial data migration project', 50000.00);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup Schema', 1, 'in_progress');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_manager;

ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_app ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'open';
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;

COMMENT ON TABLE users_app IS 'Stores information about system users';
COMMENT ON TABLE projects IS 'Stores project metadata';
COMMENT ON TABLE tasks IS 'Stores individual task items';
COMMENT ON TABLE task_comments IS 'Stores comments for tasks';
COMMENT ON TABLE project_assignments IS 'Junction table for users and projects';

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_users_email ON users_app(email);

ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;

INSERT INTO users_app (username, email, role) VALUES ('manager_one', 'm1@corp.com', 'manager');
INSERT INTO users_app (username, email, role) VALUES ('dev_one', 'd1@corp.com', 'dev');

UPDATE users_app SET department = 'IT' WHERE username = 'admin_user';
UPDATE projects SET budget = 55000.00 WHERE name = 'Migration Alpha';

DELETE FROM tasks WHERE status = 'archived';

CREATE VIEW active_projects AS SELECT * FROM projects WHERE status = 'open';

ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;

VACUUM ANALYZE users_app;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;

SELECT count(*) FROM users_app;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial migration setup started');

ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE tasks ADD COLUMN blocker_task_id INT REFERENCES tasks(task_id);

CREATE INDEX idx_tasks_blocker ON tasks(blocker_task_id);

GRANT SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_user_manager;

INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Project Lead');

UPDATE tasks SET status = 'completed' WHERE title = 'Setup Schema';

ALTER TABLE users_app ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);

ALTER TABLE tasks ADD COLUMN category_id INT;

ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE users_app ADD COLUMN password_hash VARCHAR(255);

UPDATE users_app SET password_hash = 'sha256_hash_here';

SELECT * FROM users_app WHERE is_active = TRUE;

ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(10, 2);

ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES users_app(user_id);

CREATE INDEX idx_projects_manager_id ON projects(manager_id);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 3, 'Documentation updated');

ALTER TABLE users_app ADD COLUMN office_location VARCHAR(100);

ALTER TABLE tasks ADD COLUMN complexity_score INT;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);

ALTER TABLE project_assignments ADD COLUMN performance_rating INT;

ALTER TABLE users_app ADD COLUMN date_of_birth DATE;

ALTER TABLE tasks ADD COLUMN tags TEXT;

ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);

ALTER TABLE task_comments ADD COLUMN flagged_status BOOLEAN DEFAULT FALSE;

ALTER TABLE project_assignments ADD COLUMN project_role_description TEXT;

ALTER TABLE users_app ADD COLUMN social_handle VARCHAR(100);

ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;

ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);

ALTER TABLE task_comments ADD COLUMN source_ip VARCHAR(45);

ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;

ALTER TABLE users_app ADD COLUMN bio TEXT;

ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;

ALTER TABLE project_assignments ADD COLUMN work_shift VARCHAR(20);

ALTER TABLE users_app ADD COLUMN emergency_contact VARCHAR(255);

ALTER TABLE tasks ADD COLUMN dependencies TEXT;

ALTER TABLE projects ADD COLUMN milestone_count INT;

ALTER TABLE task_comments ADD COLUMN mentions TEXT;

ALTER TABLE project_assignments ADD COLUMN reports_to INT;

ALTER TABLE users_app ADD COLUMN remote_work_status BOOLEAN;

ALTER TABLE tasks ADD COLUMN quality_score INT;

ALTER TABLE projects ADD COLUMN launch_date DATE;

ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;

ALTER TABLE users_app ADD COLUMN certification_status VARCHAR(50);

ALTER TABLE tasks ADD COLUMN subtasks_json TEXT;

ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN language_code VARCHAR(5);

ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);

ALTER TABLE users_app ADD COLUMN access_level INT;

ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);

ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);

ALTER TABLE task_comments ADD COLUMN platform_type VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(50);

ALTER TABLE users_app ADD COLUMN termination_date DATE;

ALTER TABLE tasks ADD COLUMN custom_fields TEXT;

ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN content_checksum VARCHAR(64);

ALTER TABLE project_assignments ADD COLUMN engagement_type VARCHAR(20);

ALTER TABLE users_app ADD COLUMN training_completed_at TIMESTAMP;

ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;

ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);

ALTER TABLE task_comments ADD COLUMN thread_id INT;

ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);

ALTER TABLE users_app ADD COLUMN profile_picture_path VARCHAR(500);

ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(20);

ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INT;

ALTER TABLE project_assignments ADD COLUMN internal_rate_code VARCHAR(20);

ALTER TABLE users_app ADD COLUMN alias_name VARCHAR(100);

ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN;

ALTER TABLE projects ADD COLUMN stakeholder_contacts TEXT;

ALTER TABLE task_comments ADD COLUMN emoji_code VARCHAR(10);

ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);

ALTER TABLE users_app ADD COLUMN theme_preference VARCHAR(20);

ALTER TABLE tasks ADD COLUMN owner_team_id INT;

ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN;

ALTER TABLE task_comments ADD COLUMN urgency_level INT;

ALTER TABLE project_assignments ADD COLUMN primary_skillset VARCHAR(255);

ALTER TABLE users_app ADD COLUMN language_preference VARCHAR(10);

ALTER TABLE tasks ADD COLUMN time_spent_minutes INT;

ALTER TABLE projects ADD COLUMN data_retention_policy VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN format_type VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN capacity_plan_id VARCHAR(50);

ALTER TABLE users_app ADD COLUMN time_zone VARCHAR(50);

ALTER TABLE tasks ADD COLUMN milestone_id INT;

ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);

ALTER TABLE task_comments ADD COLUMN encryption_level INT;

ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);

ALTER TABLE users_app ADD COLUMN notification_preferences TEXT;

ALTER TABLE tasks ADD COLUMN audit_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN approval_workflow_id VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN user_agent_info VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN manager_approval_status BOOLEAN;

ALTER TABLE users_app ADD COLUMN last_password_change TIMESTAMP;

ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN creation_reason TEXT;

ALTER TABLE task_comments ADD COLUMN deleted_by_user_id INT;

ALTER TABLE project_assignments ADD COLUMN historical_assignment_id VARCHAR(50);

ALTER TABLE users_app ADD COLUMN security_question VARCHAR(255);

ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);

ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN signature_key VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN vacation_overlap_status BOOLEAN;

ALTER TABLE users_app ADD COLUMN multi_factor_enabled BOOLEAN;

ALTER TABLE tasks ADD COLUMN linked_document_url VARCHAR(500);

ALTER TABLE projects ADD COLUMN phase_id INT;

ALTER TABLE task_comments ADD COLUMN attachment_size_bytes INT;

ALTER TABLE project_assignments ADD COLUMN role_start_date DATE;

ALTER TABLE users_app ADD COLUMN mfa_secret_key VARCHAR(100);

ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);

ALTER TABLE projects ADD COLUMN custom_metadata_json TEXT;

ALTER TABLE task_comments ADD COLUMN moderation_flags TEXT;

ALTER TABLE project_assignments ADD COLUMN role_end_date DATE;

ALTER TABLE users_app ADD COLUMN last_ip_address VARCHAR(45);

ALTER TABLE tasks ADD COLUMN sprint_id INT;

ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN visibility_group_id INT;

ALTER TABLE project_assignments ADD COLUMN department_id INT;

ALTER TABLE users_app ADD COLUMN account_locked_at TIMESTAMP;

ALTER TABLE tasks ADD COLUMN parent_task_id INT;

ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN reaction_count INT;

ALTER TABLE project_assignments ADD COLUMN payroll_cycle_id INT;

ALTER TABLE users_app ADD COLUMN user_category_id INT;

ALTER TABLE tasks ADD COLUMN testing_phase VARCHAR(50);

ALTER TABLE projects ADD COLUMN owner_department_id INT;

ALTER TABLE task_comments ADD COLUMN moderation_score NUMERIC(4, 3);

ALTER TABLE project_assignments ADD COLUMN work_location_id INT;

ALTER TABLE users_app ADD COLUMN profile_visibility VARCHAR(20);

ALTER TABLE tasks ADD COLUMN task_template_id INT;

ALTER TABLE projects ADD COLUMN fiscal_year INT;

ALTER TABLE task_comments ADD COLUMN interaction_type VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;

ALTER TABLE users_app ADD COLUMN session_timeout_minutes INT;

ALTER TABLE tasks ADD COLUMN is_recurring BOOLEAN;

ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN linked_message_id VARCHAR(100);

ALTER TABLE project_assignments ADD COLUMN skill_level_rating INT;

ALTER TABLE users_app ADD COLUMN referral_code VARCHAR(50);

ALTER TABLE tasks ADD COLUMN story_points INT;

ALTER TABLE projects ADD COLUMN strategic_importance INT;

ALTER TABLE task_comments ADD COLUMN sentiment_analysis_result VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN;

ALTER TABLE users_app ADD COLUMN account_type VARCHAR(50);

ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;

ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN source_device VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN availability_percentage INT;

ALTER TABLE users_app ADD COLUMN mailing_list_opt_in BOOLEAN;

ALTER TABLE tasks ADD COLUMN estimated_start_date DATE;

ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN review_status VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN training_required_list TEXT;

ALTER TABLE users_app ADD COLUMN badge_count INT;

ALTER TABLE tasks ADD COLUMN closure_date TIMESTAMP;

ALTER TABLE projects ADD COLUMN security_audit_date DATE;

ALTER TABLE task_comments ADD COLUMN edit_history_json TEXT;

ALTER TABLE project_assignments ADD COLUMN project_level_permission VARCHAR(50);

ALTER TABLE users_app ADD COLUMN custom_theme_json TEXT;

ALTER TABLE tasks ADD COLUMN progress_percentage INT;

ALTER TABLE projects ADD COLUMN data_sensitivity_level VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN content_length INT;

ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);

ALTER TABLE users_app ADD COLUMN audit_trail_id VARCHAR(50);

ALTER TABLE tasks ADD COLUMN is_confidential BOOLEAN;

ALTER TABLE projects ADD COLUMN project_leader_id INT;

ALTER TABLE task_comments ADD COLUMN reviewer_id INT;

ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;

ALTER TABLE users_app ADD COLUMN primary_email_verified BOOLEAN;

ALTER TABLE tasks ADD COLUMN dependency_graph_json TEXT;

ALTER TABLE projects ADD COLUMN primary_goal TEXT;

ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN onboarding_status VARCHAR(50);

ALTER TABLE users_app ADD COLUMN license_key VARCHAR(100);

ALTER TABLE tasks ADD COLUMN quality_assurance_id INT;

ALTER TABLE projects ADD COLUMN secondary_goal TEXT;

ALTER TABLE task_comments ADD COLUMN pinned_comment BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN exit_reason TEXT;

ALTER TABLE users_app ADD COLUMN is_deleted BOOLEAN;

ALTER TABLE tasks ADD COLUMN implementation_plan TEXT;

ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(500);

ALTER TABLE task_comments ADD COLUMN original_content TEXT;

ALTER TABLE project_assignments ADD COLUMN rehire_eligibility BOOLEAN;

ALTER TABLE users_app ADD COLUMN preferred_language_code VARCHAR(10);

ALTER TABLE tasks ADD COLUMN technical_debt_note TEXT;

ALTER TABLE projects ADD COLUMN stakeholders_json TEXT;

ALTER TABLE task_comments ADD COLUMN deleted_at TIMESTAMP;

ALTER TABLE project_assignments ADD COLUMN performance_goals_json TEXT;

ALTER TABLE users_app ADD COLUMN account_owner_id INT;

ALTER TABLE tasks ADD COLUMN validation_rules_json TEXT;

ALTER TABLE projects ADD COLUMN stakeholder_count INT;

ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);

ALTER TABLE project_assignments ADD COLUMN legacy_system_id VARCHAR(50);

ALTER TABLE users_app ADD COLUMN profile_completed_percentage INT;

ALTER TABLE tasks ADD COLUMN custom_workflow_state_id INT;

ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN thread_root_id INT;

ALTER TABLE project_assignments ADD COLUMN billing_rate_code VARCHAR(20);

ALTER TABLE users_app ADD COLUMN internal_audit_reference VARCHAR(50);

ALTER TABLE tasks ADD COLUMN task_type_id INT;

ALTER TABLE projects ADD COLUMN status_history_json TEXT;

ALTER TABLE task_comments ADD COLUMN moderation_action VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);

ALTER TABLE users_app ADD COLUMN system_role_id INT;

ALTER TABLE tasks ADD COLUMN sequence_number INT;

ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN comment_category_id INT;

ALTER TABLE project_assignments ADD COLUMN project_assignment_type_id INT;

ALTER TABLE users_app ADD COLUMN user_security_token VARCHAR(255);

ALTER TABLE tasks ADD COLUMN escalation_level INT;

ALTER TABLE projects ADD COLUMN stakeholder_approval_required BOOLEAN;

ALTER TABLE task_comments ADD COLUMN attachment_file_type VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN time_tracking_enabled BOOLEAN;

ALTER TABLE users_app ADD COLUMN registration_source VARCHAR(50);

ALTER TABLE tasks ADD COLUMN risk_score INT;

ALTER TABLE projects ADD COLUMN portfolio_id INT;

ALTER TABLE task_comments ADD COLUMN language_confidence_score NUMERIC(5, 4);

ALTER TABLE project_assignments ADD COLUMN active_assignment_days INT;

ALTER TABLE users_app ADD COLUMN last_login_ip VARCHAR(45);

ALTER TABLE tasks ADD COLUMN parent_project_milestone_id INT;

ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN comment_revision_id INT;

ALTER TABLE project_assignments ADD COLUMN work_hours_allocation_json TEXT;

ALTER TABLE users_app ADD COLUMN notification_endpoint_url VARCHAR(500);

ALTER TABLE tasks ADD COLUMN task_complexity_rating INT;

ALTER TABLE projects ADD COLUMN vendor_id INT;

ALTER TABLE task_comments ADD COLUMN mentioned_user_ids_json TEXT;

ALTER TABLE project_assignments ADD COLUMN performance_review_date DATE;

ALTER TABLE users_app ADD COLUMN global_preferences_json TEXT;

ALTER TABLE tasks ADD COLUMN owner_group_id INT;

ALTER TABLE projects ADD COLUMN archive_reason TEXT;

ALTER TABLE task_comments ADD COLUMN thread_depth_level INT;

ALTER TABLE project_assignments ADD COLUMN vacation_days_allocated INT;

ALTER TABLE users_app ADD COLUMN last_activity_timestamp TIMESTAMP;

ALTER TABLE tasks ADD COLUMN is_test_data BOOLEAN;

ALTER TABLE projects ADD COLUMN priority_score INT;

ALTER TABLE task_comments ADD COLUMN comment_visibility_level INT;

ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;

ALTER TABLE users_app ADD COLUMN user_hierarchy_path VARCHAR(255);

ALTER TABLE tasks ADD COLUMN task_category_name VARCHAR(50);

ALTER TABLE projects ADD COLUMN custom_tags_json TEXT;

ALTER TABLE task_comments ADD COLUMN edit_reason TEXT;

ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;

ALTER TABLE users_app ADD COLUMN account_status VARCHAR(20);

ALTER TABLE tasks ADD COLUMN target_completion_date DATE;

ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);

ALTER TABLE task_comments ADD COLUMN comment_flags_json TEXT;

ALTER TABLE project_assignments ADD COLUMN shift_rotation_id INT;

ALTER TABLE users_app ADD COLUMN mfa_recovery_codes_json TEXT;

ALTER TABLE tasks ADD COLUMN validation_signature VARCHAR(100);

ALTER TABLE projects ADD COLUMN template_id INT;

ALTER TABLE task_comments ADD COLUMN audit_entry_id INT;

ALTER TABLE project_assignments ADD COLUMN resource_allocation_id INT;

ALTER TABLE users_app ADD COLUMN last_synced_at TIMESTAMP;

ALTER TABLE tasks ADD COLUMN work_in_progress_limit INT;

ALTER TABLE projects ADD COLUMN resource_manager_id INT;

ALTER TABLE task_comments ADD COLUMN comment_template_id INT;

ALTER TABLE project_assignments ADD COLUMN skill_proficiency_json TEXT;

ALTER TABLE users_app ADD COLUMN onboarding_completed BOOLEAN;

ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);

ALTER TABLE projects ADD COLUMN business_unit_id INT;

ALTER TABLE task_comments ADD COLUMN attachment_checksum VARCHAR(64);

ALTER TABLE project_assignments ADD COLUMN department_head_id INT;

ALTER TABLE users_app ADD COLUMN emergency_contact_number VARCHAR(20);

ALTER TABLE tasks ADD COLUMN time_estimate_baseline_hours INT;

ALTER TABLE projects ADD COLUMN project_stage_id INT;

ALTER TABLE task_comments ADD COLUMN thread_id_chain VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN is_team_lead BOOLEAN;

ALTER TABLE users_app ADD COLUMN is_suspended BOOLEAN;

ALTER TABLE tasks ADD COLUMN quality_control_flag BOOLEAN;

ALTER TABLE projects ADD COLUMN internal_cost_code VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN metadata_extra_json TEXT;

ALTER TABLE project_assignments ADD COLUMN shift_end_time TIME;

ALTER TABLE users_app ADD COLUMN security_clearance_level INT;

ALTER TABLE tasks ADD COLUMN dependencies_resolved BOOLEAN;

ALTER TABLE projects ADD COLUMN visibility_group_id INT;

ALTER TABLE task_comments ADD COLUMN reply_depth INT;

ALTER TABLE project_assignments ADD COLUMN availability_start_date DATE;

ALTER TABLE users_app ADD COLUMN user_profile_metadata_json TEXT;

ALTER TABLE tasks ADD COLUMN status_change_reason TEXT;

ALTER TABLE projects ADD COLUMN resource_planning_id INT;

ALTER TABLE task_comments ADD COLUMN reaction_summary_json TEXT;

ALTER TABLE project_assignments ADD COLUMN availability_end_date DATE;

ALTER TABLE users_app ADD COLUMN license_type_id INT;

ALTER TABLE tasks ADD COLUMN automation_script_url VARCHAR(500);

ALTER TABLE projects ADD COLUMN creation_metadata_json TEXT;

ALTER TABLE task_comments ADD COLUMN moderation_flag_count INT;

ALTER TABLE project_assignments ADD COLUMN assignment_priority_level INT;

ALTER TABLE users_app ADD COLUMN security_questions_json TEXT;

ALTER TABLE tasks ADD COLUMN last_reviewed_at TIMESTAMP;

ALTER TABLE projects ADD COLUMN project_description_formatted TEXT;

ALTER TABLE task_comments ADD COLUMN comment_interaction_score NUMERIC(4, 2);

ALTER TABLE project_assignments ADD COLUMN team_id INT;

ALTER TABLE users_app ADD COLUMN preferred_currency VARCHAR(5);

ALTER TABLE tasks ADD COLUMN validation_failed_count INT;

ALTER TABLE projects ADD COLUMN audit_compliance_status VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN reply_chain_order_id INT;

ALTER TABLE project_assignments ADD COLUMN employee_id_ref VARCHAR(50);

ALTER TABLE users_app ADD COLUMN notification_preference_level INT;

ALTER TABLE tasks ADD COLUMN is_billable_task BOOLEAN;

ALTER TABLE projects ADD COLUMN reporting_manager_id INT;

ALTER TABLE task_comments ADD COLUMN comment_status VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;

ALTER TABLE users_app ADD COLUMN password_reset_token VARCHAR(255);

ALTER TABLE tasks ADD COLUMN parent_epic_id INT;

ALTER TABLE projects ADD COLUMN objective_description TEXT;

ALTER TABLE task_comments ADD COLUMN attachment_is_public BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN vacation_request_id INT;

ALTER TABLE users_app ADD COLUMN account_manager_id INT;

ALTER TABLE tasks ADD COLUMN original_due_date DATE;

ALTER TABLE projects ADD COLUMN business_objective_json TEXT;

ALTER TABLE task_comments ADD COLUMN cross_reference_ids TEXT;

ALTER TABLE project_assignments ADD COLUMN assignment_status_id INT;

ALTER TABLE users_app ADD COLUMN login_failure_count INT;

ALTER TABLE tasks ADD COLUMN subtask_count INT;

ALTER TABLE projects ADD COLUMN owner_team_id INT;

ALTER TABLE task_comments ADD COLUMN comment_importance_level INT;

ALTER TABLE project_assignments ADD COLUMN historical_assignment_data_json TEXT;

ALTER TABLE users_app ADD COLUMN last_password_reset_at TIMESTAMP;

ALTER TABLE tasks ADD COLUMN is_external_task BOOLEAN;

ALTER TABLE projects ADD COLUMN project_branding_color VARCHAR(10);

ALTER TABLE task_comments ADD COLUMN is_mentions_enabled BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN cost_tracking_id VARCHAR(50);

ALTER TABLE users_app ADD COLUMN access_expiry_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN validation_required_by_user_id INT;

ALTER TABLE projects ADD COLUMN project_template_name VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN comment_text_formatted TEXT;

ALTER TABLE project_assignments ADD COLUMN is_external_consultant BOOLEAN;

ALTER TABLE users_app ADD COLUMN internal_notes_text TEXT;

ALTER TABLE tasks ADD COLUMN effort_variance_percentage NUMERIC(5, 2);

ALTER TABLE projects ADD COLUMN project_closure_metadata_json TEXT;

ALTER TABLE task_comments ADD COLUMN thread_status VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN assignment_source_id INT;

ALTER TABLE users_app ADD COLUMN preferred_ui_language VARCHAR(10);

ALTER TABLE tasks ADD COLUMN linked_requirement_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN comment_moderator_id INT;

ALTER TABLE project_assignments ADD COLUMN skill_validation_status VARCHAR(50);

ALTER TABLE users_app ADD COLUMN secondary_email VARCHAR(255);

ALTER TABLE tasks ADD COLUMN workflow_stage_order INT;

ALTER TABLE projects ADD COLUMN last_update_trigger_id INT;

ALTER TABLE task_comments ADD COLUMN attachment_file_size_mb NUMERIC(10, 2);

ALTER TABLE project_assignments ADD COLUMN allocation_start_time TIMESTAMP;

ALTER TABLE users_app ADD COLUMN is_mfa_setup_complete BOOLEAN;

ALTER TABLE tasks ADD COLUMN risk_mitigation_plan TEXT;

ALTER TABLE projects ADD COLUMN internal_project_category VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN comment_archival_date TIMESTAMP;

ALTER TABLE project_assignments ADD COLUMN allocation_end_time TIMESTAMP;

ALTER TABLE users_app ADD COLUMN user_theme_customization_json TEXT;

ALTER TABLE tasks ADD COLUMN completion_verification_user_id INT;

ALTER TABLE projects ADD COLUMN external_party_contact_json TEXT;

ALTER TABLE task_comments ADD COLUMN comment_sequence_id INT;

ALTER TABLE project_assignments ADD COLUMN work_shift_pattern_id INT;

ALTER TABLE users_app ADD COLUMN preferred_date_format VARCHAR(20);

ALTER TABLE tasks ADD COLUMN blocker_status_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN project_success_metrics_json TEXT;

ALTER TABLE task_comments ADD COLUMN thread_original_post_id INT;

ALTER TABLE project_assignments ADD COLUMN primary_role_id INT;

ALTER TABLE users_app ADD COLUMN is_account_verified BOOLEAN;

ALTER TABLE tasks ADD COLUMN validation_log_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN financial_tracking_enabled BOOLEAN;

ALTER TABLE task_comments ADD COLUMN comment_visibility_group_id INT;

ALTER TABLE project_assignments ADD COLUMN utilization_percentage_target INT;

ALTER TABLE users_app ADD COLUMN emergency_contact_relationship VARCHAR(50);

ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(20);

ALTER TABLE projects ADD COLUMN primary_stakeholder_email VARCHAR(255);

ALTER TABLE task_comments ADD COLUMN cross_thread_reference_id INT;

ALTER TABLE project_assignments ADD COLUMN assignment_notes_text TEXT;

ALTER TABLE users_app ADD COLUMN security_policy_acceptance_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN automated_testing_results_json TEXT;

ALTER TABLE projects ADD COLUMN strategic_alignment_score INT;

ALTER TABLE task_comments ADD COLUMN comment_content_hash VARCHAR(64);

ALTER TABLE project_assignments ADD COLUMN resource_status_code VARCHAR(20);

ALTER TABLE users_app ADD COLUMN is_api_access_enabled BOOLEAN;

ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN;

ALTER TABLE projects ADD COLUMN resource_allocation_methodology VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN reply_count_int INT;

ALTER TABLE project_assignments ADD COLUMN skill_rating_verified_by_id INT;

ALTER TABLE users_app ADD COLUMN account_verification_token VARCHAR(255);

ALTER TABLE tasks ADD COLUMN milestone_progress_percentage INT;

ALTER TABLE projects ADD COLUMN regulatory_filing_status VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN attachment_thumbnail_url VARCHAR(500);

ALTER TABLE project_assignments ADD COLUMN active_role_id INT;

ALTER TABLE users_app ADD COLUMN last_security_audit_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN validation_error_log_json TEXT;

ALTER TABLE projects ADD COLUMN business_case_description TEXT;

ALTER TABLE task_comments ADD COLUMN mention_count_int INT;

ALTER TABLE project_assignments ADD COLUMN work_hours_per_week INT;

ALTER TABLE users_app ADD COLUMN profile_privacy_level VARCHAR(20);

ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);

ALTER TABLE projects ADD COLUMN environment_configuration_json TEXT;

ALTER TABLE task_comments ADD COLUMN is_pinned_comment BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN project_team_id INT;

ALTER TABLE users_app ADD COLUMN login_attempt_timestamp TIMESTAMP;

ALTER TABLE tasks ADD COLUMN subtask_order_list_json TEXT;

ALTER TABLE projects ADD COLUMN external_reference_number VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN moderation_log_id INT;

ALTER TABLE project_assignments ADD COLUMN assignment_level_code VARCHAR(20);

ALTER TABLE users_app ADD COLUMN primary_notification_method VARCHAR(20);

ALTER TABLE tasks ADD COLUMN is_confidential_task BOOLEAN;

ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN comment_thread_sequence_id INT;

ALTER TABLE project_assignments ADD COLUMN project_participation_type_id INT;

ALTER TABLE users_app ADD COLUMN mfa_phone_number VARCHAR(20);

ALTER TABLE tasks ADD COLUMN estimated_total_cost NUMERIC(15, 2);

ALTER TABLE projects ADD COLUMN business_priority_id INT;

ALTER TABLE task_comments ADD COLUMN flagged_by_user_id INT;

ALTER TABLE project_assignments ADD COLUMN historical_assignment_start_date DATE;

ALTER TABLE users_app ADD COLUMN time_format_preference VARCHAR(10);

ALTER TABLE tasks ADD COLUMN task_progress_summary TEXT;

ALTER TABLE projects ADD COLUMN project_governance_model VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN mention_notifications_sent BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN role_assignment_date TIMESTAMP;

ALTER TABLE users_app ADD COLUMN mfa_email_address VARCHAR(255);

ALTER TABLE tasks ADD COLUMN verification_summary_text TEXT;

ALTER TABLE projects ADD COLUMN owner_contact_json TEXT;

ALTER TABLE task_comments ADD COLUMN comment_deletion_reason TEXT;

ALTER TABLE project_assignments ADD COLUMN active_project_assignment_boolean BOOLEAN;

ALTER TABLE users_app ADD COLUMN account_deletion_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN technical_debt_points INT;

ALTER TABLE projects ADD COLUMN status_update_frequency_days INT;

ALTER TABLE task_comments ADD COLUMN is_reply_thread_enabled BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN is_manager_role BOOLEAN;

ALTER TABLE users_app ADD COLUMN last_account_update_at TIMESTAMP;

ALTER TABLE tasks ADD COLUMN automated_process_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN project_dependency_list_json TEXT;

ALTER TABLE task_comments ADD COLUMN comment_content_preview TEXT;

ALTER TABLE project_assignments ADD COLUMN legacy_assignment_mapping_json TEXT;

ALTER TABLE users_app ADD COLUMN default_view_preference VARCHAR(50);

ALTER TABLE tasks ADD COLUMN is_high_priority_task BOOLEAN;

ALTER TABLE projects ADD COLUMN fiscal_quarter INT;

ALTER TABLE task_comments ADD COLUMN moderation_comment_text TEXT;

ALTER TABLE project_assignments ADD COLUMN assignment_status_history_json TEXT;

ALTER TABLE users_app ADD COLUMN user_bio_content_text TEXT;

ALTER TABLE tasks ADD COLUMN workflow_step_id INT;

ALTER TABLE projects ADD COLUMN integration_points_json TEXT;

ALTER TABLE task_comments ADD COLUMN author_user_profile_json TEXT;

ALTER TABLE project_assignments ADD COLUMN utilization_report_id INT;

ALTER TABLE users_app ADD COLUMN mfa_backup_phone VARCHAR(20);

ALTER TABLE tasks ADD COLUMN effort_unit_type VARCHAR(20);

ALTER TABLE projects ADD COLUMN project_success_criteria_text TEXT;

ALTER TABLE task_comments ADD COLUMN linked_attachment_id INT;

ALTER TABLE project_assignments ADD COLUMN assignment_cost_center_id INT;

ALTER TABLE users_app ADD COLUMN audit_logs_enabled BOOLEAN;

ALTER TABLE tasks ADD COLUMN last_modified_by_user_id INT;

ALTER TABLE projects ADD COLUMN business_unit_name VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN comment_language_code VARCHAR(5);

ALTER TABLE project_assignments ADD COLUMN staffing_record_id VARCHAR(50);

ALTER TABLE users_app ADD COLUMN custom_sidebar_layout_json TEXT;

ALTER TABLE tasks ADD COLUMN is_draft_task BOOLEAN;

ALTER TABLE projects ADD COLUMN project_owner_full_name VARCHAR(255);

ALTER TABLE task_comments ADD COLUMN reaction_details_json TEXT;

ALTER TABLE project_assignments ADD COLUMN is_virtual_assignment BOOLEAN;

ALTER TABLE users_app ADD COLUMN user_timezone_offset_minutes INT;

ALTER TABLE tasks ADD COLUMN technical_specification_url VARCHAR(500);

ALTER TABLE projects ADD COLUMN target_audience_json TEXT;

ALTER TABLE task_comments ADD COLUMN mention_details_json TEXT;

ALTER TABLE project_assignments ADD COLUMN work_shift_assignment_id INT;

ALTER TABLE users_app ADD COLUMN security_code_expiry_timestamp TIMESTAMP;

ALTER TABLE tasks ADD COLUMN validation_comment_text TEXT;

ALTER TABLE projects ADD COLUMN risk_management_strategy_text TEXT;

ALTER TABLE task_comments ADD COLUMN comment_revision_number INT;

ALTER TABLE project_assignments ADD COLUMN project_membership_role_id INT;

ALTER TABLE users_app ADD COLUMN default_app_skin_name VARCHAR(50);

ALTER TABLE tasks ADD COLUMN task_link_list_json TEXT;

ALTER TABLE projects ADD COLUMN reporting_period_start_date DATE;

ALTER TABLE task_comments ADD COLUMN author_account_type VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN assignment_allocation_percentage NUMERIC(5, 2);

ALTER TABLE users_app ADD COLUMN is_data_sharing_enabled BOOLEAN;

ALTER TABLE tasks ADD COLUMN is_template_based_task BOOLEAN;

ALTER TABLE projects ADD COLUMN reporting_period_end_date DATE;

ALTER TABLE task_comments ADD COLUMN comment_status_code VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN resource_group_id INT;

ALTER TABLE users_app ADD COLUMN profile_summary_text TEXT;

ALTER TABLE tasks ADD COLUMN automated_validation_run_count INT;

ALTER TABLE projects ADD COLUMN project_vision_statement_text TEXT;

ALTER TABLE task_comments ADD COLUMN comment_interaction_metadata_json TEXT;

ALTER TABLE project_assignments ADD COLUMN project_role_assignment_metadata_json TEXT;

ALTER TABLE users_app ADD COLUMN account_last_password_update TIMESTAMP;

ALTER TABLE tasks ADD COLUMN task_completion_condition_text TEXT;

ALTER TABLE projects ADD COLUMN governance_compliance_details_json TEXT;

ALTER TABLE task_comments ADD COLUMN user_mention_count INT;

ALTER TABLE project_assignments ADD COLUMN project_assignment_end_date_time TIMESTAMP;

ALTER TABLE users_app ADD COLUMN preferred_ui_density_level VARCHAR(20);

ALTER TABLE tasks ADD COLUMN complexity_points_rating INT;

ALTER TABLE projects ADD COLUMN deployment_environment_id INT;

ALTER TABLE task_comments ADD COLUMN comment_formatting_json TEXT;

ALTER TABLE project_assignments ADD COLUMN project_assignment_start_date_time TIMESTAMP;

ALTER TABLE users_app ADD COLUMN mfa_authentication_method_type VARCHAR(50);

ALTER TABLE tasks ADD COLUMN task_parent_id INT;

ALTER TABLE projects ADD COLUMN fiscal_year_budget_id INT;

ALTER TABLE task_comments ADD COLUMN is_comment_flagged BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN project_resource_manager_id INT;

ALTER TABLE users_app ADD COLUMN user_registration_ip_address VARCHAR(45);

ALTER TABLE tasks ADD COLUMN linked_document_metadata_json TEXT;

ALTER TABLE projects ADD COLUMN strategic_goal_alignment_percentage INT;

ALTER TABLE task_comments ADD COLUMN author_internal_id VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN assignment_billing_type_code VARCHAR(20);

ALTER TABLE users_app ADD COLUMN last_mfa_update_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN task_priority_score_value INT;

ALTER TABLE projects ADD COLUMN project_execution_status_code VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN comment_is_hidden_boolean BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN project_work_category_id INT;

ALTER TABLE users_app ADD COLUMN user_session_token_id VARCHAR(255);

ALTER TABLE tasks ADD COLUMN workflow_automation_id INT;

ALTER TABLE projects ADD COLUMN stakeholder_access_level_code VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN comment_relevance_score NUMERIC(4, 2);

ALTER TABLE project_assignments ADD COLUMN project_participation_status_id INT;

ALTER TABLE users_app ADD COLUMN is_system_account BOOLEAN;

ALTER TABLE tasks ADD COLUMN task_group_id INT;

ALTER TABLE projects ADD COLUMN project_branding_theme_id INT;

ALTER TABLE task_comments ADD COLUMN user_reaction_count_int INT;

ALTER TABLE project_assignments ADD COLUMN project_role_assignment_date_time TIMESTAMP;

ALTER TABLE users_app ADD COLUMN registration_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN is_critical_path_task BOOLEAN;

ALTER TABLE projects ADD COLUMN client_account_id INT;

ALTER TABLE task_comments ADD COLUMN comment_thread_id INT;

ALTER TABLE project_assignments ADD COLUMN project_assignment_id_ref VARCHAR(50);

ALTER TABLE users_app ADD COLUMN last_security_policy_agreement TIMESTAMP;

ALTER TABLE tasks ADD COLUMN task_summary_text TEXT;

ALTER TABLE projects ADD COLUMN project_closure_date_time TIMESTAMP;

ALTER TABLE task_comments ADD COLUMN comment_content_type_code VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN project_role_id INT;

ALTER TABLE users_app ADD COLUMN account_verification_status VARCHAR(20);

ALTER TABLE tasks ADD COLUMN validation_result_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN portfolio_manager_id INT;

ALTER TABLE task_comments ADD COLUMN author_display_name VARCHAR(255);

ALTER TABLE project_assignments ADD COLUMN project_assignment_metadata_json TEXT;

ALTER TABLE users_app ADD COLUMN user_last_activity_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN task_estimated_effort_hours_numeric NUMERIC(10, 2);

ALTER TABLE projects ADD COLUMN project_visibility_settings_json TEXT;

ALTER TABLE task_comments ADD COLUMN comment_thread_order_id INT;

ALTER TABLE project_assignments ADD COLUMN project_staffing_role_id INT;

ALTER TABLE users_app ADD COLUMN profile_picture_upload_date TIMESTAMP;

ALTER TABLE tasks ADD COLUMN task_workflow_status_id INT;

ALTER TABLE projects ADD COLUMN target_launch_date_time TIMESTAMP;

ALTER TABLE task_comments ADD COLUMN comment_moderation_metadata_json TEXT;

ALTER TABLE project_assignments ADD COLUMN project_assignment_creation_date_time TIMESTAMP;

ALTER TABLE users_app ADD COLUMN user_preferences_theme_name VARCHAR(50);

ALTER TABLE tasks ADD COLUMN task_category_id INT;

ALTER TABLE projects ADD COLUMN project_type_classification_id INT;

ALTER TABLE task_comments ADD COLUMN author_department_id INT;

ALTER TABLE project_assignments ADD COLUMN project_member_status_id INT;

ALTER TABLE users_app ADD COLUMN user_status_code VARCHAR(20);

ALTER TABLE tasks ADD COLUMN task_dependency_list_json TEXT;

ALTER TABLE projects ADD COLUMN governance_review_date_time TIMESTAMP;

ALTER TABLE task_comments ADD COLUMN comment_reply_thread_id INT;

ALTER TABLE project_assignments ADD COLUMN project_assignment_source_type_id INT;

ALTER TABLE users_app ADD COLUMN password_change_history_json TEXT;

ALTER TABLE tasks ADD COLUMN task_completion_date_time TIMESTAMP;

ALTER TABLE projects ADD COLUMN financial_audit_date_time TIMESTAMP;

ALTER TABLE task_comments ADD COLUMN author_role_id INT;

ALTER TABLE project_assignments ADD COLUMN assignment_allocation_end_date DATE;

ALTER TABLE users_app ADD COLUMN mfa_enabled_status_boolean BOOLEAN;

ALTER TABLE tasks ADD COLUMN task_complexity_id INT;

ALTER TABLE projects ADD COLUMN project_milestone_list_json TEXT;

ALTER TABLE task_comments ADD COLUMN comment_visibility_status_id INT;

ALTER TABLE project_assignments ADD COLUMN assignment_allocation_start_date DATE;

ALTER TABLE users_app ADD COLUMN security_question_id INT;

ALTER TABLE tasks ADD COLUMN task_creation_date_time TIMESTAMP;

ALTER TABLE projects ADD COLUMN project_business_owner_id INT;

ALTER TABLE task_comments ADD COLUMN comment_interaction_type_id INT;

ALTER TABLE project_assignments ADD COLUMN project_member_role_id INT;

ALTER TABLE users_app ADD COLUMN last_login_date_time TIMESTAMP;

ALTER TABLE tasks ADD COLUMN task_owner_user_id INT;

ALTER TABLE projects ADD COLUMN project_documentation_url_link VARCHAR(500);

ALTER TABLE task_comments ADD COLUMN comment_thread_depth INT;

ALTER TABLE project_assignments ADD COLUMN project_participation_start_date_time TIMESTAMP;

ALTER TABLE users_app ADD COLUMN account_creation_date_time TIMESTAMP;

ALTER TABLE tasks ADD COLUMN task_risk_level_id INT;

ALTER TABLE projects ADD COLUMN project_status_code VARCHAR(20);

ALTER TABLE task_comments ADD COLUMN author_user_id INT;

ALTER TABLE project_assignments ADD COLUMN project_participation_end_date_time TIMESTAMP;

ALTER TABLE users_app ADD COLUMN user_profile_metadata_updated_at TIMESTAMP;

ALTER TABLE tasks ADD COLUMN task_priority_level_id INT;

ALTER TABLE projects ADD COLUMN project_name_label_text TEXT;

ALTER TABLE task_comments ADD COLUMN comment_text_content_data TEXT;

ALTER TABLE project_assignments ADD COLUMN project_assignment_type_code VARCHAR(20);

ALTER TABLE users_app ADD COLUMN user_id_primary_key_id SERIAL;

ALTER TABLE tasks ADD COLUMN task_primary_key_id SERIAL;

ALTER TABLE projects ADD COLUMN project_id_primary_key_id SERIAL;

ALTER TABLE task_comments ADD COLUMN comment_id_primary_key_id SERIAL;

ALTER TABLE project_assignments ADD COLUMN assignment_id_primary_key_id SERIAL;

ALTER TABLE users_app ALTER COLUMN user_id SET DEFAULT nextval('users_app_user_id_seq');

ALTER TABLE projects ALTER COLUMN project_id SET DEFAULT nextval('projects_project_id_seq');

ALTER TABLE tasks ALTER COLUMN task_id SET DEFAULT nextval('tasks_task_id_seq');

ALTER TABLE task_comments ALTER COLUMN comment_id SET DEFAULT nextval('task_comments_comment_id_seq');

ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');