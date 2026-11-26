DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS external_integrations;
DROP TABLE IF EXISTS security_tokens;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS deployment_history;
DROP TABLE IF EXISTS service_health_metrics;
DROP TABLE IF EXISTS connection_pool_stats;
DROP TABLE IF EXISTS cache_invalidation_events;
DROP USER IF EXISTS service_account_dev;
DROP USER IF EXISTS service_account_prod;

CREATE USER service_account_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    domain VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(50) DEFAULT 'US-EAST'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    budget NUMERIC(15, 2),
    priority_score INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50),
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    bio TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'TODO',
    complexity INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    actor_id INTEGER,
    target_table VARCHAR(100),
    target_id INTEGER,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    client_ip VARCHAR(45)
);

CREATE TABLE application_settings (
    key_id SERIAL PRIMARY KEY,
    setting_key VARCHAR(100) UNIQUE,
    setting_value VARCHAR(500),
    environment VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE external_integrations (
    integration_id SERIAL PRIMARY KEY,
    provider_name VARCHAR(100),
    api_endpoint VARCHAR(500),
    auth_secret VARCHAR(255),
    timeout_ms INTEGER DEFAULT 30000,
    retry_count INTEGER DEFAULT 3
);

CREATE TABLE security_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    token_hash VARCHAR(512),
    expires_at TIMESTAMP,
    revoked BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100),
    color_code VARCHAR(7),
    sort_order INTEGER,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE deployment_history (
    deployment_id SERIAL PRIMARY KEY,
    version_tag VARCHAR(50),
    deployed_by VARCHAR(100),
    deploy_status VARCHAR(50),
    duration_seconds INTEGER,
    log_output TEXT
);

CREATE TABLE service_health_metrics (
    metric_id SERIAL PRIMARY KEY,
    service_name VARCHAR(100),
    cpu_usage NUMERIC(5, 2),
    memory_usage NUMERIC(5, 2),
    error_count INTEGER,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE connection_pool_stats (
    pool_id SERIAL PRIMARY KEY,
    db_node VARCHAR(100),
    active_connections INTEGER,
    idle_connections INTEGER,
    wait_time_ms INTEGER
);

CREATE TABLE cache_invalidation_events (
    event_id SERIAL PRIMARY KEY,
    cache_key VARCHAR(255),
    reason_code INTEGER,
    trigger_source VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_account_dev;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_prod;

ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE projects ADD COLUMN configuration_snapshot TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE application_settings ADD COLUMN description_text TEXT;
ALTER TABLE external_integrations ADD COLUMN is_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE security_tokens ADD COLUMN scope VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE category_metadata ADD COLUMN parent_category_id INTEGER;
ALTER TABLE deployment_history ADD COLUMN commit_hash VARCHAR(64);
ALTER TABLE service_health_metrics ADD COLUMN region_id INTEGER;
ALTER TABLE connection_pool_stats ADD COLUMN max_limit INTEGER;
ALTER TABLE cache_invalidation_events ADD COLUMN node_id VARCHAR(50);