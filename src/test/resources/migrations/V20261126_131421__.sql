DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS service_account_app;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users_app(user_id),
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority SMALLINT DEFAULT 1,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_app(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_account_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_app TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_account_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_account_app;

GRANT SELECT ON users_app TO read_only_analyst;
GRANT SELECT ON projects TO read_only_analyst;
GRANT SELECT ON tasks TO read_only_analyst;
GRANT SELECT ON task_comments TO read_only_analyst;
GRANT SELECT ON project_assignments TO read_only_analyst;

INSERT INTO users_app (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (project_name, owner_id, budget) VALUES ('System Migration', 1, 50000.00);

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize primary schemas', 3);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Configure Users', 'Set up restricted credentials', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Migrate Data', 'Move legacy records', 1);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initialization sequence started.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Permissions applied successfully.');

ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE users_app ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE users_app ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN effort_estimate_units VARCHAR(20);
ALTER TABLE users_app ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE projects ADD COLUMN storage_bucket_path TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users_app ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN environment_tags TEXT[];
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE users_app ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(20);
ALTER TABLE tasks ADD COLUMN auto_close_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN internal_ticket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE task_comments ADD COLUMN moderation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(100);
ALTER TABLE tasks ADD COLUMN client_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_compliance_level INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE projects ADD COLUMN technical_debt_index NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN error_threshold INTEGER;
ALTER TABLE users_app ADD COLUMN password_expiry_date DATE;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE tasks ADD COLUMN log_level_required VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN workflow_permission_id INTEGER;
ALTER TABLE task_comments ADD COLUMN original_content_snapshot TEXT;
ALTER TABLE projects ADD COLUMN sla_service_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN session_timeout_seconds INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_day VARCHAR(15);
ALTER TABLE tasks ADD COLUMN execution_strategy VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN delegation_target_id INTEGER;
ALTER TABLE task_comments ADD COLUMN formatting_metadata JSON;
ALTER TABLE projects ADD COLUMN compliance_framework VARCHAR(100);
ALTER TABLE tasks ADD COLUMN performance_benchmark_id INTEGER;
ALTER TABLE users_app ADD COLUMN login_attempts_count INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN data_integrity_checksum VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN performance_kpi_target NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN external_link_url TEXT;
ALTER TABLE projects ADD COLUMN project_category_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN security_zone_id INTEGER;
ALTER TABLE users_app ADD COLUMN oauth_provider_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN quarterly_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN deployment_pipeline_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN team_capacity_impact NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN internal_mention_list TEXT[];
ALTER TABLE projects ADD COLUMN decommissioning_date DATE;
ALTER TABLE tasks ADD COLUMN telemetry_collection_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_app ADD COLUMN last_password_reset_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN project_wiki_url TEXT;
ALTER TABLE tasks ADD COLUMN issue_tracking_reference VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN primary_responsibility_area VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN read_by_user_ids INTEGER[];
ALTER TABLE projects ADD COLUMN fiscal_year_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN automated_testing_status VARCHAR(20);
ALTER TABLE users_app ADD COLUMN geo_location_tag VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN audio_memo_file_path TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN hardware_requirement_spec TEXT;
ALTER TABLE users_app ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_impact_score NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN hardware_serial_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN secondary_reporting_manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN encrypted_payload_blob BYTEA;
ALTER TABLE projects ADD COLUMN accessibility_compliance_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN software_dependency_list TEXT;
ALTER TABLE users_app ADD COLUMN notification_preferences JSON;