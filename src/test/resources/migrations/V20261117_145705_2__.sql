DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_salaries;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS auditor;
CREATE TABLE company_meta (
    id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    founded_date DATE DEFAULT CURRENT_DATE,
    headquarters_address TEXT,
    tax_identifier TEXT UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    registration_number INTEGER,
    total_capital NUMERIC(15, 2),
    industry_sector TEXT
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    floor_number INTEGER,
    building_code TEXT,
    budget_allocation NUMERIC(12, 2),
    contact_email TEXT,
    operational_status TEXT,
    last_audit_date DATE,
    department_head_id INTEGER
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email_address TEXT UNIQUE,
    hire_date DATE,
    job_title TEXT,
    is_full_time BOOLEAN,
    years_of_experience INTEGER,
    department_id INTEGER REFERENCES departments(dept_id),
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    project_title TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    estimated_cost NUMERIC(12, 2),
    completion_percentage INTEGER,
    project_manager_id INTEGER REFERENCES employees(emp_id),
    status_code TEXT
);
CREATE TABLE employee_salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    base_salary NUMERIC(12, 2),
    bonus_amount NUMERIC(12, 2),
    tax_withheld NUMERIC(12, 2),
    pay_period_start DATE,
    pay_period_end DATE,
    payment_method TEXT,
    account_number TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_assigned TEXT,
    hours_allocated NUMERIC(5, 2),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_salaries TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_manager;
GRANT SELECT ON employees TO auditor;
GRANT SELECT ON employee_salaries TO auditor;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON projects TO auditor;
GRANT SELECT ON project_assignments TO auditor;
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN social_security_number TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN primary_language TEXT;
ALTER TABLE employees ADD COLUMN secondary_language TEXT;
ALTER TABLE employees ADD COLUMN office_phone_extension TEXT;
ALTER TABLE employees ADD COLUMN desk_location_coordinates TEXT;
ALTER TABLE employees ADD COLUMN clearance_level TEXT;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN client_company_name TEXT;
ALTER TABLE projects ADD COLUMN contract_reference_number TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN required_skill_set TEXT;
ALTER TABLE projects ADD COLUMN internal_project_code TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN tech_stack_description TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE company_meta ADD COLUMN region_code TEXT;
ALTER TABLE company_meta ADD COLUMN primary_stock_exchange TEXT;
ALTER TABLE company_meta ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE company_meta ADD COLUMN sustainability_rating TEXT;
ALTER TABLE company_meta ADD COLUMN board_members_count INTEGER;
ALTER TABLE company_meta ADD COLUMN total_patents_held INTEGER;
ALTER TABLE company_meta ADD COLUMN diversity_index_score NUMERIC(4, 2);
ALTER TABLE company_meta ADD COLUMN research_investment_ratio NUMERIC(5, 4);
ALTER TABLE company_meta ADD COLUMN digital_transformation_stage TEXT;
ALTER TABLE company_meta ADD COLUMN compliance_certification_code TEXT;
INSERT INTO departments (dept_name, floor_number, building_code, budget_allocation) VALUES ('Engineering', 1, 'A', 500000.00);
INSERT INTO departments (dept_name, floor_number, building_code, budget_allocation) VALUES ('Human Resources', 2, 'B', 150000.00);
INSERT INTO departments (dept_name, floor_number, building_code, budget_allocation) VALUES ('Finance', 3, 'C', 300000.00);
INSERT INTO employees (first_name, last_name, email_address, job_title, department_id) VALUES ('John', 'Doe', 'john.doe@company.com', 'Senior Engineer', 1);
INSERT INTO employees (first_name, last_name, email_address, job_title, department_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 'HR Lead', 2);
INSERT INTO projects (project_title, priority_level, status_code) VALUES ('System Migration', 1, 'IN_PROGRESS');
INSERT INTO projects (project_title, priority_level, status_code) VALUES ('Security Upgrade', 2, 'PLANNED');
INSERT INTO employee_salaries (emp_id, base_salary, bonus_amount) VALUES (1, 95000.00, 5000.00);
INSERT INTO employee_salaries (emp_id, base_salary, bonus_amount) VALUES (2, 85000.00, 3000.00);
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (1, 1, 'Lead Developer', 40.00);
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (1, 2, 'Security Consultant', 10.00);