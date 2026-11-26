DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS category_metadata;
DROP TABLE IF EXISTS internal_config;
DROP TABLE IF EXISTS system_parameters;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    comment_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    actor_id INTEGER,
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

CREATE TABLE category_metadata (
    category_id SERIAL PRIMARY KEY,
    category_code CHAR(10),
    description VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE internal_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_parameters (
    param_id SERIAL PRIMARY KEY,
    param_name VARCHAR(100),
    param_value TEXT,
    description TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT ON audit_logs TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

INSERT INTO departments (department_name, office_location, budget_limit) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_limit) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget_limit) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (department_name, office_location, budget_limit) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (department_name, office_location, budget_limit) VALUES ('Legal', 'Building E', 150000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 90000, 'Team Lead');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Bob', 'Brown', 'bob.brown@company.com', 60000, 'Marketing Associate');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Alice', 'White', 'alice.white@company.com', 55000, 'Recruiter');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Charlie', 'Davis', 'charlie.davis@company.com', 70000, 'Sales Manager');

INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'Active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Mobile App Redesign', '2023-03-15', 'Planning');
INSERT INTO projects (project_name, start_date, status) VALUES ('Quarterly Report', '2023-04-01', 'In Progress');
INSERT INTO projects (project_name, start_date, status) VALUES ('Security Audit', '2023-05-10', 'Active');
INSERT INTO projects (project_name, start_date, status) VALUES ('Training Program', '2023-06-01', 'Not Started');

INSERT INTO tasks (project_id, assigned_to, task_description, priority) VALUES (1, 1, 'Refactor Database Schema', 1);
INSERT INTO tasks (project_id, assigned_to, task_description, priority) VALUES (1, 2, 'Optimize API Endpoints', 1);
INSERT INTO tasks (project_id, assigned_to, task_description, priority) VALUES (2, 3, 'Prepare User Research', 2);
INSERT INTO tasks (project_id, assigned_to, task_description, priority) VALUES (4, 1, 'Review Firewall Logs', 1);
INSERT INTO tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Consolidate Sales Metrics', 3);

INSERT INTO audit_logs (event_name, actor_id, payload) VALUES ('CREATE_TABLE', 1, 'Created core tables');
INSERT INTO audit_logs (event_name, actor_id, payload) VALUES ('INSERT_EMPLOYEE', 2, 'Added initial employee records');
INSERT INTO audit_logs (event_name, actor_id, payload) VALUES ('CREATE_USER', 0, 'Generated manager and analyst roles');
INSERT INTO audit_logs (event_name, actor_id, payload) VALUES ('UPDATE_PROJECT', 1, 'Changed status for Cloud Migration');
INSERT INTO audit_logs (event_name, actor_id, payload) VALUES ('INITIAL_SETUP', 0, 'Database schema initialization complete');

INSERT INTO internal_config (config_key, config_value) VALUES ('MAX_RETRIES', '5');
INSERT INTO internal_config (config_key, config_value) VALUES ('TIMEOUT_SECONDS', '30');
INSERT INTO internal_config (config_key, config_value) VALUES ('LOG_LEVEL', 'INFO');
INSERT INTO internal_config (config_key, config_value) VALUES ('DEBUG_MODE', 'FALSE');
INSERT INTO internal_config (config_key, config_value) VALUES ('ENCRYPTION_ENABLED', 'TRUE');

INSERT INTO system_parameters (param_name, param_value, description) VALUES ('API_VERSION', 'v2.1', 'Current system API version');
INSERT INTO system_parameters (param_name, param_value, description) VALUES ('MAINTENANCE_MODE', 'OFF', 'Flag for maintenance period');
INSERT INTO system_parameters (param_name, param_value, description) VALUES ('REGION', 'US-EAST', 'Server deployment region');
INSERT INTO system_parameters (param_name, param_value, description) VALUES ('EMAIL_SERVER', 'smtp.company.com', 'Internal SMTP server');
INSERT INTO system_parameters (param_name, param_value, description) VALUES ('MAX_CONCURRENT_USERS', '500', 'Capacity limit');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'GENERIC';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE category_metadata ADD COLUMN parent_category_id INTEGER;
ALTER TABLE internal_config ADD COLUMN created_by VARCHAR(50);
ALTER TABLE system_parameters ADD COLUMN is_readonly BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN head_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE category_metadata ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE internal_config ADD COLUMN environment VARCHAR(10);
ALTER TABLE system_parameters ADD COLUMN deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(50);
ALTER TABLE tasks ADD COLUMN audit_trail_ref UUID;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE category_metadata ADD COLUMN display_order INTEGER;
ALTER TABLE internal_config ADD COLUMN secret_key_hash VARCHAR(256);
ALTER TABLE system_parameters ADD COLUMN validation_regex TEXT;
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(64);
ALTER TABLE category_metadata ADD COLUMN icon_path VARCHAR(255);
ALTER TABLE internal_config ADD COLUMN cluster_id VARCHAR(50);
ALTER TABLE system_parameters ADD COLUMN help_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(64);
ALTER TABLE category_metadata ADD COLUMN short_description TEXT;
ALTER TABLE internal_config ADD COLUMN retry_strategy VARCHAR(20);
ALTER TABLE system_parameters ADD COLUMN min_version VARCHAR(10);
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_schedule_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN complexity_factor NUMERIC(3, 1);
ALTER TABLE audit_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE category_metadata ADD COLUMN access_role_id INTEGER;
ALTER TABLE internal_config ADD COLUMN load_balancer_affinity BOOLEAN;
ALTER TABLE system_parameters ADD COLUMN max_payload_size_mb INTEGER;
ALTER TABLE tasks ADD COLUMN visibility VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN complexity_rating INTEGER;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN correlation_id VARCHAR(64);
ALTER TABLE category_metadata ADD COLUMN localization_key VARCHAR(50);
ALTER TABLE internal_config ADD COLUMN maintenance_window_start TIME;
ALTER TABLE system_parameters ADD COLUMN timeout_ms INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN restricted_access BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN response_code INTEGER;
ALTER TABLE category_metadata ADD COLUMN default_value TEXT;
ALTER TABLE internal_config ADD COLUMN maintenance_window_end TIME;
ALTER TABLE system_parameters ADD COLUMN feature_flags TEXT;
ALTER TABLE tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_control BOOLEAN;
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN method VARCHAR(10);
ALTER TABLE category_metadata ADD COLUMN mapping_type VARCHAR(20);
ALTER TABLE internal_config ADD COLUMN sync_interval_seconds INTEGER;
ALTER TABLE system_parameters ADD COLUMN encryption_algorithm VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN occupancy_limit INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN host_name VARCHAR(100);
ALTER TABLE category_metadata ADD COLUMN custom_properties TEXT;
ALTER TABLE internal_config ADD COLUMN storage_bucket_path VARCHAR(255);
ALTER TABLE system_parameters ADD COLUMN compression_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(64);
ALTER TABLE category_metadata ADD COLUMN expiration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE internal_config ADD COLUMN log_retention_days INTEGER;
ALTER TABLE system_parameters ADD COLUMN cache_duration_seconds INTEGER;
ALTER TABLE tasks ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN power_consumption_watts NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN assigned_group_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_body_hash TEXT;
ALTER TABLE category_metadata ADD COLUMN version_number INTEGER;
ALTER TABLE internal_config ADD COLUMN alert_recipient_email VARCHAR(100);
ALTER TABLE system_parameters ADD COLUMN auth_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN board_column_id INTEGER;
ALTER TABLE departments ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_log_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN response_size_bytes INTEGER;
ALTER TABLE category_metadata ADD COLUMN is_system_generated BOOLEAN;
ALTER TABLE internal_config ADD COLUMN audit_mode_enabled BOOLEAN;
ALTER TABLE system_parameters ADD COLUMN proxy_address VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocking_task_ids TEXT;