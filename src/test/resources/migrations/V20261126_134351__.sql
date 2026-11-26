DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit_log;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50),
    head_of_department VARCHAR(100)
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary_grade INTEGER,
    status VARCHAR(50),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE users_audit_log (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    action_type VARCHAR(50),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(100),
    record_id INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_floor INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS contact_email VARCHAR(255);

ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS personal_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS linkedin_url VARCHAR(500);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS passport_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS bank_account_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS home_address TEXT;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_scope TEXT;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS jira_ticket_id VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS manager_approval_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hourly_rate_adjustment NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS remote_allowed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hardware_provided BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS comments TEXT;

ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS server_ip VARCHAR(50);
ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS os_version VARCHAR(50);
ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS browser_agent VARCHAR(255);
ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS application_source VARCHAR(100);
ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);

ALTER TABLE departments ADD COLUMN IF NOT EXISTS last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS primary_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);

ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS gender VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS nationality VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS emergency_relationship VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN IF NOT EXISTS blood_type VARCHAR(5);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_vendor_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS quality_standard_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS training_required BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS maintenance_contract_active BOOLEAN;

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS secondary_assignee INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resource_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_timestamp TIMESTAMP;

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS equipment_ids TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS access_level_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_specific_bonus NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS review_notes TEXT;

ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS transaction_hash VARCHAR(255);
ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS request_duration_ms INTEGER;
ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS sql_command_executed TEXT;
ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS previous_value TEXT;
ALTER TABLE users_audit_log ADD COLUMN IF NOT EXISTS new_value TEXT;