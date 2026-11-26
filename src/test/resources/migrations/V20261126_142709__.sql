DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_reporter;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    settings_json TEXT,
    theme_preference VARCHAR(50) DEFAULT 'dark',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES project_categories(category_id),
    owner_id INTEGER REFERENCES system_users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    project_id INTEGER REFERENCES system_projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_reporter;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO project_categories (category_name, description) VALUES ('Infrastructure', 'Core system services');
INSERT INTO project_categories (category_name, description) VALUES ('Frontend', 'User interface components');
INSERT INTO project_categories (category_name, description) VALUES ('Security', 'Audit and compliance');

INSERT INTO system_projects (project_name, category_id, owner_id) VALUES ('Alpha Core', 1, 1);
INSERT INTO system_projects (project_name, category_id, owner_id) VALUES ('Beta UI', 2, 1);

INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Initialize Database', 'Setup schemas', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Configure Networking', 'VPC setup', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Design Layout', 'Wireframing', 15);

INSERT INTO user_profiles (user_id, bio) VALUES (1, 'System administrator account.');

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS temporary_field VARCHAR(100);
ALTER TABLE system_users DROP COLUMN IF EXISTS temporary_field;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS severity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS slack_channel VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS auto_scale_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deployment_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS rollback_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS maintenance_window TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS telemetry_data TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS environment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cache_ttl_seconds INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS encrypted_payload TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS failure_threshold INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS circuit_breaker_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS billing_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS legacy_id BIGINT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS proxy_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS secondary_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feature_flags TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS traffic_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS error_budget_percent NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS uptime_target_percent NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS log_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS snapshot_schedule VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cross_region_replication BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS compliance_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS hardware_specs TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS network_policy_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS storage_class VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS partition_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS index_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS replica_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS max_connections INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS timeout_ms INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS retry_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS circuit_threshold INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS circuit_recovery_time INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS bulkhead_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS request_queue_depth INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS worker_pool_size INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS monitoring_endpoint VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS health_check_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS api_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deprecated_since TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS client_id_restriction VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ip_whitelist TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS rate_limit_rps INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS burst_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS auth_provider VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS session_timeout_min INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS jwt_audience VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS hashing_algorithm VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS salt_value VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS entropy_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS secure_channel_only BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS mfa_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_logging_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS trace_id_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS debug_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verbose_output BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS output_format VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS export_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS compression_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archive_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notify_on_completion BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS webhook_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS email_notification_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ticket_system_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS epic_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS impact_analysis_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS design_doc_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS qa_verified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dev_env_ready BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS prod_deploy_approved BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS canary_deploy BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blue_green_deployment BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS rollback_strategy VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_assessment_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS mitigation_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS release_candidate BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS patch_version INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS stable_release BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS end_of_life_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS support_tier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS contract_id VARCHAR(100)