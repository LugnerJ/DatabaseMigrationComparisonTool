DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS data_entry_user;
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_identifier VARCHAR(50),
    headquarters_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    website_url VARCHAR(255),
    revenue_last_year NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    office_code VARCHAR(10),
    budget_allocated NUMERIC(12, 2),
    manager_name VARCHAR(200),
    contact_email VARCHAR(255),
    is_remote_friendly BOOLEAN DEFAULT FALSE,
    audit_log_id INTEGER
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    security_clearance_level INTEGER,
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50),
    home_address TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    years_of_experience INTEGER,
    last_login_time TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    priority_level VARCHAR(20),
    assigned_role VARCHAR(100),
    hours_allocated_per_week INTEGER,
    status VARCHAR(50),
    internal_notes TEXT,
    milestone_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    supervisor_id INTEGER
);
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON companies TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON employees TO data_entry_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO data_entry_user;
ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE companies ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE companies ADD COLUMN support_phone VARCHAR(50);
ALTER TABLE companies ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE companies ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN secondary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN renovation_year INTEGER;
ALTER TABLE departments ADD COLUMN equipment_count INTEGER;
ALTER TABLE departments ADD COLUMN safety_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_allowance NUMERIC(8, 2);
ALTER TABLE project_assignments ADD COLUMN client_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN stakeholder_name VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN budget_overshoot_pct NUMERIC(5, 2);
INSERT INTO companies (name, industry, established_date) VALUES ('Global Tech', 'Software', '2010-01-01');
INSERT INTO departments (dept_name, floor_number) VALUES ('Development', 5);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-05-20');
INSERT INTO project_assignments (project_name, start_date) VALUES ('Cloud Migration', '2023-01-01');
INSERT INTO companies (name, industry, established_date) VALUES ('Data Stream', 'Analytics', '2015-06-15');
INSERT INTO departments (dept_name, floor_number) VALUES ('Marketing', 2);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-12');
INSERT INTO project_assignments (project_name, start_date) VALUES ('Marketing Campaign', '2023-02-10');
INSERT INTO companies (name, industry, established_date) VALUES ('Logistics Pros', 'Supply Chain', '2005-11-20');
INSERT INTO departments (dept_name, floor_number) VALUES ('Operations', 1);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '2019-09-30');
INSERT INTO project_assignments (project_name, start_date) VALUES ('Warehouse Automation', '2023-03-05');
INSERT INTO companies (name, industry, established_date) VALUES ('Eco Power', 'Energy', '2018-02-14');
INSERT INTO departments (dept_name, floor_number) VALUES ('Research', 3);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Bob', 'Brown', 'bob.b@example.com', '2022-07-22');
INSERT INTO project_assignments (project_name, start_date) VALUES ('Solar Grid', '2023-04-01');
INSERT INTO companies (name, industry, established_date) VALUES ('Fin Services', 'Banking', '1998-12-05');
INSERT INTO departments (dept_name, floor_number) VALUES ('Compliance', 4);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', '2020-11-11');
INSERT INTO project_assignments (project_name, start_date) VALUES ('Security Audit', '2023-05-15');
INSERT INTO companies (name, industry, established_date) VALUES ('Retail Group', 'Retail', '2012-08-30');
INSERT INTO departments (dept_name, floor_number) VALUES ('Sales', 1);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Eve', 'Wilson', 'eve.w@example.com', '2021-01-05');
INSERT INTO project_assignments (project_name, start_date) VALUES ('Inventory Refresh', '2023-06-20');
INSERT INTO companies (name, industry, established_date) VALUES ('Health Care Inc', 'Healthcare', '2014-04-10');
INSERT INTO departments (dept_name, floor_number) VALUES ('HR', 2);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Frank', 'Miller', 'frank.m@example.com', '2018-12-12');
INSERT INTO project_assignments (project_name, start_date) VALUES ('Employee Benefits', '2023-07-01');
INSERT INTO companies (name, industry, established_date) VALUES ('Media House', 'Entertainment', '2017-09-18');
INSERT INTO departments (dept_name, floor_number) VALUES ('Production', 6);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Grace', 'Taylor', 'grace.t@example.com', '2020-02-28');
INSERT INTO project_assignments (project_name, start_date) VALUES ('Feature Film', '2023-08-15');
INSERT INTO companies (name, industry, established_date) VALUES ('Edu Tech', 'Education', '2019-03-05');
INSERT INTO departments (dept_name, floor_number) VALUES ('Curriculum', 2);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Hank', 'Anderson', 'hank.a@example.com', '2022-09-01');
INSERT INTO project_assignments (project_name, start_date) VALUES ('E-Learning Module', '2023-09-10');
INSERT INTO companies (name, industry, established_date) VALUES ('Construction Ltd', 'Infrastructure', '2008-05-20');
INSERT INTO departments (dept_name, floor_number) VALUES ('Planning', 3);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Ivy', 'Thomas', 'ivy.t@example.com', '2017-04-25');
INSERT INTO project_assignments (project_name, start_date) VALUES ('Bridge Repair', '2023-10-05')