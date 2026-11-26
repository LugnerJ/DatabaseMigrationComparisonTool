DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user_db;
CREATE USER application_user_db WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    account_status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    department_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_amount NUMERIC(15, 2),
    priority_level INT,
    manager_id INT REFERENCES users_system(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(100)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    joined_date DATE,
    assigned_role VARCHAR(100),
    access_level INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    task_description TEXT,
    assigned_to INT REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    task_status VARCHAR(50),
    complexity_score INT,
    reviewer_id INT REFERENCES users_system(user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users_system TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user_db;
INSERT INTO users_system (username, email_address, account_status, role_name, department_code) VALUES ('admin_user', 'admin@corp.local', 'ACTIVE', 'SUPERUSER', 'IT');
INSERT INTO projects (project_name, description, budget_amount, priority_level) VALUES ('Alpha Project', 'Core Infrastructure Upgrade', 50000.00, 1);
INSERT INTO projects (project_name, description, budget_amount, priority_level) VALUES ('Beta Project', 'Mobile App Development', 75000.00, 2);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Initial Setup', 'Initialize repository and CI/CD', 20, 'TODO', 5);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Database Schema', 'Design normalized tables', 40, 'IN_PROGRESS', 8);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Security Audit', 'Review all roles and grants', 15, 'TODO', 9);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Load Testing', 'Execute perf stress tests', 30, 'BACKLOG', 7);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Documentation', 'Update API docs', 10, 'TODO', 2);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Logging', 'Integrate centralized logging', 25, 'TODO', 6);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Monitoring', 'Setup uptime alerts', 12, 'TODO', 4);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Deployment', 'Release to staging environment', 8, 'TODO', 3);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Backup Strategy', 'Configure PITR backups', 20, 'TODO', 8);
INSERT INTO project_tasks (task_title, task_description, estimated_hours, task_status, complexity_score) VALUES ('Cache Layer', 'Implement Redis caching', 35, 'BACKLOG', 7);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_system ADD COLUMN location_region VARCHAR(50);
ALTER TABLE users_system ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INT;
ALTER TABLE project_tasks ADD COLUMN retry_count INT;
ALTER TABLE project_tasks ADD COLUMN automated_test_suite BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN cost_center_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN owner_group_id INT;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sequence_order INT;
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN merge_request_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deployment_gate_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN performance_impact_metric FLOAT;
ALTER TABLE project_tasks ADD COLUMN database_migration_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN rollback_script_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN integrity_hash VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tenant_id VARCHAR(50) DEFAULT 'default';
ALTER TABLE project_tasks ADD COLUMN feature_flag_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN release_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN incident_ref_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN software_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN network_acl_rules TEXT;
ALTER TABLE project_tasks ADD COLUMN storage_limit_gb INT;
ALTER TABLE project_tasks ADD COLUMN cpu_quota_percent INT;
ALTER TABLE project_tasks ADD COLUMN memory_limit_mb INT;
ALTER TABLE project_tasks ADD COLUMN disk_io_limit_iops INT;
ALTER TABLE project_tasks ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN availability_zone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN node_affinity_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN replica_count INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN service_mesh_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tracing_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN metric_namespace VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN health_check_endpoint VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN request_timeout_ms INT;
ALTER TABLE project_tasks ADD COLUMN circuit_breaker_threshold INT;
ALTER TABLE project_tasks ADD COLUMN max_concurrent_requests INT;
ALTER TABLE project_tasks ADD COLUMN rate_limit_rps INT;
ALTER TABLE project_tasks ADD COLUMN cache_ttl_seconds INT;
ALTER TABLE project_tasks ADD COLUMN compression_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN ssl_protocol_version VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN mTLS_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN auth_mechanism VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN logging_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN stack_trace_sampling_rate FLOAT;
ALTER TABLE project_tasks ADD COLUMN debug_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN canary_deployment_weight INT;
ALTER TABLE project_tasks ADD COLUMN blue_green_active BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN traffic_split_strategy VARCHAR(50)