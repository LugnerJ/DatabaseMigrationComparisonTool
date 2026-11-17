DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS department_structures;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS department_data;
DROP TABLE IF EXISTS employee_data;
DROP USER IF EXISTS service_account_mgr;
DROP USER IF EXISTS reporting_user_v1;

CREATE TABLE department_data (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_data (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES department_data(dept_id)
);

CREATE TABLE project_data (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE department_structures (
    structure_id INTEGER PRIMARY KEY,
    parent_dept_id INTEGER REFERENCES department_data(dept_id),
    child_dept_id INTEGER REFERENCES department_data(dept_id),
    hierarchy_level INTEGER
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_data(emp_id),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_data(emp_id),
    proj_id INTEGER REFERENCES project_data(proj_id),
    assignment_start DATE,
    assignment_end DATE,
    role VARCHAR(100)
);

CREATE TABLE project_logs (
    log_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES project_data(proj_id),
    log_timestamp TIMESTAMP,
    log_message TEXT,
    severity_level VARCHAR(20)
);

CREATE USER service_account_mgr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user_v1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON department_data TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_data TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_data TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_structures TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_account_mgr;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_logs TO service_account_mgr;

GRANT SELECT ON department_data TO reporting_user_v1;
GRANT SELECT ON employee_data TO reporting_user_v1;
GRANT SELECT ON project_data TO reporting_user_v1;
GRANT SELECT ON department_structures TO reporting_user_v1;
GRANT SELECT ON employee_details TO reporting_user_v1;
GRANT SELECT ON project_assignments TO reporting_user_v1;
GRANT SELECT ON project_logs TO reporting_user_v1;

ALTER TABLE employee_data ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_data ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_data ADD COLUMN termination_date DATE;
ALTER TABLE employee_data ADD COLUMN internal_rank INTEGER;
ALTER TABLE employee_data ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employee_data ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_data ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_data ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employee_data ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE employee_data ADD COLUMN preferred_language VARCHAR(20);

ALTER TABLE project_data ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_data ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_data ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_data ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_data ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_data ADD COLUMN tech_stack TEXT;
ALTER TABLE project_data ADD COLUMN storage_bucket_path VARCHAR(500);
ALTER TABLE project_data ADD COLUMN jira_ticket_prefix VARCHAR(10);
ALTER TABLE project_data ADD COLUMN sla_hours INTEGER;
ALTER TABLE project_data ADD COLUMN contact_email VARCHAR(255);

ALTER TABLE department_data ADD COLUMN manager_id INTEGER;
ALTER TABLE department_data ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE department_data ADD COLUMN office_location VARCHAR(255);
ALTER TABLE department_data ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE department_data ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE department_data ADD COLUMN floor_number INTEGER;
ALTER TABLE department_data ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE department_data ADD COLUMN annual_budget_limit NUMERIC(20, 2);
ALTER TABLE department_data ADD COLUMN division_name VARCHAR(100);
ALTER TABLE department_data ADD COLUMN timezone VARCHAR(50);

ALTER TABLE project_logs ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE project_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE project_logs ADD COLUMN component_name VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN retry_count INTEGER;

ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN gender VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employee_details ADD COLUMN highest_degree VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN last_login_date TIMESTAMP;