DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS access_control_lists;
DROP TABLE IF EXISTS internal_configurations;
DROP TABLE IF EXISTS data_processing_jobs;
DROP TABLE IF EXISTS reporting_metadata;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS supply_chain_nodes;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS auditor_read;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER DEFAULT 0,
    emergency_contact_number TEXT
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    head_employee_id INTEGER REFERENCES employee_profiles(id),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_user TEXT,
    action_performed TEXT,
    affected_table TEXT,
    affected_row_id INTEGER,
    status_code INTEGER
);
CREATE TABLE access_control_lists (
    acl_id SERIAL PRIMARY KEY,
    target_table TEXT,
    permission_type TEXT,
    granted_to_role TEXT,
    is_revoked BOOLEAN DEFAULT FALSE
);
CREATE TABLE internal_configurations (
    config_key TEXT PRIMARY KEY,
    config_value TEXT,
    config_group TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE data_processing_jobs (
    job_id SERIAL PRIMARY KEY,
    job_name TEXT,
    input_source TEXT,
    output_destination TEXT,
    job_priority INTEGER,
    execution_status TEXT
);
CREATE TABLE reporting_metadata (
    report_id SERIAL PRIMARY KEY,
    report_name TEXT,
    generated_by_user TEXT,
    file_path TEXT,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE supply_chain_nodes (
    node_id SERIAL PRIMARY KEY,
    location_name TEXT,
    geo_coordinate_x NUMERIC,
    geo_coordinate_y NUMERIC,
    manager_name TEXT
);
CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    node_id INTEGER REFERENCES supply_chain_nodes(node_id),
    item_name TEXT,
    stock_quantity INTEGER,
    reorder_threshold INTEGER,
    last_audit_date DATE
);
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON company_departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON system_audit_logs TO migration_admin;
GRANT SELECT ON employee_profiles TO auditor_read;
GRANT SELECT ON company_departments TO auditor_read;
GRANT SELECT ON projects TO auditor_read;
GRANT SELECT ON system_audit_logs TO auditor_read;
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('app_version', '1.0.0', 'global');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('maintenance_mode', 'false', 'global');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('timeout_seconds', '30', 'performance');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('max_connections', '100', 'performance');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('enable_logging', 'true', 'audit');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('default_timezone', 'UTC', 'global');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('retention_days', '90', 'storage');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('encryption_enabled', 'true', 'security');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('debug_mode', 'false', 'development');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('api_key_header', 'X-Auth-Token', 'network');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('session_duration', '3600', 'security');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('max_upload_size', '10MB', 'network');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('retry_count', '3', 'network');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('enable_cache', 'true', 'performance');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('cache_ttl', '300', 'performance');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('log_path', '/var/log/app', 'audit');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('worker_threads', '4', 'performance');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('db_pool_size', '20', 'performance');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('email_server', 'smtp.internal', 'network');
INSERT INTO internal_configurations (config_key, config_value, config_group) VALUES ('proxy_host', '127.0.0.1', 'network');
ALTER TABLE employee_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE employee_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employee_profiles ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE projects ADD COLUMN budget_currency TEXT DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN total_planned_effort NUMERIC;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_index NUMERIC;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN office_wing TEXT;
ALTER TABLE company_departments ADD COLUMN external_contact_email TEXT;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;