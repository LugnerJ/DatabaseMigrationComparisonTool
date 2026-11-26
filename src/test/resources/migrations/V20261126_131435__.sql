DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_meta;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE company_meta (
    config_id INT PRIMARY KEY,
    company_name VARCHAR(255),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    salary_grade INT
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    priority_level INT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    task_description TEXT,
    due_date DATE,
    status VARCHAR(20),
    assigned_to INT REFERENCES employees(emp_id)
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON company_meta TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN residential_address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN server_url TEXT;
ALTER TABLE projects ADD COLUMN repo_link TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN security_level INT;
ALTER TABLE projects ADD COLUMN confidentiality_agreement BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE company_meta ADD COLUMN region_code VARCHAR(5);
ALTER TABLE company_meta ADD COLUMN primary_currency VARCHAR(3);
ALTER TABLE company_meta ADD COLUMN total_employees INT;
ALTER TABLE company_meta ADD COLUMN annual_revenue NUMERIC(20, 2);
ALTER TABLE company_meta ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN hq_address TEXT;
ALTER TABLE company_meta ADD COLUMN website_url TEXT;
ALTER TABLE company_meta ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE company_meta ADD COLUMN legal_entity_type VARCHAR(50);
ALTER TABLE company_meta ADD COLUMN registration_number VARCHAR(50);
INSERT INTO company_meta (config_id, company_name, established_date, tax_id) VALUES (1, 'Global Corp', '2000-01-01', 'TX-998877');
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Engineering', 500000.00, 'US-NY');
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Sales', 250000.00, 'US-CA');
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Marketing', 150000.00, 'UK-LDN');
INSERT INTO departments (dept_name, budget, location_code) VALUES ('HR', 100000.00, 'DE-BER');
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Legal', 300000.00, 'US-DC');
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-05-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-07-01', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Bob', 'White', 'bob.white@corp.com', '2022-01-10', 4);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Charlie', 'Black', 'charlie.black@corp.com', '2023-11-20', 5);
INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_level) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_level) VALUES ('Sales Portal', '2024-02-01', '2024-08-01', 2, 2);
INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_level) VALUES ('Brand Refresh', '2024-03-01', '2024-06-01', 3, 3);
INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_level) VALUES ('Compliance Audit', '2024-04-01', '2025-01-01', 5, 1);
INSERT INTO projects (proj_name, start_date, end_date, manager_id, priority_level) VALUES ('Training Program', '2024-05-01', '2024-12-01', 4, 4);