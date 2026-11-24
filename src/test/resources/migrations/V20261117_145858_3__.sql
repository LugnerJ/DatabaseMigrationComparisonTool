DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS resource_allocations;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS configuration_settings;
DROP TABLE IF EXISTS employee_records;
DROP USER IF EXISTS api_service_user;
DROP USER IF EXISTS read_only_viewer;

CREATE USER api_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255) NOT NULL,
    asset_value DECIMAL(12, 2),
    purchase_date DATE,
    department_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    lead_employee_id INTEGER REFERENCES employee_records(employee_id),
    foundation_year INTEGER
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES project_teams(team_id),
    project_code VARCHAR(20) UNIQUE,
    project_status VARCHAR(50),
    budget_limit INTEGER,
    start_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_description TEXT,
    priority_level INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employee_records(employee_id),
    completion_percentage INTEGER
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id),
    username VARCHAR(50) UNIQUE,
    theme_preference VARCHAR(20),
    notification_enabled BOOLEAN
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    executed_by VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INTEGER
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    source_module VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    category VARCHAR(50),
    is_updatable BOOLEAN
);

CREATE TABLE resource_allocations (
    allocation_id SERIAL PRIMARY KEY,
    asset_id INTEGER REFERENCES company_assets(asset_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    allocation_start DATE,
    allocation_end DATE,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO api_service_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_viewer;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);

ALTER TABLE company_assets ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE company_assets ADD COLUMN last_maintenance_date DATE;
ALTER TABLE company_assets ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN depreciation_rate_percent DECIMAL(5, 2);

ALTER TABLE project_metadata ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN confidentiality_level INTEGER;

ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN security_question_hash TEXT;

ALTER TABLE audit_trails ADD COLUMN old_data_snapshot TEXT;
ALTER TABLE audit_trails ADD COLUMN new_data_snapshot TEXT;
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_trails ADD COLUMN request_origin VARCHAR(255);

ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE system_logs ADD COLUMN thread_name VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE system_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN component_version VARCHAR(50);

ALTER TABLE configuration_settings ADD COLUMN description TEXT;
ALTER TABLE configuration_settings ADD COLUMN updated_by VARCHAR(50);
ALTER TABLE configuration_settings ADD COLUMN validation_regex VARCHAR(255);
ALTER TABLE configuration_settings ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE configuration_settings ADD COLUMN min_value_limit INTEGER;

ALTER TABLE resource_allocations ADD COLUMN allocated_by_employee_id INTEGER;
ALTER TABLE resource_allocations ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE resource_allocations ADD COLUMN cost_center_id INTEGER;
ALTER TABLE resource_allocations ADD COLUMN return_condition_report TEXT;
ALTER TABLE resource_allocations ADD COLUMN priority_rank INTEGER;

ALTER TABLE project_teams ADD COLUMN division_name VARCHAR(100);
ALTER TABLE project_teams ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE project_teams ADD COLUMN parent_team_id INTEGER;
ALTER TABLE project_teams ADD COLUMN mission_statement TEXT;
ALTER TABLE project_teams ADD COLUMN operational_hours_start TIME;