DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_new;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_new WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50),
    priority INTEGER,
    meta_info TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    notes TEXT,
    tags TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    critical_path BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT developer_role TO app_user_new;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN secondary_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code UUID;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN platform_id INTEGER;
ALTER TABLE projects ADD COLUMN reference_url TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN configuration_schema TEXT;
ALTER TABLE projects ADD COLUMN support_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN recovery_option VARCHAR(50);
ALTER TABLE projects ADD COLUMN log_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN telemetry_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_sync_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN remote_host VARCHAR(255);
ALTER TABLE projects ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN node_affinity VARCHAR(50);
ALTER TABLE projects ADD COLUMN replication_factor INTEGER;
ALTER TABLE projects ADD COLUMN data_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN encryption_algorithm VARCHAR(50);
ALTER TABLE projects ADD COLUMN backup_policy VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_site VARCHAR(100);
ALTER TABLE projects ADD COLUMN load_balancer_config TEXT;
ALTER TABLE projects ADD COLUMN traffic_limit_mbps INTEGER;
ALTER TABLE projects ADD COLUMN request_timeout_ms INTEGER;
ALTER TABLE projects ADD COLUMN concurrency_limit INTEGER;
ALTER TABLE projects ADD COLUMN cache_ttl_seconds INTEGER;
ALTER TABLE projects ADD COLUMN api_version VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_notice TEXT;
ALTER TABLE projects ADD COLUMN export_control_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN sprint_duration_days INTEGER;
ALTER TABLE projects ADD COLUMN velocity_score NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN quality_gate_score NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN dependency_graph_json TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN build_pipeline_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN container_image_tag VARCHAR(100);
ALTER TABLE projects ADD COLUMN domain_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN ssl_cert_expiry TIMESTAMP;
ALTER TABLE projects ADD COLUMN traffic_routing_policy VARCHAR(50);
ALTER TABLE projects ADD COLUMN service_level_agreement_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN incident_priority_mask INTEGER;
ALTER TABLE projects ADD COLUMN escalation_path TEXT;
ALTER TABLE projects ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN code_review_required BOOLEAN;
ALTER TABLE projects ADD COLUMN peer_approval_required BOOLEAN;
ALTER TABLE projects ADD COLUMN static_analysis_required BOOLEAN;
ALTER TABLE projects ADD COLUMN secret_scanning_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN dependency_scanning_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN license_compliance_check BOOLEAN;
ALTER TABLE projects ADD COLUMN vulnerability_assessment_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN resource_group_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN auto_scaling_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN min_instance_count INTEGER;
ALTER TABLE projects ADD COLUMN max_instance_count INTEGER;
ALTER TABLE projects ADD COLUMN cpu_quota_cores NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN memory_quota_gb NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN storage_quota_gb NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN network_bandwidth_limit_gbps NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN deployment_frequency_goal VARCHAR(50);
ALTER TABLE projects ADD COLUMN change_failure_rate_threshold NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN mean_time_to_recovery_goal_minutes INTEGER;
ALTER TABLE projects ADD COLUMN lead_time_for_changes_goal_days INTEGER;
ALTER TABLE projects ADD COLUMN release_calendar_link TEXT;
ALTER TABLE projects ADD COLUMN operational_dashboard_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN confluence_space_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN custom_tags_metadata TEXT;
ALTER TABLE projects ADD COLUMN custom_field_definitions TEXT;
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(100)