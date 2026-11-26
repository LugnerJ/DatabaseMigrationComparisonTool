DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_audit;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS service_contracts;
DROP TABLE IF EXISTS vendor_relations;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    head_of_dept VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employee_profiles(emp_id),
    priority_level INTEGER,
    status_code VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    deadline TIMESTAMP,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE users_audit (
    audit_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_performed VARCHAR(255),
    timestamp_event TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(200),
    purchase_date DATE,
    depreciation_rate FLOAT,
    current_value NUMERIC(15, 2),
    asset_type VARCHAR(50)
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    asset_id INTEGER REFERENCES company_assets(asset_id),
    log_entry TEXT,
    staff_id INTEGER REFERENCES employee_profiles(emp_id)
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    contact_email VARCHAR(255),
    phone_number VARCHAR(20),
    region_code VARCHAR(10)
);

CREATE TABLE service_contracts (
    contract_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES client_contacts(contact_id),
    start_date DATE,
    end_date DATE,
    contract_value NUMERIC(15, 2),
    contract_type VARCHAR(50)
);

CREATE TABLE vendor_relations (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contract_start DATE,
    rating INTEGER,
    is_preferred BOOLEAN
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO departments (dept_name, dept_code, head_of_dept) VALUES ('Engineering', 'ENG', 'John Doe');
INSERT INTO departments (dept_name, dept_code, head_of_dept) VALUES ('Human Resources', 'HR', 'Jane Smith');
INSERT INTO departments (dept_name, dept_code, head_of_dept) VALUES ('Marketing', 'MKT', 'Bob Brown');
INSERT INTO departments (dept_name, dept_code, head_of_dept) VALUES ('Sales', 'SLS', 'Alice Green');
INSERT INTO departments (dept_name, dept_code, head_of_dept) VALUES ('Finance', 'FIN', 'Charlie White');

INSERT INTO employee_profiles (first_name, last_name, email, dept_id) VALUES ('Alice', 'Johnson', 'alice@company.com', 1);
INSERT INTO employee_profiles (first_name, last_name, email, dept_id) VALUES ('Bob', 'Miller', 'bob@company.com', 2);
INSERT INTO employee_profiles (first_name, last_name, email, dept_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', 3);

INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Migration Alpha', 1, 'ACTIVE');
INSERT INTO projects (project_name, priority_level, status_code) VALUES ('Data Cleanup', 2, 'PENDING');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage FLOAT;
ALTER TABLE employee_profiles ADD COLUMN internal_phone_extension INTEGER;
ALTER TABLE service_contracts ADD COLUMN renewal_date DATE;
ALTER TABLE client_contacts ADD COLUMN notes TEXT;
ALTER TABLE vendor_relations ADD COLUMN address TEXT;
ALTER TABLE company_assets ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE users_audit ADD COLUMN user_id INTEGER;
ALTER TABLE inventory_logs ADD COLUMN location_tag VARCHAR(50);