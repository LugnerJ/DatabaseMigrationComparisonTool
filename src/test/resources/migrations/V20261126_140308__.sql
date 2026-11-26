DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    cost_center_code VARCHAR(50),
    department_head_email VARCHAR(255)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    date_of_birth DATE,
    years_of_experience INT,
    is_full_time BOOLEAN DEFAULT TRUE,
    office_floor INT,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20),
    preferred_language VARCHAR(10)
);
CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    base_salary NUMERIC(15, 2),
    bonus_amount NUMERIC(15, 2),
    currency VARCHAR(3),
    last_review_date DATE,
    tax_bracket_id INT,
    is_tax_exempt BOOLEAN DEFAULT FALSE,
    effective_date DATE,
    retirement_contribution_rate NUMERIC(5, 4)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(50),
    allocated_hours_per_week INT,
    priority_level VARCHAR(20),
    client_name VARCHAR(255),
    status_code VARCHAR(10)
);
CREATE ROLE analyst_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT analyst_role TO intern_user;
INSERT INTO departments (name, location, budget, cost_center_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, cost_center_code) VALUES ('Human Resources', 'Building B', 150000.00, 'HR-002');
INSERT INTO departments (name, location, budget, cost_center_code) VALUES ('Marketing', 'Building C', 250000.00, 'MKT-003');
INSERT INTO departments (name, location, budget, cost_center_code) VALUES ('Sales', 'Building D', 300000.00, 'SLS-004');
INSERT INTO departments (name, location, budget, cost_center_code) VALUES ('Legal', 'Building A', 200000.00, 'LGL-005');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Bob', 'Johnson', 'bob@example.com', '2021-03-22', 1, 'Junior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2019-06-10', 2, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Diana', 'Prince', 'diana@example.com', '2022-09-01', 3, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Evan', 'Wright', 'evan@example.com', '2023-02-15', 4, 'Sales Associate');
INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, currency, effective_date) VALUES (1, 120000.00, 10000.00, 'USD', '2023-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, currency, effective_date) VALUES (2, 85000.00, 5000.00, 'USD', '2023-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, currency, effective_date) VALUES (3, 75000.00, 2000.00, 'USD', '2023-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, currency, effective_date) VALUES (4, 95000.00, 8000.00, 'USD', '2023-01-01');
INSERT INTO employee_salaries (employee_id, base_salary, bonus_amount, currency, effective_date) VALUES (5, 60000.00, 1000.00, 'USD', '2023-01-01');
INSERT INTO project_assignments (employee_id, project_name, start_date, is_lead, project_category, allocated_hours_per_week) VALUES (1, 'Cloud Migration', '2023-01-10', TRUE, 'Infrastructure', 40);
INSERT INTO project_assignments (employee_id, project_name, start_date, is_lead, project_category, allocated_hours_per_week) VALUES (2, 'Cloud Migration', '2023-01-10', FALSE, 'Infrastructure', 40);
INSERT INTO project_assignments (employee_id, project_name, start_date, is_lead, project_category, allocated_hours_per_week) VALUES (4, 'Q3 Campaign', '2023-04-01', TRUE, 'Marketing', 30);
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase_number INT;
UPDATE departments SET internal_notes = 'High priority' WHERE department_id = 1;
UPDATE employees SET blood_type = 'A+' WHERE employee_id = 1;
UPDATE employees SET blood_type = 'O-' WHERE employee_id = 2;
UPDATE employees SET blood_type = 'B+' WHERE employee_id = 3;
UPDATE employees SET blood_type = 'AB+' WHERE employee_id = 4;
UPDATE employees SET blood_type = 'A-' WHERE employee_id = 5;
UPDATE project_assignments SET phase_number = 1 WHERE assignment_id = 1;
UPDATE project_assignments SET phase_number = 1 WHERE assignment_id = 2;
UPDATE project_assignments SET phase_number = 2 WHERE assignment_id = 3;
ALTER TABLE departments ADD COLUMN annual_review_deadline DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN residential_address TEXT;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employee_salaries ADD COLUMN pay_frequency VARCHAR(20);
UPDATE employee_salaries SET pay_frequency = 'Monthly' WHERE salary_id IN (1,2,3,4,5);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN client_contact_person VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN feedback_score NUMERIC(3, 1);
UPDATE project_assignments SET feedback_score = 9.5 WHERE assignment_id = 1;
UPDATE project_assignments SET feedback_score = 8.2 WHERE assignment_id = 2;
UPDATE project_assignments SET feedback_score = 9.0 WHERE assignment_id = 3;
ALTER TABLE employees ADD COLUMN current_manager_id INT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_salaries ADD COLUMN currency_code_iso VARCHAR(3);
ALTER TABLE employee_salaries ADD COLUMN payment_method VARCHAR(20);
UPDATE employee_salaries SET payment_method = 'Direct Deposit' WHERE salary_id IN (1,2,3,4,5);
ALTER TABLE departments ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN highest_education_degree VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE project_assignments SET budget_estimate = 50000.00 WHERE assignment_id = 1;
UPDATE project_assignments SET budget_estimate = 25000.00 WHERE assignment_id = 2;
UPDATE project_assignments SET budget_estimate = 75000.00 WHERE assignment_id = 3;
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employee_salaries ADD COLUMN allowance_monthly NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN technology_stack TEXT;
UPDATE employees SET primary_skill = 'Java' WHERE employee_id = 1;
UPDATE employees SET primary_skill = 'Python' WHERE employee_id = 2;
UPDATE employees SET primary_skill = 'Recruiting' WHERE employee_id = 3;
UPDATE employees SET primary_skill = 'SEO' WHERE employee_id = 4;
UPDATE employees SET primary_skill = 'CRM' WHERE employee_id = 5;
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN weekly_standard_hours INT;
ALTER TABLE employee_salaries ADD COLUMN tax_file_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INT;
UPDATE project_assignments SET risk_assessment_score = 2 WHERE assignment_id = 1;
UPDATE project_assignments SET risk_assessment_score = 3 WHERE assignment_id = 2;
UPDATE project_assignments SET risk_assessment_score = 1 WHERE assignment_id = 3;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN shift_start_time TIME;
ALTER TABLE employees ADD COLUMN shift_end_time TIME;
ALTER TABLE project_assignments ADD COLUMN reporting_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employee_salaries ADD COLUMN last_adjustment_reason VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(255);
UPDATE project_assignments SET stakeholder_email = 'stakeholder@client.com' WHERE assignment_id = 1;
UPDATE project_assignments SET stakeholder_email = 'manager@client.com' WHERE assignment_id = 2;
UPDATE project_assignments SET stakeholder_email = 'ceo@client.com' WHERE assignment_id = 3;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE employee_salaries ADD COLUMN pension_fund_account VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_access_level INT;
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employee_salaries ADD COLUMN overtime_rate_multiplier NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN task_list_id INT;
ALTER TABLE departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_salaries ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_web_page VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_address TEXT;
ALTER TABLE employee_salaries ADD COLUMN life_insurance_coverage NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN DEFAULT TRUE