DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configurations;
DROP TABLE IF EXISTS metadata;
DROP TABLE IF EXISTS version_history;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS access_control_lists;
DROP TABLE IF EXISTS log_entries;
DROP TABLE IF EXISTS user_sessions;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS service_account;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    role VARCHAR(50),
    is_contractor BOOLEAN DEFAULT FALSE,
    office_location VARCHAR(100),
    emergency_contact VARCHAR(200),
    notes TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    tags TEXT[],
    owner_id INTEGER REFERENCES employees(id),
    is_internal BOOLEAN DEFAULT TRUE,
    project_scope TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_milestone BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45)
);
CREATE TABLE configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    description TEXT,
    last_modified_by VARCHAR(100)
);
CREATE TABLE metadata (
    meta_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    attr_name VARCHAR(100),
    attr_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE version_history (
    version_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    version_number INTEGER,
    comment TEXT,
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_settings (
    setting_name VARCHAR(100) PRIMARY KEY,
    setting_enabled BOOLEAN,
    max_limit INTEGER,
    maintenance_mode BOOLEAN
);
CREATE TABLE access_control_lists (
    acl_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50),
    table_access_name VARCHAR(50),
    can_read BOOLEAN,
    can_write BOOLEAN,
    can_delete BOOLEAN
);
CREATE TABLE log_entries (
    entry_id SERIAL PRIMARY KEY,
    severity_level VARCHAR(20),
    message TEXT,
    module_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_sessions (
    session_id VARCHAR(255) PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_activity TIMESTAMP,
    is_valid BOOLEAN DEFAULT TRUE
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT, INSERT ON audit_logs TO service_account;
GRANT SELECT, INSERT ON log_entries TO service_account;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_level INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE configurations ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE metadata ADD COLUMN scope_name VARCHAR(50);
ALTER TABLE version_history ADD COLUMN environment VARCHAR(20);
ALTER TABLE system_settings ADD COLUMN global_timeout INTEGER;
ALTER TABLE access_control_lists ADD COLUMN permission_mask INTEGER;
ALTER TABLE log_entries ADD COLUMN user_agent TEXT;
ALTER TABLE user_sessions ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN action_performed VARCHAR(50);
ALTER TABLE configurations ADD COLUMN category VARCHAR(50);
ALTER TABLE metadata ADD COLUMN data_type VARCHAR(20);
ALTER TABLE version_history ADD COLUMN schema_version VARCHAR(10);
ALTER TABLE system_settings ADD COLUMN retention_days INTEGER;
ALTER TABLE access_control_lists ADD COLUMN security_group VARCHAR(50);
ALTER TABLE log_entries ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN logout_time TIMESTAMP;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE configurations ADD COLUMN validation_regex TEXT;
ALTER TABLE metadata ADD COLUMN owner_team VARCHAR(50);
ALTER TABLE version_history ADD COLUMN migration_tool VARCHAR(50);
ALTER TABLE system_settings ADD COLUMN notification_email VARCHAR(255);
ALTER TABLE access_control_lists ADD COLUMN policy_id VARCHAR(50);
ALTER TABLE log_entries ADD COLUMN thread_id VARCHAR(50);
ALTER TABLE user_sessions ADD COLUMN device_type VARCHAR(50);