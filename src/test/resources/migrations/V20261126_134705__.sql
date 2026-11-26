DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS vendors;
DROP TABLE IF EXISTS client_contracts;
DROP TABLE IF EXISTS training_records;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    country_code VARCHAR(3),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    head_of_dept VARCHAR(100),
    budget NUMERIC(15, 2),
    location_id INT REFERENCES office_locations(location_id),
    established_date DATE,
    description TEXT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_fulltime BOOLEAN DEFAULT TRUE,
    access_level INT DEFAULT 1
);

CREATE TABLE salary_history (
    salary_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    base_salary NUMERIC(15, 2),
    bonus_amount NUMERIC(15, 2),
    effective_date DATE,
    adjustment_reason VARCHAR(255)
);

CREATE TABLE vendors (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(150),
    service_type VARCHAR(100),
    contract_start DATE,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    task_name VARCHAR(255),
    priority_level INT,
    due_date TIMESTAMP,
    completion_percentage INT,
    assigned_to_dept INT REFERENCES departments(dept_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    task_id INT REFERENCES project_tasks(task_id),
    start_date DATE,
    end_date DATE,
    role_description TEXT
);

CREATE TABLE client_contracts (
    contract_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    total_value NUMERIC(15, 2),
    signing_date DATE,
    renewal_date DATE,
    is_renewed BOOLEAN DEFAULT FALSE,
    associated_vendor_id INT REFERENCES vendors(vendor_id)
);

CREATE TABLE training_records (
    training_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    course_title VARCHAR(255),
    completion_date DATE,
    certificate_id VARCHAR(100),
    score INT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(100),
    performed_by VARCHAR(100),
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analyst_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN access_code_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours FLOAT;
ALTER TABLE project_tasks ADD COLUMN actual_hours FLOAT;
ALTER TABLE project_tasks ADD COLUMN complexity_index INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN square_footage INT;
ALTER TABLE office_locations ADD COLUMN parking_available BOOLEAN DEFAULT FALSE;
ALTER TABLE salary_history ADD COLUMN tax_deduction NUMERIC(15, 2);
ALTER TABLE salary_history ADD COLUMN retirement_contribution NUMERIC(15, 2);
ALTER TABLE salary_history ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE client_contracts ADD COLUMN payment_terms TEXT;
ALTER TABLE client_contracts ADD COLUMN penalty_clause TEXT;
ALTER TABLE client_contracts ADD COLUMN service_level_agreement TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN system_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);