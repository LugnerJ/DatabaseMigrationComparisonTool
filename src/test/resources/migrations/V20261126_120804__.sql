DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS vendor_contracts;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP USER IF EXISTS alice_db;
DROP USER IF EXISTS bob_db;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type TEXT,
    table_name TEXT,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username TEXT
);
CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name TEXT,
    asset_type TEXT,
    purchase_cost INTEGER,
    depreciation_rate NUMERIC(4, 2)
);
CREATE TABLE vendor_contracts (
    contract_id SERIAL PRIMARY KEY,
    vendor_name TEXT,
    signed_date DATE,
    expiry_date DATE,
    contract_value INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER alice_db WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_db WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice_db;
GRANT analyst_role TO bob_db;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON audit_logs TO analyst_role;
GRANT SELECT ON company_assets TO analyst_role;
GRANT SELECT ON vendor_contracts TO analyst_role;
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE projects ADD COLUMN project_code TEXT;
ALTER TABLE company_assets ADD COLUMN maintenance_schedule_months INTEGER;
ALTER TABLE company_assets ADD COLUMN current_location_room TEXT;
ALTER TABLE company_assets ADD COLUMN insurance_provider TEXT;
ALTER TABLE company_assets ADD COLUMN operational_status TEXT;
ALTER TABLE company_assets ADD COLUMN last_serviced_date DATE;
ALTER TABLE vendor_contracts ADD COLUMN renewal_option BOOLEAN;
ALTER TABLE vendor_contracts ADD COLUMN support_level TEXT;
ALTER TABLE vendor_contracts ADD COLUMN contact_person_email TEXT;
ALTER TABLE vendor_contracts ADD COLUMN internal_approval_ref TEXT;
ALTER TABLE vendor_contracts ADD COLUMN compliance_status TEXT;
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 5000000);
INSERT INTO departments (dept_name, budget) VALUES ('Human Resources', 1000000);
INSERT INTO departments (dept_name, budget) VALUES ('Finance', 2500000);
INSERT INTO departments (dept_name, budget) VALUES ('Marketing', 1500000);
INSERT INTO departments (dept_name, budget) VALUES ('Logistics', 3000000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'j.smith@company.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'a.brown@company.com', 75000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'White', 'b.white@company.com', 65000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Green', 'c.green@company.com', 55000);
INSERT INTO projects (project_name, status) VALUES ('Cloud Migration', 'In Progress');
INSERT INTO projects (project_name, status) VALUES ('Security Audit', 'Planned');
INSERT INTO projects (project_name, status) VALUES ('ERP Implementation', 'Completed');
INSERT INTO projects (project_name, status) VALUES ('Office Expansion', 'On Hold');
INSERT INTO projects (project_name, status) VALUES ('Annual Budget Review', 'Active');
INSERT INTO company_assets (asset_name, asset_type, purchase_cost) VALUES ('Server Rack A', 'Hardware', 25000);
INSERT INTO company_assets (asset_name, asset_type, purchase_cost) VALUES ('Workstation Pro', 'Hardware', 1500);
INSERT INTO company_assets (asset_name, asset_type, purchase_cost) VALUES ('Projector X', 'Peripheral', 800);
INSERT INTO company_assets (asset_name, asset_type, purchase_cost) VALUES ('Laptop B', 'Hardware', 2000);
INSERT INTO company_assets (asset_name, asset_type, purchase_cost) VALUES ('Monitor Ultra', 'Peripheral', 600);
INSERT INTO vendor_contracts (vendor_name, contract_value) VALUES ('AWS Cloud', 150000);
INSERT INTO vendor_contracts (vendor_name, contract_value) VALUES ('Microsoft License', 80000);
INSERT INTO vendor_contracts (vendor_name, contract_value) VALUES ('Office Supply Co', 5000);
INSERT INTO vendor_contracts (vendor_name, contract_value) VALUES ('Security Solutions', 25000);
INSERT INTO vendor_contracts (vendor_name, contract_value) VALUES ('Catering Services', 12000);