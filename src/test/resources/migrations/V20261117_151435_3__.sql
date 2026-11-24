DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_worker;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    status TEXT DEFAULT 'pending',
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON projects TO task_worker;
GRANT SELECT, UPDATE(status) ON tasks TO task_worker;
GRANT SELECT ON users TO task_worker;
GRANT SELECT, INSERT ON task_comments TO task_worker;

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;

INSERT INTO users (username, email, full_name, phone_number) VALUES ('admin_user', 'admin@example.com', 'Admin System', '1234567890');
INSERT INTO projects (project_name, description, budget, owner_id) VALUES ('Alpha Project', 'Initial architecture development', 50000.00, 1);
INSERT INTO tasks (project_id, title, details, priority) VALUES (1, 'Database Schema Design', 'Define table structures and relations', 10);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started the design process');

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN office_code TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN reported_by INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN iso_region TEXT;
ALTER TABLE users ADD COLUMN language_pref TEXT;
ALTER TABLE tasks ADD COLUMN reference_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE task_comments ADD COLUMN flagged_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE tasks ADD COLUMN resolution_code TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_line INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_day INTEGER;
ALTER TABLE users ADD COLUMN birthday DATE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_code TEXT;
ALTER TABLE projects ADD COLUMN color_hex TEXT;
ALTER TABLE users ADD COLUMN security_clearance TEXT;
ALTER TABLE tasks ADD COLUMN complexity_factor REAL;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN internal_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN likes INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN engagement_type TEXT;
ALTER TABLE projects ADD COLUMN data_classification TEXT;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE tasks ADD COLUMN bug_id TEXT;
ALTER TABLE task_comments ADD COLUMN sensitivity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE users ADD COLUMN team_id INTEGER;
ALTER TABLE tasks ADD COLUMN original_estimate INTERVAL;
ALTER TABLE task_comments ADD COLUMN signature_hash TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN location_id INTEGER;
ALTER TABLE projects ADD COLUMN access_group_id INTEGER;
ALTER TABLE users ADD COLUMN account_status TEXT;
ALTER TABLE tasks ADD COLUMN work_type_id INTEGER;
ALTER TABLE task_comments ADD COLUMN source_application TEXT;
ALTER TABLE project_assignments ADD COLUMN work_percentage INTEGER;
ALTER TABLE projects ADD COLUMN objective_key TEXT;
ALTER TABLE users ADD COLUMN slack_handle TEXT;
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity_hours REAL;
ALTER TABLE projects ADD COLUMN lifecycle_stage TEXT;
ALTER TABLE users ADD COLUMN github_handle TEXT;
ALTER TABLE tasks ADD COLUMN target_release_version TEXT;
ALTER TABLE task_comments ADD COLUMN markdown_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN impact_score INTEGER;
ALTER TABLE users ADD COLUMN linkedin_url TEXT;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_comments ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN security_zone TEXT;
ALTER TABLE projects ADD COLUMN storage_location_path TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE tasks ADD COLUMN testing_notes TEXT;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT[];
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE task_comments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN certification_list TEXT;
ALTER TABLE tasks ADD COLUMN retest_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE users ADD COLUMN training_status TEXT;
ALTER TABLE tasks ADD COLUMN environment_scope TEXT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN currency_code TEXT;
ALTER TABLE users ADD COLUMN payroll_id INTEGER;
ALTER TABLE tasks ADD COLUMN risk_assessment_level TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_emojis TEXT[];
ALTER TABLE project_assignments ADD COLUMN availability_calendar_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE users ADD COLUMN middle_name TEXT;
ALTER TABLE tasks ADD COLUMN completion_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN content_checksum TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern_id INTEGER;
ALTER TABLE projects ADD COLUMN portal_url TEXT;
ALTER TABLE users ADD COLUMN home_phone TEXT;
ALTER TABLE tasks ADD COLUMN quality_gate_status TEXT;
ALTER TABLE task_comments ADD COLUMN is_draft BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN primary_skill_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE users ADD COLUMN active_project_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_category TEXT;
ALTER TABLE project_assignments ADD COLUMN active_contract_status TEXT;
ALTER TABLE projects ADD COLUMN privacy_level_id INTEGER;
ALTER TABLE users ADD COLUMN supervisor_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_week INTEGER;
ALTER TABLE task_comments ADD COLUMN platform_source TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE projects ADD COLUMN governance_rating INTEGER;
ALTER TABLE users ADD COLUMN social_security_fragment TEXT;
ALTER TABLE tasks ADD COLUMN feature_flag_id TEXT;
ALTER TABLE task_comments ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN vendor_id INTEGER;
ALTER TABLE projects ADD COLUMN reporting_period_id INTEGER;
ALTER TABLE users ADD COLUMN tax_residency_country TEXT;
ALTER TABLE tasks ADD COLUMN ticket_category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN sub_contractor_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_date DATE;
ALTER TABLE users ADD COLUMN office_floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN parent_thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_pool_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_management_owner_id INTEGER;
ALTER TABLE users ADD COLUMN clearance_expiry_date DATE;
ALTER TABLE tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN assignment_priority INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_update_frequency_days INTEGER;
ALTER TABLE users ADD COLUMN fleet_access_code TEXT;
ALTER TABLE tasks ADD COLUMN deployment_env_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_version INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN infrastructure_managed_id INTEGER;
ALTER TABLE users ADD COLUMN internal_directory_id INTEGER;
ALTER TABLE tasks ADD COLUMN design_file_reference TEXT;
ALTER TABLE task_comments ADD COLUMN system_message BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN location_region_id INTEGER;
ALTER TABLE projects ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE users ADD COLUMN desk_assignment_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_evidence_id INTEGER;
ALTER TABLE task_comments ADD COLUMN media_type TEXT;
ALTER TABLE project_assignments ADD COLUMN time_off_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
ALTER TABLE users ADD COLUMN proxy_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN root_cause_category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_score REAL;
ALTER TABLE project_assignments ADD COLUMN certification_id INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE users ADD COLUMN badge_number TEXT;
ALTER TABLE tasks ADD COLUMN incident_report_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_location_type_id INTEGER;
ALTER TABLE projects ADD COLUMN legacy_project_id TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_email TEXT;
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN user_consent_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE users ADD COLUMN employee_type_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_variance_percentage REAL;
ALTER TABLE task_comments ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN authorization_code TEXT;
ALTER TABLE projects ADD COLUMN portfolio_id INTEGER;
ALTER TABLE users ADD COLUMN home_office_location_id INTEGER;
ALTER TABLE tasks ADD COLUMN business_value_score INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status_code TEXT;
ALTER TABLE projects ADD COLUMN security_classification_level TEXT;
ALTER TABLE users ADD COLUMN passport_number_fragment TEXT;
ALTER TABLE tasks ADD COLUMN blocker_type_id INTEGER;
ALTER TABLE task_comments ADD COLUMN hidden_by_moderator BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_cycle_id INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE users ADD COLUMN access_card_id TEXT;
ALTER TABLE tasks ADD COLUMN workflow_state_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_summary_data TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_rate_id INTEGER;
ALTER TABLE projects ADD COLUMN archival_policy_id INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN testing_coverage_percentage REAL;
ALTER TABLE task_comments ADD COLUMN metadata_blob TEXT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_required_level TEXT;
ALTER TABLE projects ADD COLUMN client_representative_id INTEGER;
ALTER TABLE users ADD COLUMN office_access_zone_id INTEGER;
ALTER TABLE tasks ADD COLUMN issue_tracking_reference_id TEXT;
ALTER TABLE task_comments ADD COLUMN original_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN engagement_model_id INTEGER;
ALTER TABLE projects ADD COLUMN external_facing_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN training_completion_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_priority_level TEXT;
ALTER TABLE task_comments ADD COLUMN notification_sent_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN financial_approver_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE users ADD COLUMN primary_language_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimation_method_id INTEGER;
ALTER TABLE task_comments ADD COLUMN translation_language_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN department_routing_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency_code TEXT;
ALTER TABLE users ADD COLUMN employee_status_code TEXT;
ALTER TABLE tasks ADD COLUMN quality_control_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN audit_log_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_management_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contract_id INTEGER;
ALTER TABLE users ADD COLUMN user_security_token TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN location_code_id INTEGER;
ALTER TABLE projects ADD COLUMN data_handling_instruction_id INTEGER;
ALTER TABLE users ADD COLUMN system_access_role_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_group_id INTEGER;
ALTER TABLE task_comments ADD COLUMN author_signature TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_optimization_id INTEGER;
ALTER TABLE projects ADD COLUMN review_board_id INTEGER;
ALTER TABLE users ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN requirement_reference_id TEXT;
ALTER TABLE task_comments ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN personnel_file_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_compliance_id INTEGER;
ALTER TABLE users ADD COLUMN notification_preference_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_origin_id INTEGER;
ALTER TABLE task_comments ADD COLUMN session_id TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_status_id INTEGER;
ALTER TABLE projects ADD COLUMN master_project_id INTEGER;
ALTER TABLE users ADD COLUMN active_session_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN time_spent_total INTERVAL;
ALTER TABLE task_comments ADD COLUMN mention_user_ids INTEGER[];
ALTER TABLE project_assignments ADD COLUMN project_capacity_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE users ADD COLUMN biometric_id_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_review_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN comment_thread_depth INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN skill_proficiency_level INTEGER;
ALTER TABLE projects ADD COLUMN business_objective_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact_relation TEXT;
ALTER TABLE tasks ADD COLUMN task_impact_type_id INTEGER;
ALTER TABLE task_comments ADD COLUMN cross_reference_ids INTEGER[]