DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_team_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS data_archives;
DROP TABLE IF EXISTS external_integrations;
DROP TABLE IF EXISTS security_keys;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
DROP USER IF EXISTS app_worker;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    rank_level INT,
    security_clearance INT DEFAULT 1,
    backup_email VARCHAR(255),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    currency VARCHAR(3) DEFAULT 'USD',
    status VARCHAR(50),
    owner_id INT,
    priority INT,
    description TEXT,
    region VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    version_number INT DEFAULT 1,
    tag_list TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES project_metadata(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT,
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50),
    priority_level INT,
    is_completed BOOLEAN DEFAULT FALSE,
    comments TEXT,
    review_status VARCHAR(50),
    dependency_task_id INT,
    created_by INT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES project_metadata(project_id),
    milestone_name VARCHAR(255),
    target_date TIMESTAMP,
    achievement_score INT,
    is_reached BOOLEAN DEFAULT FALSE,
    notes TEXT,
    verifier_id INT,
    revision_count INT DEFAULT 0,
    category_label VARCHAR(50),
    impact_level INT,
    risk_factor FLOAT,
    external_reference_id VARCHAR(100),
    internal_ref_code VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES project_metadata(project_id),
    user_id INT,
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INT,
    contract_type VARCHAR(50),
    clearance_level INT,
    work_location VARCHAR(100),
    access_token VARCHAR(256),
    approval_status VARCHAR(50),
    termination_date TIMESTAMP,
    resource_capacity INT
);

CREATE TABLE audit_trails (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INT,
    operation_type VARCHAR(50),
    performed_by INT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_state TEXT,
    new_state TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    session_id VARCHAR(100),
    affected_rows INT,
    error_code INT,
    transaction_id BIGINT
);

CREATE TABLE system_logs (
    event_id SERIAL PRIMARY KEY,
    event_level VARCHAR(20),
    message TEXT,
    module_name VARCHAR(100),
    line_number INT,
    severity_score INT,
    request_id VARCHAR(100),
    trace_id VARCHAR(100),
    span_id VARCHAR(100),
    execution_time FLOAT,
    environment VARCHAR(50),
    platform VARCHAR(50),
    build_version VARCHAR(50),
    log_checksum TEXT
);

CREATE TABLE application_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT,
    is_encrypted BOOLEAN DEFAULT FALSE,
    last_updated_by INT,
    update_timestamp TIMESTAMP,
    category VARCHAR(50),
    description TEXT,
    is_read_only BOOLEAN DEFAULT FALSE,
    default_value TEXT,
    validation_regex TEXT,
    max_length INT,
    min_value INT,
    allowed_values TEXT,
    environment_group VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
GRANT SELECT, INSERT, UPDATE ON project_tasks, project_assignments TO app_worker;

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_integrity_hash TEXT;
ALTER TABLE project_tasks ADD COLUMN client_id INT;
ALTER TABLE project_tasks ADD COLUMN sensitivity_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notify_on_change BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN source_node_id INT;
ALTER TABLE project_tasks ADD COLUMN batch_id INT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN sequence_order INT;
ALTER TABLE project_tasks ADD COLUMN display_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN last_synced_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN owner_group_id INT;