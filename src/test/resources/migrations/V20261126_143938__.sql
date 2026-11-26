DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS application_audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS access_control_lists;
DROP TABLE IF EXISTS resource_tags;
DROP TABLE IF EXISTS notification_settings;
DROP TABLE IF EXISTS external_integrations;
DROP TABLE IF EXISTS connection_pool_stats;
DROP TABLE IF EXISTS workflow_states;
DROP TABLE IF EXISTS workflow_transitions;
DROP TABLE IF EXISTS report_templates;
DROP TABLE IF EXISTS data_imports;
DROP TABLE IF EXISTS session_tokens;
DROP TABLE IF EXISTS file_metadata;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100)
);
CREATE TABLE application_audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    executed_by INTEGER REFERENCES users(user_id),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(100),
    record_id INTEGER
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(500),
    is_enabled BOOLEAN DEFAULT TRUE
);
CREATE TABLE access_control_lists (
    acl_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    permission_mask INTEGER,
    user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE resource_tags (
    tag_id SERIAL PRIMARY KEY,
    tag_name VARCHAR(50),
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE notification_settings (
    setting_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    email_enabled BOOLEAN DEFAULT TRUE,
    sms_enabled BOOLEAN DEFAULT FALSE,
    frequency_minutes INTEGER DEFAULT 60
);
CREATE TABLE external_integrations (
    integration_id SERIAL PRIMARY KEY,
    provider_name VARCHAR(100),
    api_key_secret VARCHAR(255),
    last_sync TIMESTAMP
);
CREATE TABLE connection_pool_stats (
    stat_id SERIAL PRIMARY KEY,
    pool_name VARCHAR(100),
    active_connections INTEGER,
    waiting_threads INTEGER,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE workflow_states (
    state_id SERIAL PRIMARY KEY,
    state_name VARCHAR(100),
    is_terminal BOOLEAN DEFAULT FALSE
);
CREATE TABLE workflow_transitions (
    transition_id SERIAL PRIMARY KEY,
    from_state_id INTEGER REFERENCES workflow_states(state_id),
    to_state_id INTEGER REFERENCES workflow_states(state_id),
    transition_name VARCHAR(100)
);
CREATE TABLE report_templates (
    template_id SERIAL PRIMARY KEY,
    template_name VARCHAR(255),
    query_definition TEXT,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE data_imports (
    import_id SERIAL PRIMARY KEY,
    source_file_path VARCHAR(500),
    imported_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE session_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    token_string VARCHAR(512),
    expires_at TIMESTAMP
);
CREATE TABLE file_metadata (
    file_id SERIAL PRIMARY KEY,
    file_name VARCHAR(255),
    file_size_bytes BIGINT,
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE application_audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN assigned_since DATE DEFAULT CURRENT_DATE;
ALTER TABLE system_configurations ADD COLUMN last_updated_by INTEGER REFERENCES users(user_id);
ALTER TABLE external_integrations ADD COLUMN environment VARCHAR(50);
ALTER TABLE report_templates ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE file_metadata ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN internal_notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE access_control_lists ADD COLUMN valid_until TIMESTAMP;
ALTER TABLE resource_tags ADD COLUMN color_code VARCHAR(7);
ALTER TABLE notification_settings ADD COLUMN push_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE connection_pool_stats ADD COLUMN max_pool_size INTEGER;
ALTER TABLE workflow_states ADD COLUMN description TEXT;
ALTER TABLE workflow_transitions ADD COLUMN requires_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE data_imports ADD COLUMN error_log TEXT;
ALTER TABLE session_tokens ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE file_metadata ADD COLUMN checksum_value VARCHAR(128)