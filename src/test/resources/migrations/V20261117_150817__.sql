DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS payroll_history;
DROP TABLE IF EXISTS equipment;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS access_keys;
DROP ROLE IF EXISTS hr_manager;
DROP ROLE IF EXISTS payroll_admin;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    status VARCHAR(20),
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50),
    hours_allocated INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    user_identifier VARCHAR(50),
    event_timestamp TIMESTAMP,
    severity_score INTEGER
);
CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    city VARCHAR(50),
    country VARCHAR(50),
    sq_footage INTEGER,
    is_active BOOLEAN
);
CREATE TABLE payroll_history (
    record_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    payment_date DATE,
    gross_amount INTEGER,
    tax_deduction INTEGER
);
CREATE TABLE equipment (
    asset_id INTEGER PRIMARY KEY,
    asset_type VARCHAR(50),
    purchase_date DATE,
    serial_number VARCHAR(100) UNIQUE,
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE vendor_contracts (
    contract_id INTEGER PRIMARY KEY,
    vendor_name VARCHAR(100),
    signing_date DATE,
    expiration_date DATE,
    contract_value INTEGER
);
CREATE TABLE access_keys (
    key_id INTEGER PRIMARY KEY,
    key_hash VARCHAR(255),
    issued_date TIMESTAMP,
    is_revoked BOOLEAN
);
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE payroll_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON assignments TO hr_manager;
GRANT SELECT, INSERT ON audit_logs TO hr_manager;
GRANT SELECT ON office_locations TO hr_manager;
GRANT SELECT ON equipment TO hr_manager;
GRANT SELECT ON payroll_history TO payroll_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO payroll_admin;
GRANT SELECT ON departments TO payroll_admin;
GRANT SELECT, INSERT ON audit_logs TO payroll_admin;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN office_desk_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_head_id INTEGER;
ALTER TABLE departments ADD COLUMN building_wing VARCHAR(2);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN preferred_meeting_day VARCHAR(10);
ALTER TABLE projects ADD COLUMN lead_architect_id INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN tech_stack_list TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN has_parking BOOLEAN;
ALTER TABLE office_locations ADD COLUMN security_level INTEGER;
ALTER TABLE equipment ADD COLUMN maintenance_cycle_months INTEGER;
ALTER TABLE equipment ADD COLUMN last_serviced_date DATE;
ALTER TABLE equipment ADD COLUMN warranty_expiry DATE;
ALTER TABLE equipment ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE equipment ADD COLUMN replacement_cost INTEGER;
ALTER TABLE vendor_contracts ADD COLUMN renewal_status VARCHAR(20);
ALTER TABLE vendor_contracts ADD COLUMN legal_point_of_contact VARCHAR(100);
ALTER TABLE vendor_contracts ADD COLUMN payment_terms_days INTEGER;
ALTER TABLE vendor_contracts ADD COLUMN category VARCHAR(50);
ALTER TABLE vendor_contracts ADD COLUMN compliance_rating INTEGER;
ALTER TABLE access_keys ADD COLUMN key_scope VARCHAR(50);
ALTER TABLE access_keys ADD COLUMN security_token_id VARCHAR(100);
ALTER TABLE access_keys ADD COLUMN last_used_at TIMESTAMP;
ALTER TABLE access_keys ADD COLUMN access_method VARCHAR(20);
ALTER TABLE access_keys ADD COLUMN ip_whitelist TEXT;