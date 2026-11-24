DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS task_status_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS application_configurations;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_service_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    hierarchy_level INTEGER DEFAULT 1,
    parent_unit_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    unit_id INTEGER REFERENCES organization_units(unit_id),
    dept_name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    contact_email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(255) NOT NULL,
    hire_date DATE,
    salary NUMERIC(15, 2),
    job_title VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_lead INTEGER REFERENCES employees(emp_id),
    budget_limit NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(20),
    estimated_hours INTEGER
);

CREATE TABLE task_status_history (
    history_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_metadata (
    metadata_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    key_name VARCHAR(100),
    key_value VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_name VARCHAR(255),
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    is_primary BOOLEAN DEFAULT TRUE,
    start_date DATE
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type VARCHAR(50),
    actor_user VARCHAR(100),
    target_table VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE system_parameters (
    param_id INTEGER PRIMARY KEY,
    param_key VARCHAR(100) UNIQUE,
    param_value VARCHAR(255),
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_sessions (
    session_id VARCHAR(100) PRIMARY KEY,
    user_id INTEGER,
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    is_valid BOOLEAN DEFAULT TRUE
);

CREATE TABLE application_configurations (
    config_id INTEGER PRIMARY KEY,
    app_version VARCHAR(20),
    deployment_env VARCHAR(50),
    maintenance_mode BOOLEAN DEFAULT FALSE,
    max_connections INTEGER,
    log_retention_days INTEGER DEFAULT 30
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_service_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_admin;

INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (1, 'MAINTENANCE_WINDOW', '02:00-04:00');
INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (2, 'MAX_RETRY_COUNT', '5');
INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (3, 'DEFAULT_LANGUAGE', 'en_US');
INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (4, 'ENABLE_NOTIFICATIONS', 'true');
INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (5, 'SESSION_TIMEOUT_MINS', '60');
INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (6, 'API_KEY_ROTATION', '90');
INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (7, 'ENCRYPTION_ALGO', 'AES256');
INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (8, 'DEBUG_MODE', 'false');
INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (9, 'STORAGE_PATH', '/var/data/app');
INSERT INTO system_parameters (param_id, param_key, param_value) VALUES (10, 'TIMEOUT_THRESHOLD', '5000');

ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_failed_attempt TIMESTAMP;
ALTER TABLE employees ADD COLUMN password_last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN color_tag VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_score FLOAT8;
ALTER TABLE tasks ADD COLUMN effort_units INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE tasks ADD COLUMN blocking_tasks_list TEXT;
ALTER TABLE organization_units ADD COLUMN external_id VARCHAR(100);
ALTER TABLE organization_units ADD COLUMN location_code VARCHAR(10);
ALTER TABLE organization_units ADD COLUMN description TEXT;
ALTER TABLE organization_units ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE organization_units ADD COLUMN division_name VARCHAR(100);
ALTER TABLE organization_units ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE organization_units ADD COLUMN country_code VARCHAR(5);
ALTER TABLE organization_units ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE organization_units ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE departments ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN working_days_mask INTEGER;
ALTER TABLE departments ADD COLUMN holiday_calendar_id INTEGER;
ALTER TABLE task_metadata ADD COLUMN data_type VARCHAR(50);
ALTER TABLE task_metadata ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE task_metadata ADD COLUMN is_encrypted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_metadata ADD COLUMN access_level VARCHAR(20);
ALTER TABLE task_metadata ADD COLUMN source_system VARCHAR(50);
ALTER TABLE task_metadata ADD COLUMN validation_rules TEXT;
ALTER TABLE task_metadata ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_metadata ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE task_metadata ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE task_metadata ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN component_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE audit_logs ADD COLUMN affected_rows INTEGER;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms FLOAT8;
ALTER TABLE audit_logs ADD COLUMN system_node_id VARCHAR(50);