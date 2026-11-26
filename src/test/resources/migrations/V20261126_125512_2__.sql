DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS system_metadata;
DROP TABLE IF EXISTS resource_usage;
DROP TABLE IF EXISTS external_integrations;
DROP TABLE IF EXISTS notification_queue;
DROP TABLE IF EXISTS archived_records;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS read_only_analyst;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(10),
    preferred_language VARCHAR(5) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES system_users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50),
    is_public BOOLEAN DEFAULT TRUE,
    tags TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT,
    sequence_order INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_urgent BOOLEAN DEFAULT FALSE,
    progress_percentage INTEGER DEFAULT 0,
    category VARCHAR(100)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    actor_id INTEGER,
    target_table VARCHAR(100),
    record_id INTEGER,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE configuration_settings (
    setting_id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) UNIQUE,
    value_string VARCHAR(1024),
    value_int INTEGER,
    updated_by INTEGER REFERENCES system_users(user_id),
    is_encrypted BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_metadata (
    meta_id SERIAL PRIMARY KEY,
    namespace VARCHAR(255),
    meta_key VARCHAR(255),
    meta_value TEXT,
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_usage (
    usage_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    cpu_cycles BIGINT,
    memory_mb INTEGER,
    request_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    endpoint_hit VARCHAR(500)
);

CREATE TABLE external_integrations (
    integration_id SERIAL PRIMARY KEY,
    service_name VARCHAR(255),
    api_key_hash VARCHAR(512),
    is_active BOOLEAN DEFAULT TRUE,
    refresh_rate_seconds INTEGER,
    webhook_url TEXT
);

CREATE TABLE notification_queue (
    queue_id SERIAL PRIMARY KEY,
    recipient_id INTEGER REFERENCES system_users(user_id),
    message_body TEXT,
    send_at TIMESTAMP WITH TIME ZONE,
    is_sent BOOLEAN DEFAULT FALSE,
    retry_count INTEGER DEFAULT 0
);

CREATE TABLE archived_records (
    archive_id SERIAL PRIMARY KEY,
    source_table VARCHAR(100),
    original_id INTEGER,
    data_snapshot TEXT,
    archived_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON system_users, projects, project_members, project_milestones, project_tasks, task_comments, audit_logs, configuration_settings, system_metadata, resource_usage, external_integrations, notification_queue, archived_records TO app_user;
GRANT SELECT ON system_users, projects, project_members, project_milestones, project_tasks, task_comments, audit_logs, configuration_settings, system_metadata, resource_usage, external_integrations, notification_queue, archived_records TO read_only_analyst;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE external_integrations ADD COLUMN connection_timeout INTEGER DEFAULT 30;
ALTER TABLE notification_queue ADD COLUMN priority_level VARCHAR(20) DEFAULT 'normal';
ALTER TABLE configuration_settings ADD COLUMN description TEXT;
ALTER TABLE archived_records ADD COLUMN reason_for_archive VARCHAR(500);
ALTER TABLE system_metadata ADD COLUMN data_type VARCHAR(50);
ALTER TABLE resource_usage ADD COLUMN process_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(7);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE system_users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocked_by_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE external_integrations ADD COLUMN client_id VARCHAR(255);
ALTER TABLE notification_queue ADD COLUMN template_id VARCHAR(100);
ALTER TABLE configuration_settings ADD COLUMN environment VARCHAR(50) DEFAULT 'production';
ALTER TABLE archived_records ADD COLUMN archived_by INTEGER REFERENCES system_users(user_id);
ALTER TABLE system_metadata ADD COLUMN access_scope VARCHAR(50) DEFAULT 'public';
ALTER TABLE resource_usage ADD COLUMN disk_io_reads BIGINT;
ALTER TABLE resource_usage ADD COLUMN disk_io_writes BIGINT;
ALTER TABLE projects ADD COLUMN organization_id INTEGER;
ALTER TABLE system_users ADD COLUMN security_question VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE external_integrations ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE notification_queue ADD COLUMN channel_type VARCHAR(50);
ALTER TABLE configuration_settings ADD COLUMN group_name VARCHAR(100);
ALTER TABLE archived_records ADD COLUMN retention_days INTEGER DEFAULT 365;
ALTER TABLE system_metadata ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE resource_usage ADD COLUMN network_in_bytes BIGINT;
ALTER TABLE resource_usage ADD COLUMN network_out_bytes BIGINT;
ALTER TABLE projects ADD COLUMN completion_criteria TEXT;
ALTER TABLE system_users ADD COLUMN profile_picture_url VARCHAR(2048);
ALTER TABLE project_tasks ADD COLUMN dependencies_resolved BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE external_integrations ADD COLUMN oauth_token_url TEXT;
ALTER TABLE notification_queue ADD COLUMN payload_data TEXT;
ALTER TABLE configuration_settings ADD COLUMN is_read_only BOOLEAN DEFAULT FALSE;
ALTER TABLE archived_records ADD COLUMN compressed_data BYTEA;
ALTER TABLE system_metadata ADD COLUMN last_synced_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE resource_usage ADD COLUMN cpu_temperature_celsius NUMERIC(5, 2);
ALTER TABLE resource_usage ADD COLUMN memory_pressure_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE system_users ADD COLUMN temporary_access_token VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN http_status_code INTEGER;
ALTER TABLE external_integrations ADD COLUMN certificate_hash VARCHAR(512);
ALTER TABLE notification_queue ADD COLUMN sender_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE configuration_settings ADD COLUMN validation_regex VARCHAR(512);
ALTER TABLE archived_records ADD COLUMN table_schema_version VARCHAR(20);
ALTER TABLE system_metadata ADD COLUMN is_indexed BOOLEAN DEFAULT TRUE;
ALTER TABLE resource_usage ADD COLUMN thread_count INTEGER;
ALTER TABLE resource_usage ADD COLUMN wait_time_ms BIGINT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN time_tracked_total NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN service_name VARCHAR(255);
ALTER TABLE external_integrations ADD COLUMN proxy_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE notification_queue ADD COLUMN callback_url TEXT;
ALTER TABLE configuration_settings ADD COLUMN category VARCHAR(100);
ALTER TABLE archived_records ADD COLUMN is_encrypted BOOLEAN DEFAULT TRUE;
ALTER TABLE system_metadata ADD COLUMN expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE resource_usage ADD COLUMN gpu_utilization_percent INTEGER;
ALTER TABLE resource_usage ADD COLUMN gpu_memory_usage_mb INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE system_users ADD COLUMN password_last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN platform_name VARCHAR(100);
ALTER TABLE external_integrations ADD COLUMN retry_policy_json TEXT;
ALTER TABLE notification_queue ADD COLUMN status_log TEXT;
ALTER TABLE configuration_settings ADD COLUMN scope VARCHAR(50);
ALTER TABLE archived_records ADD COLUMN storage_tier VARCHAR(50);
ALTER TABLE system_metadata ADD COLUMN migration_id VARCHAR(100);
ALTER TABLE resource_usage ADD COLUMN disk_latency_ms INTEGER;
ALTER TABLE resource_usage ADD COLUMN active_connection_count INTEGER;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE system_users ADD COLUMN force_password_change BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(255);
ALTER TABLE external_integrations ADD COLUMN provider_id VARCHAR(255);
ALTER TABLE notification_queue ADD COLUMN response_code INTEGER;
ALTER TABLE configuration_settings ADD COLUMN value_float NUMERIC(15, 6);
ALTER TABLE archived_records ADD COLUMN checksum VARCHAR(128);
ALTER TABLE system_metadata ADD COLUMN flags_mask INTEGER DEFAULT 0;
ALTER TABLE resource_usage ADD COLUMN battery_level_percent INTEGER;
ALTER TABLE resource_usage ADD COLUMN power_consumption_watts NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN archival_policy_id INTEGER;
ALTER TABLE system_users ADD COLUMN api_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_points INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_duration_ms BIGINT;
ALTER TABLE external_integrations ADD COLUMN rate_limit_per_second INTEGER;
ALTER TABLE notification_queue ADD COLUMN delivery_provider VARCHAR(50);
ALTER TABLE configuration_settings ADD COLUMN min_value NUMERIC(15, 6);
ALTER TABLE archived_records ADD COLUMN original_table_name VARCHAR(255);
ALTER TABLE system_metadata ADD COLUMN priority_weight INTEGER;
ALTER TABLE resource_usage ADD COLUMN context_switches BIGINT;
ALTER TABLE resource_usage ADD COLUMN minor_page_faults BIGINT;
ALTER TABLE projects ADD COLUMN internal_reference_id VARCHAR(100);
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE external_integrations ADD COLUMN allowed_ip_ranges TEXT;
ALTER TABLE notification_queue ADD COLUMN read_by_recipient TIMESTAMP WITH TIME ZONE;
ALTER TABLE configuration_settings ADD COLUMN max_value NUMERIC(15, 6);
ALTER TABLE archived_records ADD COLUMN row_count_estimate BIGINT;
ALTER TABLE system_metadata ADD COLUMN owner_group_id INTEGER;
ALTER TABLE resource_usage ADD COLUMN major_page_faults BIGINT;
ALTER TABLE resource_usage ADD COLUMN block_read_count BIGINT;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(50);
ALTER TABLE system_users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN tags_array TEXT[];
ALTER TABLE audit_logs ADD COLUMN extra_metadata_json TEXT;
ALTER TABLE external_integrations ADD COLUMN encryption_key_id VARCHAR(255);
ALTER TABLE notification_queue ADD COLUMN expiration_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE configuration_settings ADD COLUMN unit_of_measure VARCHAR(50);
ALTER TABLE archived_records ADD COLUMN original_created_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE system_metadata ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE resource_usage ADD COLUMN block_write_count BIGINT;
ALTER TABLE resource_usage ADD COLUMN iowait_time_ms BIGINT;