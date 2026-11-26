DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_parameters;
DROP TABLE IF EXISTS access_control_lists;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    performance_score FLOAT
);

CREATE TABLE project_metadata (
    meta_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    client_name VARCHAR(255),
    start_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    meta_id INTEGER REFERENCES project_metadata(meta_id),
    description TEXT,
    estimated_hours INTEGER,
    status_code VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    detail_id INTEGER REFERENCES project_details(detail_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    detail_id INTEGER REFERENCES project_details(detail_id),
    assignment_type VARCHAR(50),
    allocated_percentage FLOAT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    performed_by VARCHAR(100),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_parameters (
    param_key VARCHAR(100) PRIMARY KEY,
    param_value TEXT,
    last_updated TIMESTAMP
);

CREATE TABLE access_control_lists (
    acl_id INTEGER PRIMARY KEY,
    user_identifier VARCHAR(100),
    permission_level VARCHAR(20),
    resource_type VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;
GRANT ALL PRIVILEGES ON project_metadata TO manager_role;
GRANT SELECT ON departments TO intern_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN internal_ref_number VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN latitude FLOAT;
ALTER TABLE office_locations ADD COLUMN longitude FLOAT;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE system_parameters ADD COLUMN is_sensitive BOOLEAN DEFAULT FALSE;
ALTER TABLE access_control_lists ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_details ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_milestones ADD COLUMN weight_factor FLOAT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN max_capacity INTEGER;
ALTER TABLE project_metadata ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_parameters ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE access_control_lists ADD COLUMN expiry_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE departments ADD COLUMN location_ref INTEGER;
ALTER TABLE office_locations ADD COLUMN is_leased BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_details ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN alert_triggered BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hourly_rate INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_parameters ADD COLUMN fallback_value TEXT;
ALTER TABLE access_control_lists ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE office_locations ADD COLUMN zone_identifier VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN budget_approval_date DATE;
ALTER TABLE project_details ADD COLUMN documentation_url TEXT;
ALTER TABLE project_milestones ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN roles_description TEXT;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE system_parameters ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE access_control_lists ADD COLUMN role_inherited BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN category_id INTEGER;
ALTER TABLE project_details ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN status_log TEXT;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE system_parameters ADD COLUMN version_key VARCHAR(50);
ALTER TABLE access_control_lists ADD COLUMN group_id INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE office_locations ADD COLUMN accessibility_score FLOAT;
ALTER TABLE project_metadata ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_details ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE system_parameters ADD COLUMN caching_enabled BOOLEAN;
ALTER TABLE access_control_lists ADD COLUMN secondary_auth_required BOOLEAN;
ALTER TABLE employees ADD COLUMN bonus_tier INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN maintenance_cycle_days INTEGER;
ALTER TABLE project_metadata ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_details ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN notification_sent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_load_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_browser VARCHAR(255);
ALTER TABLE system_parameters ADD COLUMN data_retention_days INTEGER;
ALTER TABLE access_control_lists ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN skill_set_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN security_level INTEGER;
ALTER TABLE project_metadata ADD COLUMN quarterly_focus VARCHAR(100);
ALTER TABLE project_details ADD COLUMN is_public BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN server_id VARCHAR(50);
ALTER TABLE system_parameters ADD COLUMN logging_level VARCHAR(20);
ALTER TABLE access_control_lists ADD COLUMN override_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN vacation_balance FLOAT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN facility_manager_emp_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_details ADD COLUMN source_repository_url TEXT;
ALTER TABLE project_milestones ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_parameters ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE access_control_lists ADD COLUMN ip_whitelist_mask VARCHAR(20)