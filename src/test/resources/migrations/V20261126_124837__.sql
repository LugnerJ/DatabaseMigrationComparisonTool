DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS application_metadata;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tag_definitions;
DROP TABLE IF EXISTS user_preferences;
DROP TABLE IF EXISTS team_structures;
DROP TABLE IF EXISTS department_directory;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_directory (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    internal_code VARCHAR(20) UNIQUE,
    head_of_department TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_structures (
    team_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES department_directory(department_id),
    team_name TEXT NOT NULL,
    max_capacity INTEGER DEFAULT 10,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email_address TEXT UNIQUE,
    department_id INTEGER REFERENCES department_directory(department_id),
    account_status VARCHAR(15) DEFAULT 'active',
    last_login_date TIMESTAMP WITH TIME ZONE,
    password_hash TEXT NOT NULL
);
CREATE TABLE user_preferences (
    user_id INTEGER PRIMARY KEY REFERENCES system_users(user_id),
    theme_setting VARCHAR(20) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    timezone_offset INTEGER DEFAULT 0
);
CREATE TABLE tag_definitions (
    tag_id SERIAL PRIMARY KEY,
    tag_label TEXT UNIQUE,
    color_code VARCHAR(7) DEFAULT '#FFFFFF'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    owner_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    priority_level INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_tags (
    task_id INTEGER REFERENCES project_tasks(task_id),
    tag_id INTEGER REFERENCES tag_definitions(tag_id),
    PRIMARY KEY (task_id, tag_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    record_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    allocation_percentage INTEGER DEFAULT 100
);
CREATE TABLE application_metadata (
    key_identifier TEXT PRIMARY KEY,
    value_content TEXT,
    updated_by TEXT,
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    action_performed TEXT,
    actor_name TEXT,
    target_table TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
INSERT INTO department_directory (department_name, internal_code) VALUES ('Engineering', 'ENG-01');
INSERT INTO department_directory (department_name, internal_code) VALUES ('Human Resources', 'HR-01');
INSERT INTO department_directory (department_name, internal_code) VALUES ('Sales', 'SAL-01');
INSERT INTO department_directory (department_name, internal_code) VALUES ('Finance', 'FIN-01');
INSERT INTO department_directory (department_name, internal_code) VALUES ('Marketing', 'MAR-01');
INSERT INTO department_directory (department_name, internal_code) VALUES ('Operations', 'OPS-01');
INSERT INTO system_users (username, email_address, password_hash) VALUES ('admin_user', 'admin@corp.local', 'secret_hash');
INSERT INTO tag_definitions (tag_label, color_code) VALUES ('Urgent', '#FF0000');
INSERT INTO tag_definitions (tag_label, color_code) VALUES ('Backlog', '#0000FF');
INSERT INTO tag_definitions (tag_label, color_code) VALUES ('In-Progress', '#00FF00');
INSERT INTO projects (project_name, budget_limit) VALUES ('Alpha Phase', 50000.00);
INSERT INTO projects (project_name, budget_limit) VALUES ('Beta Release', 125000.50);
INSERT INTO projects (project_name, budget_limit) VALUES ('Maintenance', 10000.00);
INSERT INTO application_metadata (key_identifier, value_content) VALUES ('version', '1.0.0');
INSERT INTO application_metadata (key_identifier, value_content) VALUES ('environment', 'production');
INSERT INTO application_metadata (key_identifier, value_content) VALUES ('maintainer', 'admin');
INSERT INTO audit_logs (action_performed, actor_name, target_table) VALUES ('INITIALIZE_DATABASE', 'system', 'all');
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_status VARCHAR(20) DEFAULT 'open';
ALTER TABLE department_directory ADD COLUMN IF NOT EXISTS location_city TEXT;
ALTER TABLE department_directory ADD COLUMN IF NOT EXISTS floor_number INTEGER;
ALTER TABLE team_structures ADD COLUMN IF NOT EXISTS team_lead_user_id INTEGER;
ALTER TABLE team_structures ADD COLUMN IF NOT EXISTS created_by_user_id INTEGER;
ALTER TABLE user_preferences ADD COLUMN IF NOT EXISTS language_code VARCHAR(5) DEFAULT 'en';
ALTER TABLE user_preferences ADD COLUMN IF NOT EXISTS font_size INTEGER DEFAULT 12;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS log_level VARCHAR(10) DEFAULT 'info';
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS error_message TEXT;
ALTER TABLE tag_definitions ADD COLUMN IF NOT EXISTS category_group TEXT;
ALTER TABLE tag_definitions ADD COLUMN IF NOT EXISTS is_system_defined BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS join_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS exit_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS task_scope TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE application_metadata ADD COLUMN IF NOT EXISTS encrypted_value BOOLEAN DEFAULT FALSE;
ALTER TABLE application_metadata ADD COLUMN IF NOT EXISTS scope_level VARCHAR(20) DEFAULT 'global';
ALTER TABLE department_directory ADD COLUMN IF NOT EXISTS office_room_number TEXT;
ALTER TABLE team_structures ADD COLUMN IF NOT EXISTS team_charter TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS bio_description TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_tags ADD COLUMN IF NOT EXISTS assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS working_location TEXT;
ALTER TABLE application_metadata ADD COLUMN IF NOT EXISTS category_type TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address_origin TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_token TEXT;
ALTER TABLE department_directory ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE team_structures ADD COLUMN IF NOT EXISTS reporting_line_id INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS hiring_date DATE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS employment_type TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE task_tags ADD COLUMN IF NOT EXISTS added_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE application_metadata ADD COLUMN IF NOT EXISTS configuration_json TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS browser_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS execution_duration_ms INTEGER;
ALTER TABLE department_directory ADD COLUMN IF NOT EXISTS is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE team_structures ADD COLUMN IF NOT EXISTS access_level_required INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS is_sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholder_contact TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_points INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code TEXT;
ALTER TABLE task_tags ADD COLUMN IF NOT EXISTS weight_factor DECIMAL(3, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE application_metadata ADD COLUMN IF NOT EXISTS migration_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS server_id_host TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS request_trace_id TEXT;
ALTER TABLE department_directory ADD COLUMN IF NOT EXISTS parent_department_id INTEGER;
ALTER TABLE team_structures ADD COLUMN IF NOT EXISTS primary_language VARCHAR(5);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS is_external_vendor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS public_access_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level INTEGER;
ALTER TABLE task_tags ADD COLUMN IF NOT EXISTS tag_source_origin TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billing_rate_hour DECIMAL(10, 2);
ALTER TABLE application_metadata ADD COLUMN IF NOT EXISTS module_name TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS database_version_name TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS client_platform TEXT;
ALTER TABLE department_directory ADD COLUMN IF NOT EXISTS contact_email_address TEXT;
ALTER TABLE team_structures ADD COLUMN IF NOT EXISTS meeting_frequency_days INTEGER;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS mfa_secret_key TEXT;
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS preferred_name TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_market_segment TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS strategic_alignment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_signature TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reference_link TEXT;
ALTER TABLE task_tags ADD COLUMN IF NOT EXISTS metadata_context TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_end_date DATE;
ALTER TABLE application_metadata ADD COLUMN IF NOT EXISTS is_read_only BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS transaction_id_hex TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS raw_request_payload TEXT;