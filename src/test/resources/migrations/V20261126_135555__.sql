DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_budget_details;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    category_code VARCHAR(50),
    description TEXT,
    priority_level INTEGER,
    last_updated TIMESTAMP
);
CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    metadata_id INTEGER REFERENCES project_metadata(metadata_id),
    title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_budget_details (
    budget_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    allocated_funds NUMERIC(15, 2),
    actual_spent NUMERIC(15, 2),
    fiscal_year INTEGER
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    acquisition_date DATE
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_metadata TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_details TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_budget_details TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_resources TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO project_manager_user;
GRANT SELECT ON TABLE departments TO data_analyst_user;
GRANT SELECT ON TABLE employees TO data_analyst_user;
GRANT SELECT ON TABLE project_metadata TO data_analyst_user;
GRANT SELECT ON TABLE project_details TO data_analyst_user;
GRANT SELECT ON TABLE project_budget_details TO data_analyst_user;
GRANT SELECT ON TABLE department_resources TO data_analyst_user;
GRANT SELECT ON TABLE employee_tasks TO data_analyst_user;
GRANT SELECT ON TABLE project_assignments TO data_analyst_user;
GRANT SELECT ON TABLE audit_logs TO data_analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE project_metadata ADD COLUMN internal_note TEXT;
ALTER TABLE project_metadata ADD COLUMN classification VARCHAR(50);
ALTER TABLE project_details ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_details ADD COLUMN owner_id INTEGER;
ALTER TABLE project_budget_details ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_budget_details ADD COLUMN variance_amount NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN depreciation_rate NUMERIC(5, 2);
ALTER TABLE employee_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN project_role_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);