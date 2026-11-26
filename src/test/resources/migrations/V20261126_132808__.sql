DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    bio TEXT,
    location VARCHAR(100),
    preferences TEXT,
    theme_preference VARCHAR(20),
    notifications_enabled BOOLEAN DEFAULT TRUE,
    timezone VARCHAR(50),
    language_code VARCHAR(5)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    priority INTEGER,
    owner_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES system_users(user_id),
    progress_percentage INTEGER,
    task_status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    file_path VARCHAR(500),
    file_type VARCHAR(50),
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    uploader_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT ON TABLE projects TO project_viewer;
GRANT SELECT ON TABLE project_tasks TO project_viewer;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN encrypted_data_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_synced_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN remote_sync_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN archiving_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_owner_backup INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_override VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN workflow_template_id INTEGER;
ALTER TABLE projects ADD COLUMN service_level_agreement_days INTEGER;
ALTER TABLE projects ADD COLUMN custom_metadata_blob TEXT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN recovery_point_objective_hours INTEGER;
ALTER TABLE projects ADD COLUMN recovery_time_objective_hours INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN access_control_list_blob TEXT;
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_instance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN hardware_requirements_blob TEXT;
ALTER TABLE projects ADD COLUMN software_dependencies_blob TEXT;
ALTER TABLE projects ADD COLUMN configuration_snapshot_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year_alignment INTEGER;
ALTER TABLE projects ADD COLUMN performance_metric_target VARCHAR(100);
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_body_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE projects ADD COLUMN carbon_footprint_estimate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_website_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN feedback_collection_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN incident_response_plan_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN disaster_recovery_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE projects ADD COLUMN encryption_algorithm VARCHAR(50);
ALTER TABLE projects ADD COLUMN ssl_certificate_expiry_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN compliance_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN primary_stakeholder_id INTEGER;
ALTER TABLE projects ADD COLUMN secondary_stakeholder_id INTEGER;
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN meeting_cadence_weeks INTEGER;
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE projects ADD COLUMN jira_integration_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN ci_cd_pipeline_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN automated_testing_coverage_percent INTEGER;
ALTER TABLE projects ADD COLUMN container_orchestration_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN resource_allocation_buffer_percent INTEGER;
ALTER TABLE projects ADD COLUMN contingency_fund_amount NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN invoicing_schedule_months INTEGER;
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN payment_terms_days INTEGER;
ALTER TABLE projects ADD COLUMN penalty_clause_details TEXT;
ALTER TABLE projects ADD COLUMN warranty_expiry_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN ownership_transfer_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN handover_documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN post_mortem_report_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN user_satisfaction_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_signoff_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_complexity_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN innovation_index_score INTEGER;
ALTER TABLE projects ADD COLUMN market_sector_segment VARCHAR(100);
ALTER TABLE projects ADD COLUMN competitive_analysis_blob TEXT;
ALTER TABLE projects ADD COLUMN SWOT_analysis_blob TEXT;
ALTER TABLE projects ADD COLUMN value_proposition_statement TEXT;
ALTER TABLE projects ADD COLUMN launch_checklist_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN post_launch_monitoring_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN metrics_dashboard_url VARCHAR(500)