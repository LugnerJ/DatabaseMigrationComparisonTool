DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_ref INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio_text TEXT,
    date_of_birth DATE,
    profile_picture_url VARCHAR(500)
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_ref INTEGER REFERENCES system_projects(project_id),
    user_ref INTEGER REFERENCES system_users(user_id),
    role_designation VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_ref INTEGER REFERENCES system_projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_title VARCHAR(300) NOT NULL,
    task_priority INTEGER DEFAULT 1,
    estimated_hours NUMERIC(5, 1),
    status_label VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_ref INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    content_body TEXT NOT NULL,
    created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_ref INTEGER REFERENCES project_tasks(task_id),
    user_ref INTEGER REFERENCES system_users(user_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON system_users TO app_admin;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT ON system_users TO app_reporter;
GRANT SELECT ON user_profiles TO app_reporter;
GRANT SELECT ON system_projects TO app_reporter;
GRANT SELECT ON project_members TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
GRANT SELECT ON task_comments TO app_reporter;
GRANT SELECT ON project_assignments TO app_reporter;
INSERT INTO system_users (username, email_address) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO system_projects (project_name, project_code) VALUES ('Alpha Initiative', 'ALPHA-001');
INSERT INTO project_tasks (task_title, project_ref) VALUES ('Initial Setup', 1);
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Started the base infrastructure migration process.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Tables created successfully.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Security roles assigned.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Indexes would follow if required.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Final verification of column types.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Migration script completed.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 10.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 11.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 12.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 13.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 14.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 15.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 16.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 17.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 18.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 19.');
INSERT INTO task_comments (task_ref, author_id, content_body) VALUES (1, 1, 'Placeholder comment line 20.');
ALTER TABLE system_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE system_projects ADD COLUMN region_code VARCHAR(10) DEFAULT 'GLOBAL';
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN urgency_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN modification_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN sync_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_ref INTEGER;
ALTER TABLE project_tasks ADD COLUMN team_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN hours_spent NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN secondary_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_logic_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN owner_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN audit_trail_ref INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN next_run_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN last_run_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN time_zone_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN contact_person_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN backup_source_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN provisioning_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN warning_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN deployment_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN artifact_location VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN regression_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN hardware_resource_req VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN software_dependency_list TEXT;
ALTER TABLE project_tasks ADD COLUMN regulatory_compliance_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN approver_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN cancellation_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN hold_status_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_path_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN subscription_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN portal_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN analytics_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN data_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN storage_bucket_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN access_control_list_ref INTEGER;
ALTER TABLE project_tasks ADD COLUMN encryption_algorithm VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_audit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN data_sensitivity_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN data_retention_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN migration_batch_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_sync_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN debug_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN alert_threshold_value NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN service_level_agreement_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN billing_cycle_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN contract_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN payment_method_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN invoice_template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN exchange_rate_override NUMERIC(10, 6);
ALTER TABLE project_tasks ADD COLUMN tax_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN total_amount_due NUMERIC(15, 2)