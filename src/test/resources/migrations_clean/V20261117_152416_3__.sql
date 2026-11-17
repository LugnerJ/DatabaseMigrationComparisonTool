DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS supplier_contracts;
DROP TABLE IF EXISTS system_access_logs;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INT,
    last_review_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INT REFERENCES employee_profiles(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT,
    budget_allocated NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employee_profiles(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    notes TEXT
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    user_identifier VARCHAR(255),
    change_details TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE client_contacts (
    id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    contact_person VARCHAR(255),
    phone_number VARCHAR(20),
    email_address VARCHAR(255),
    region VARCHAR(100),
    is_preferred BOOLEAN DEFAULT FALSE
);

CREATE TABLE inventory_items (
    id SERIAL PRIMARY KEY,
    sku_code VARCHAR(100) UNIQUE,
    product_name VARCHAR(255),
    stock_quantity INT,
    unit_price NUMERIC(15, 2),
    warehouse_zone VARCHAR(50),
    reorder_threshold INT
);

CREATE TABLE supplier_contracts (
    id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255),
    contract_start DATE,
    contract_end DATE,
    is_active BOOLEAN,
    terms_details TEXT,
    renewal_date DATE
);

CREATE TABLE system_access_logs (
    id SERIAL PRIMARY KEY,
    session_id UUID,
    access_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_successful BOOLEAN,
    error_code INT
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON client_contacts TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON client_contacts TO manager_user;
GRANT SELECT, INSERT, UPDATE ON inventory_items TO manager_user;
GRANT SELECT, INSERT, UPDATE ON supplier_contracts TO manager_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN personal_tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE inventory_items ADD COLUMN last_audit_date DATE;
ALTER TABLE supplier_contracts ADD COLUMN payment_terms VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE client_contacts ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE system_access_logs ADD COLUMN request_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;