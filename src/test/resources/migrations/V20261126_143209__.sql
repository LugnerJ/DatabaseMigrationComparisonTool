DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS hr_manager_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date DATE DEFAULT CURRENT_DATE,
    revenue_usd NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    headquarters_address TEXT,
    contact_email VARCHAR(255)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER DEFAULT 0
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    acquisition_cost NUMERIC(12, 2),
    warranty_expiry DATE,
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    performance_score INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    billing_rate NUMERIC(10, 2),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON companies TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON employee_performance TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager_user;

ALTER TABLE companies ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_number INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_manager VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS maintenance_frequency_days INTEGER;
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS assigned_personnel VARCHAR(255);

INSERT INTO companies (name, industry, revenue_usd) VALUES ('TechCorp', 'Software', 5000000.00);
INSERT INTO departments (company_id, name, budget_limit) VALUES (1, 'Engineering', 1000000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@techcorp.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@techcorp.com', 92000.00);

INSERT INTO department_resources (department_id, resource_name, acquisition_cost) VALUES (1, 'Server Rack Alpha', 5000.00);
INSERT INTO employee_performance (employee_id, review_date, performance_score, comments) VALUES (1, '2023-12-01', 9, 'Exceeds expectations');
INSERT INTO project_assignments (employee_id, project_name, billing_rate) VALUES (1, 'Cloud Migration', 150.00);

ALTER TABLE companies ADD COLUMN IF NOT EXISTS ceo_name VARCHAR(255);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS stock_symbol VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS regional_office_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS vendor_name VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS lease_end_date DATE;

INSERT INTO companies (name, industry, revenue_usd) VALUES ('GlobalLogistics', 'Transport', 12000000.00);
INSERT INTO departments (company_id, name, budget_limit) VALUES (2, 'Operations', 2500000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Johnson', 'alice.j@globallog.com', 75000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Brown', 'bob.b@globallog.com', 78000.00);

INSERT INTO department_resources (department_id, resource_name, acquisition_cost) VALUES (2, 'Delivery Vehicle 01', 45000.00);
INSERT INTO employee_performance (employee_id, review_date, performance_score, comments) VALUES (3, '2023-11-15', 8, 'Steady performance');
INSERT INTO project_assignments (employee_id, project_name, billing_rate) VALUES (3, 'Route Optimization', 120.00);

ALTER TABLE companies ADD COLUMN IF NOT EXISTS website_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS company_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS language_proficiency VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS depreciation_rate NUMERIC(5, 2);
ALTER TABLE department_resources ADD COLUMN IF NOT EXISTS manufacturer VARCHAR(255);