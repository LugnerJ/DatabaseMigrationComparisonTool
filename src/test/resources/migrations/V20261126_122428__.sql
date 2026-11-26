DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS editor_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city VARCHAR(100),
    country VARCHAR(100),
    floor_count INTEGER,
    has_cafe BOOLEAN,
    reception_desk_available BOOLEAN,
    parking_spots INTEGER,
    maintenance_contact VARCHAR(200),
    emergency_contact VARCHAR(200),
    wifi_ssid VARCHAR(100),
    security_level INTEGER,
    is_active BOOLEAN
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    head_of_dept VARCHAR(100),
    budget_allocated NUMERIC(15, 2),
    is_operational BOOLEAN,
    office_id INTEGER REFERENCES office_locations(location_id),
    foundation_year INTEGER,
    requires_clearance BOOLEAN,
    contact_email VARCHAR(255),
    internal_phone_extension VARCHAR(10),
    region_code VARCHAR(10),
    reporting_line VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER,
    budget_limit NUMERIC(15, 2),
    is_public BOOLEAN,
    client_name VARCHAR(200),
    compliance_standard VARCHAR(50),
    last_audit_date DATE,
    status_tag VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    manager_id INTEGER,
    address_line VARCHAR(255),
    date_of_birth DATE,
    emergency_phone VARCHAR(20)
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    work_date DATE,
    task_description TEXT,
    location_id INTEGER REFERENCES office_locations(location_id),
    is_billable BOOLEAN,
    approved_by_manager BOOLEAN,
    entry_timestamp TIMESTAMP,
    software_used VARCHAR(100),
    severity_rating INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_start_date DATE,
    assignment_end_date DATE,
    is_lead BOOLEAN,
    allocation_percentage INTEGER,
    billing_rate NUMERIC(10, 2),
    contract_type VARCHAR(50),
    performance_score INTEGER,
    notes TEXT,
    active_status BOOLEAN
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON work_logs TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO editor_user;
GRANT SELECT, INSERT, UPDATE ON work_logs TO editor_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO editor_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN status_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN building_access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(200);

ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN storage_capacity_gb INTEGER;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE projects ADD COLUMN support_level_sla VARCHAR(50);
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN architect_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(50);

ALTER TABLE work_logs ADD COLUMN entry_verification_code VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN source_ip_address VARCHAR(45);
ALTER TABLE work_logs ADD COLUMN device_id VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN offline_mode BOOLEAN;
ALTER TABLE work_logs ADD COLUMN batch_id INTEGER;
ALTER TABLE work_logs ADD COLUMN session_token VARCHAR(256);
ALTER TABLE work_logs ADD COLUMN manual_override BOOLEAN;
ALTER TABLE work_logs ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN data_sensitivity_score INTEGER;

ALTER TABLE departments ADD COLUMN regional_director VARCHAR(100);
ALTER TABLE departments ADD COLUMN target_growth_rate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN net_zero_commitment BOOLEAN;
ALTER TABLE departments ADD COLUMN diversity_score INTEGER;
ALTER TABLE departments ADD COLUMN turnover_rate_annual NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN recruitment_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN training_hours_required INTEGER;