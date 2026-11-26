DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    internal_code VARCHAR(50),
    office_building VARCHAR(100)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    is_full_time BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    years_of_experience INTEGER,
    bank_account_number VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50),
    allocation_percentage INTEGER,
    hours_logged INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    project_manager VARCHAR(255),
    client_name VARCHAR(255),
    priority_level VARCHAR(20),
    notes TEXT,
    tag_list TEXT[],
    last_modified_by VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    application_name VARCHAR(100),
    session_id VARCHAR(100),
    server_node VARCHAR(50),
    is_success BOOLEAN,
    error_message TEXT,
    correlation_id VARCHAR(100),
    metadata_json TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT INSERT ON audit_logs TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT[];
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE employees ADD COLUMN github_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_lot_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_exit_number INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_schedule VARCHAR(100);
ALTER TABLE departments ADD COLUMN maintenance_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN weekly_report_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN client_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN kpi_threshold_met BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN browser_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN operating_system VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN query_execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN db_latency_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN row_count_affected INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN log_severity_level VARCHAR(20);