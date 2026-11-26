DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS vendor_contracts;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INT REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    priority_level INT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_date DATE
);
CREATE TABLE company_assets (
    asset_id INT PRIMARY KEY,
    asset_tag VARCHAR(50),
    asset_type VARCHAR(50),
    purchase_date DATE,
    assigned_to_emp INT REFERENCES employees(emp_id)
);
CREATE TABLE vendor_contracts (
    contract_id INT PRIMARY KEY,
    vendor_name VARCHAR(255),
    contract_start DATE,
    contract_end DATE,
    total_value INT,
    is_active BOOLEAN
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON office_locations TO manager_user;
GRANT SELECT ON company_assets TO manager_user;
GRANT SELECT ON vendor_contracts TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE project_tasks ADD COLUMN severity_level INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN code_review_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_level INT;
ALTER TABLE departments ADD COLUMN secretary_id INT;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(15);
ALTER TABLE departments ADD COLUMN coffee_machine_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN parking_capacity INT;
ALTER TABLE office_locations ADD COLUMN building_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN has_gym BOOLEAN;
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN model_number VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE company_assets ADD COLUMN maintenance_date DATE;
ALTER TABLE company_assets ADD COLUMN current_value INT;
ALTER TABLE company_assets ADD COLUMN is_shipped BOOLEAN;
ALTER TABLE vendor_contracts ADD COLUMN renewal_date DATE;
ALTER TABLE vendor_contracts ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE vendor_contracts ADD COLUMN support_phone_number VARCHAR(20);
ALTER TABLE vendor_contracts ADD COLUMN sla_level INT;
ALTER TABLE vendor_contracts ADD COLUMN payment_terms VARCHAR(100);
ALTER TABLE vendor_contracts ADD COLUMN auto_renew BOOLEAN;
ALTER TABLE vendor_contracts ADD COLUMN notes TEXT