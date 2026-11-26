DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    project_name VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(20, 2),
    priority_level INT DEFAULT 1,
    status_code VARCHAR(50) DEFAULT 'INITIALIZED'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_description TEXT,
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES users(user_id),
    task_title VARCHAR(1000) NOT NULL,
    task_description TEXT,
    estimated_hours INT,
    completed_percentage INT DEFAULT 0,
    due_date TIMESTAMP
);
INSERT INTO users (username, email) VALUES ('admin_sys', 'admin@internal.corp');
INSERT INTO projects (owner_id, project_name, start_date, budget) VALUES (1, 'Alpha Migration', CURRENT_DATE, 50000.00);
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Database Schema Setup');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Role Definition');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Index Optimization');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Performance Tuning');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Security Review');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Audit Log Implementation');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Backup Strategy');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Disaster Recovery Plan');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'CI/CD Pipeline Setup');
INSERT INTO project_tasks (project_id, assigned_user_id, task_title) VALUES (1, 1, 'Monitoring Configuration');
GRANT SELECT, INSERT, UPDATE ON users TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_app;
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN profile_bio TEXT;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE projects ADD COLUMN configuration_blob TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN classification_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN cost_actual NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN tags_array TEXT;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN severity_score INT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INT;
ALTER TABLE project_tasks ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN internal_memo TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id INT;
ALTER TABLE project_tasks ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN communication_channel VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN visibility_level INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN data_integrity_hash TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_results TEXT;
ALTER TABLE project_tasks ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN kanban_column VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN billing_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN client_notification_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN partner_contact_id INT;
ALTER TABLE project_tasks ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN secondary_technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deploy_auto_trigger BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN validation_logic_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN business_owner_id INT;
ALTER TABLE project_tasks ADD COLUMN technical_debt_note TEXT;
ALTER TABLE project_tasks ADD COLUMN incident_report_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN cache_control_policy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN debug_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feature_flag_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN storage_bucket_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN encryption_level INT;
ALTER TABLE project_tasks ADD COLUMN user_access_level INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN session_id_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN error_threshold INT;
ALTER TABLE project_tasks ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN webhook_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN encryption_key_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN access_scope VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN data_sensitivity_level INT;
ALTER TABLE project_tasks ADD COLUMN retention_policy_id INT;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_sync_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN quarantine_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN migration_batch_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_data TEXT;
ALTER TABLE project_tasks ADD COLUMN ui_layout_configuration TEXT;
ALTER TABLE project_tasks ADD COLUMN widget_preferences TEXT;
ALTER TABLE project_tasks ADD COLUMN shortcut_key VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN keyboard_navigation_order INT;
ALTER TABLE project_tasks ADD COLUMN color_theme_id INT;
ALTER TABLE project_tasks ADD COLUMN default_view_mode VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quick_search_keywords TEXT;
ALTER TABLE project_tasks ADD COLUMN analytics_event_tracking_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN localization_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN timezone_offset INT;
ALTER TABLE project_tasks ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN measurement_unit VARCHAR(20)