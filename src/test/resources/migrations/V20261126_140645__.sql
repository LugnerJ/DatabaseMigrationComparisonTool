DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_id VARCHAR(50) UNIQUE,
    headquarters_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    office_code VARCHAR(10) UNIQUE,
    capacity INT,
    floor_number INT
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    termination_date DATE,
    last_login TIMESTAMP
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    review_date DATE,
    score INT,
    reviewer_name VARCHAR(255),
    comments TEXT,
    is_finalized BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    hours_allocated INT,
    status VARCHAR(50)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_message TEXT,
    severity_level INT,
    user_triggered VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON companies TO application_user;
GRANT SELECT, INSERT, UPDATE ON office_locations TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT INSERT ON system_logs TO application_user;
GRANT SELECT ON companies TO reporting_user;
GRANT SELECT ON office_locations TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON employee_performance TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON system_logs TO reporting_user;
ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE project_assignments ADD COLUMN priority_level INT;
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN management_feedback TEXT;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(255);
INSERT INTO companies (name, industry, established_date, tax_id, headquarters_city) VALUES ('Global Tech Inc', 'Technology', '2000-01-01', 'TAX-001', 'San Francisco');
INSERT INTO departments (company_id, name, budget) VALUES (1, 'Engineering', 5000000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@globaltech.com', '2020-05-15', 95000.00, 'Software Engineer');
INSERT INTO system_logs (event_type, event_message, severity_level, user_triggered) VALUES ('INFO', 'System initialization', 1, 'admin');
INSERT INTO companies (name, industry, established_date, tax_id, headquarters_city) VALUES ('Logistics Pros', 'Supply Chain', '1995-03-20', 'TAX-002', 'Chicago');
INSERT INTO departments (company_id, name, budget) VALUES (2, 'Operations', 2500000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@logpros.com', '2019-11-01', 88000.00, 'Logistics Manager');
INSERT INTO system_logs (event_type, event_message, severity_level, user_triggered) VALUES ('INFO', 'User Creation', 1, 'admin');