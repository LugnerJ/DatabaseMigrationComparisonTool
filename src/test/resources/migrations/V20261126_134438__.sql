DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS report_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    founded_year INTEGER,
    hq_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE,
    description TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    manager_name VARCHAR(100),
    office_floor INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE companies TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO admin_user;
GRANT SELECT ON TABLE companies TO report_user;
GRANT SELECT ON TABLE departments TO report_user;
GRANT SELECT ON TABLE employees TO report_user;
GRANT SELECT ON TABLE project_assignments TO report_user;

INSERT INTO companies (name, founded_year, hq_location, description) VALUES ('Tech Corp', 2010, 'New York', 'Leading technology solutions provider');
INSERT INTO departments (company_id, dept_name, budget, manager_name) VALUES (1, 'Engineering', 500000.00, 'Alice Smith');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@techcorp.com', 85000, 'Senior Developer');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, priority_level) VALUES (1, 'Cloud Migration', 120, '2023-01-01', 1);

ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN employee_count INTEGER;
ALTER TABLE companies ADD COLUMN sector VARCHAR(100);
ALTER TABLE companies ADD COLUMN country VARCHAR(50);
ALTER TABLE companies ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN has_remote_workers BOOLEAN;
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN tech_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;

INSERT INTO companies (name, founded_year, hq_location, description, website_url, contact_email, employee_count, sector, country, region) VALUES ('Data Solutions', 2015, 'London', 'Big data analytics', 'https://data.com', 'info@data.com', 50, 'Software', 'UK', 'Europe');
INSERT INTO departments (company_id, dept_name, budget, manager_name, internal_code, office_building, has_remote_workers, meeting_room_count) VALUES (2, 'Analytics', 250000.00, 'Bob Jones', 'DS-01', 'Tower A', TRUE, 5);
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title, phone_number, address, date_of_birth, emergency_contact, linkedin_profile) VALUES (2, 'Jane', 'Roe', 'jane.roe@data.com', 92000, 'Data Scientist', '555-0199', '123 Baker St', '1990-05-15', 'Mark Roe', 'linkedin.com/in/jane');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, priority_level, milestone_count, budget_estimate, status, tech_stack, feedback_score) VALUES (2, 'AI Model', 200, '2023-06-01', 2, 4, 15000, 'In Progress', 'Python, SQL', 9);

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE project_assignments ALTER COLUMN project_name TYPE TEXT;
ALTER TABLE companies ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(200);
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(200);
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(200);

ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN languages_spoken VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN team_capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_hybrid BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN owner_id INTEGER;

INSERT INTO companies (name, founded_year, hq_location, description, sector, country) VALUES ('Global Trade', 2005, 'Tokyo', 'International logistics', 'Logistics', 'Japan');
INSERT INTO departments (company_id, dept_name, budget, manager_name, internal_code, is_active, timezone, primary_language) VALUES (3, 'Logistics', 1000000.00, 'Ken Tanaka', 'LT-01', TRUE, 'JST', 'Japanese');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title, education_level, languages_spoken) VALUES (3, 'Hiro', 'Sato', 'hiro.sato@trade.jp', 75000, 'Coordinator', 'Masters', 'Japanese, English');
INSERT INTO project_assignments (emp_id, project_name, hours_allocated, start_date, priority_level, phase, client_name, risk_assessment_score) VALUES (3, 'Sea Freight', 500, '2023-10-01', 1, 'Planning', 'ShipCo', 3);

ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE companies ADD COLUMN stock_ticker VARCHAR(10);
ALTER TABLE companies ADD COLUMN revenue_last_year NUMERIC(20, 2);
ALTER TABLE companies ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE companies ADD COLUMN board_members_count INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN external_partner VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_internal BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_lead_emp_id INTEGER;