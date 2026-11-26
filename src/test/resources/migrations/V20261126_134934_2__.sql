DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    head_employee_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    resource_id INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER DEFAULT 0,
    task_notes TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_method VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_assignments ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN software_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN storage_bucket_uri VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN log_retention_days INTEGER DEFAULT 30;
ALTER TABLE project_assignments ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vendor_reference VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN support_ticket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN sla_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN ci_cd_pipeline_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN auto_scale_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN max_instance_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN min_instance_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN cpu_limit_cores NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN ram_limit_gb INTEGER;
ALTER TABLE project_assignments ADD COLUMN disk_space_gb INTEGER;
ALTER TABLE project_assignments ADD COLUMN network_bandwidth_mbps INTEGER;
ALTER TABLE project_assignments ADD COLUMN api_endpoint_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN authentication_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN oauth_scope VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN webhook_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN retry_policy VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN timeout_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN circuit_breaker_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN cache_duration_seconds INTEGER;
ALTER TABLE project_assignments ADD COLUMN logging_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN alert_recipient_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN dashboard_widget_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN export_format VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN report_generation_frequency VARCHAR(50)