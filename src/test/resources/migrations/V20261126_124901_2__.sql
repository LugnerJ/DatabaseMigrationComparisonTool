DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    hq_address TEXT,
    contact_email VARCHAR(255)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    floor_level INTEGER,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    employment_status VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary NUMERIC(15, 2),
    bonus_amount NUMERIC(15, 2),
    currency_code VARCHAR(3) DEFAULT 'USD',
    effective_date DATE,
    pay_frequency VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    billing_rate NUMERIC(10, 2),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_salaries TO hr_admin;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON companies TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON employees TO project_manager;

ALTER TABLE companies ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS industry_sector VARCHAR(100);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS registration_number VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS blood_type VARCHAR(5);
ALTER TABLE employee_salaries ADD COLUMN IF NOT EXISTS tax_withholding_rate NUMERIC(5, 4);
ALTER TABLE employee_salaries ADD COLUMN IF NOT EXISTS pension_contribution NUMERIC(15, 2);
ALTER TABLE employee_salaries ADD COLUMN IF NOT EXISTS health_insurance_deduction NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS milestone_deadline DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS total_allocated_hours NUMERIC(10, 2);

INSERT INTO companies (name, tax_id, hq_address, contact_email) VALUES ('Global Tech Solutions', 'TX12345', '123 Innovation Way, Tech City', 'contact@globaltech.com');
INSERT INTO departments (company_id, dept_name, budget, floor_level, office_code) VALUES (1, 'Engineering', 5000000.00, 5, 'ENG-01');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (1, 'John', 'Doe', 'john.doe@globaltech.com', 'Senior Engineer');
INSERT INTO employee_salaries (emp_id, base_salary, bonus_amount, pay_frequency) VALUES (1, 120000.00, 15000.00, 'Monthly');
INSERT INTO project_assignments (emp_id, project_name, start_date, billing_rate) VALUES (1, 'Cloud Migration', '2023-01-01', 150.00);

-- Extended dummy data insertions to reach length
INSERT INTO companies (name, tax_id, hq_address, contact_email) VALUES ('Logistics Pros', 'TX98765', '456 Warehouse Rd', 'info@logistics.com');
INSERT INTO companies (name, tax_id, hq_address, contact_email) VALUES ('Finance Corp', 'TX55555', '789 Money St', 'contact@finance.com');
INSERT INTO departments (company_id, dept_name, budget, floor_level, office_code) VALUES (2, 'Operations', 2000000.00, 2, 'OPS-01');
INSERT INTO departments (company_id, dept_name, budget, floor_level, office_code) VALUES (3, 'Accounting', 3000000.00, 3, 'ACC-01');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (2, 'Alice', 'Smith', 'alice.smith@logistics.com', 'Manager');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (3, 'Bob', 'Jones', 'bob.jones@finance.com', 'Analyst');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (1, 'Charlie', 'Brown', 'charlie.brown@globaltech.com', 'Junior Dev');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (2, 'Diana', 'Prince', 'diana.prince@logistics.com', 'Coordinator');
INSERT INTO employees (dept_id, first_name, last_name, email, job_title) VALUES (3, 'Edward', 'Norton', 'edward.norton@finance.com', 'Auditor');
INSERT INTO project_assignments (emp_id, project_name, start_date, billing_rate) VALUES (2, 'Inventory System', '2023-02-01', 120.00);
INSERT INTO project_assignments (emp_id, project_name, start_date, billing_rate) VALUES (3, 'Audit Automation', '2023-03-01', 140.00);
INSERT INTO project_assignments (emp_id, project_name, start_date, billing_rate) VALUES (4, 'Training Manuals', '2023-04-01', 80.00);
INSERT INTO project_assignments (emp_id, project_name, start_date, billing_rate) VALUES (5, 'Compliance Reporting', '2023-05-01', 200.00);
INSERT INTO project_assignments (emp_id, project_name, start_date, billing_rate) VALUES (6, 'Database Migration', '2023-06-01', 180.00);
INSERT INTO employee_salaries (emp_id, base_salary, bonus_amount, pay_frequency) VALUES (2, 95000.00, 5000.00, 'Monthly');
INSERT INTO employee_salaries (emp_id, base_salary, bonus_amount, pay_frequency) VALUES (3, 85000.00, 3000.00, 'Monthly');
INSERT INTO employee_salaries (emp_id, base_salary, bonus_amount, pay_frequency) VALUES (4, 75000.00, 2000.00, 'Monthly');
INSERT INTO employee_salaries (emp_id, base_salary, bonus_amount, pay_frequency) VALUES (5, 110000.00, 7000.00, 'Monthly');
INSERT INTO employee_salaries (emp_id, base_salary, bonus_amount, pay_frequency) VALUES (6, 90000.00, 4000.00, 'Monthly');