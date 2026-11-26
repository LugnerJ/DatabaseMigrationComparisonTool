DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_assignee;
CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    key_name VARCHAR(255) NOT NULL,
    key_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_assignee WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON departments TO task_assignee;
GRANT SELECT ON employees TO task_assignee;
GRANT SELECT ON project_tasks TO task_assignee;
INSERT INTO departments (dept_name, location_city, budget_limit) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location_city, budget_limit) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 2);
INSERT INTO projects (title, start_date, status) VALUES ('Database Migration', '2023-01-01', 'in-progress');
INSERT INTO project_tasks (proj_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO project_tasks (proj_id, task_name, priority, estimated_hours) VALUES (1, 'Data Import', 2, 80);
INSERT INTO project_members (proj_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO company_metadata (key_name, key_value) VALUES ('version', '1.0.0');
INSERT INTO company_metadata (key_name, key_value) VALUES ('environment', 'production');
INSERT INTO company_metadata (key_name, key_value) VALUES ('region', 'us-east-1');
INSERT INTO company_metadata (key_name, key_value) VALUES ('retention_days', '365');
INSERT INTO company_metadata (key_name, key_value) VALUES ('backup_enabled', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('encryption', 'aes-256');
INSERT INTO company_metadata (key_name, key_value) VALUES ('max_connections', '100');
INSERT INTO company_metadata (key_name, key_value) VALUES ('idle_timeout', '300');
INSERT INTO company_metadata (key_name, key_value) VALUES ('maintenance_mode', 'false');
INSERT INTO company_metadata (key_name, key_value) VALUES ('audit_log', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('session_secret', 'hidden');
INSERT INTO company_metadata (key_name, key_value) VALUES ('oauth_client_id', 'none');
INSERT INTO company_metadata (key_name, key_value) VALUES ('smtp_server', 'smtp.internal.com');
INSERT INTO company_metadata (key_name, key_value) VALUES ('api_key_status', 'active');
INSERT INTO company_metadata (key_name, key_value) VALUES ('last_deploy', '2023-10-10');
INSERT INTO company_metadata (key_name, key_value) VALUES ('cluster_id', 'prod-01');
INSERT INTO company_metadata (key_name, key_value) VALUES ('node_count', '3');
INSERT INTO company_metadata (key_name, key_value) VALUES ('storage_type', 'ssd');
INSERT INTO company_metadata (key_name, key_value) VALUES ('failover_policy', 'automatic');
INSERT INTO company_metadata (key_name, key_value) VALUES ('cache_enabled', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('max_memory', '16gb');
INSERT INTO company_metadata (key_name, key_value) VALUES ('cpu_limit', '8');
INSERT INTO company_metadata (key_name, key_value) VALUES ('logging_level', 'info');
INSERT INTO company_metadata (key_name, key_value) VALUES ('telemetry_enabled', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('support_email', 'help@company.com');
INSERT INTO company_metadata (key_name, key_value) VALUES ('company_name', 'TechCorp');
INSERT INTO company_metadata (key_name, key_value) VALUES ('timezone', 'UTC');
INSERT INTO company_metadata (key_name, key_value) VALUES ('domain_name', 'techcorp.com');
INSERT INTO company_metadata (key_name, key_value) VALUES ('ssl_enabled', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('load_balancer', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('vpn_required', 'false');
INSERT INTO company_metadata (key_name, key_value) VALUES ('mfa_enforced', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('password_policy', 'strict');
INSERT INTO company_metadata (key_name, key_value) VALUES ('session_timeout', '3600');
INSERT INTO company_metadata (key_name, key_value) VALUES ('cookie_domain', '.techcorp.com');
INSERT INTO company_metadata (key_name, key_value) VALUES ('max_upload_size', '50mb');
INSERT INTO company_metadata (key_name, key_value) VALUES ('allowed_ips', '0.0.0.0/0');
INSERT INTO company_metadata (key_name, key_value) VALUES ('data_warehouse', 'redshift');
INSERT INTO company_metadata (key_name, key_value) VALUES ('analytics_engine', 'elk');
INSERT INTO company_metadata (key_name, key_value) VALUES ('monitoring_tool', 'prometheus');
INSERT INTO company_metadata (key_name, key_value) VALUES ('alert_channel', 'slack');
INSERT INTO company_metadata (key_name, key_value) VALUES ('backup_frequency', 'daily');
INSERT INTO company_metadata (key_name, key_value) VALUES ('auto_scale', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('min_instances', '2');
INSERT INTO company_metadata (key_name, key_value) VALUES ('max_instances', '10');
INSERT INTO company_metadata (key_name, key_value) VALUES ('registry_url', 'docker.io');
INSERT INTO company_metadata (key_name, key_value) VALUES ('artifact_storage', 's3');
INSERT INTO company_metadata (key_name, key_value) VALUES ('deployment_strategy', 'blue-green');
INSERT INTO company_metadata (key_name, key_value) VALUES ('git_provider', 'github');
INSERT INTO company_metadata (key_name, key_value) VALUES ('repo_path', 'techcorp/infra');
INSERT INTO company_metadata (key_name, key_value) VALUES ('ci_tool', 'jenkins');
INSERT INTO company_metadata (key_name, key_value) VALUES ('cd_tool', 'argo');
INSERT INTO company_metadata (key_name, key_value) VALUES ('issue_tracker', 'jira');
INSERT INTO company_metadata (key_name, key_value) VALUES ('documentation_tool', 'confluence');
INSERT INTO company_metadata (key_name, key_value) VALUES ('wiki_url', 'wiki.techcorp.com');
INSERT INTO company_metadata (key_name, key_value) VALUES ('chat_tool', 'slack');
INSERT INTO company_metadata (key_name, key_value) VALUES ('email_provider', 'sendgrid');
INSERT INTO company_metadata (key_name, key_value) VALUES ('dns_provider', 'cloudflare');
INSERT INTO company_metadata (key_name, key_value) VALUES ('cdn_provider', 'cloudfront');
INSERT INTO company_metadata (key_name, key_value) VALUES ('iam_provider', 'okta');
INSERT INTO company_metadata (key_name, key_value) VALUES ('kms_provider', 'aws');
INSERT INTO company_metadata (key_name, key_value) VALUES ('search_engine', 'elasticsearch');
INSERT INTO company_metadata (key_name, key_value) VALUES ('message_broker', 'rabbitmq');
INSERT INTO company_metadata (key_name, key_value) VALUES ('redis_cluster', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('kafka_enabled', 'false');
INSERT INTO company_metadata (key_name, key_value) VALUES ('db_engine', 'postgres');
INSERT INTO company_metadata (key_name, key_value) VALUES ('db_version', '16');
INSERT INTO company_metadata (key_name, key_value) VALUES ('node_version', '18');
INSERT INTO company_metadata (key_name, key_value) VALUES ('python_version', '3.11');
INSERT INTO company_metadata (key_name, key_value) VALUES ('go_version', '1.21');
INSERT INTO company_metadata (key_name, key_value) VALUES ('java_version', '17');
INSERT INTO company_metadata (key_name, key_value) VALUES ('framework', 'nestjs');
INSERT INTO company_metadata (key_name, key_value) VALUES ('frontend', 'react');
INSERT INTO company_metadata (key_name, key_value) VALUES ('ui_library', 'mui');
INSERT INTO company_metadata (key_name, key_value) VALUES ('test_framework', 'jest');
INSERT INTO company_metadata (key_name, key_value) VALUES ('linting', 'eslint');
INSERT INTO company_metadata (key_name, key_value) VALUES ('formatting', 'prettier');
INSERT INTO company_metadata (key_name, key_value) VALUES ('dev_environment', 'localstack');
INSERT INTO company_metadata (key_name, key_value) VALUES ('staging_url', 'staging.techcorp.com');
INSERT INTO company_metadata (key_name, key_value) VALUES ('prod_url', 'app.techcorp.com');
INSERT INTO company_metadata (key_name, key_value) VALUES ('api_version', 'v1');
INSERT INTO company_metadata (key_name, key_value) VALUES ('cors_enabled', 'true');
INSERT INTO company_metadata (key_name, key_value) VALUES ('compression', 'gzip');
INSERT INTO company_metadata (key_name, key_value) VALUES ('http2', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('tls_version', '1.3');
INSERT INTO company_metadata (key_name, key_value) VALUES ('security_headers', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('csp', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('xss_protection', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('csrf_protection', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('rate_limiting', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('circuit_breaker', 'enabled');
INSERT INTO company_metadata (key_name, key_value) VALUES ('metrics_prefix', 'tc');
INSERT INTO company_metadata (key_name, key_value) VALUES ('trace_exporter', 'jaeger');
INSERT INTO company_metadata (key_name, key_value) VALUES ('log_format', 'json');
INSERT INTO company_metadata (key_name, key_value) VALUES ('log_retention', '30');