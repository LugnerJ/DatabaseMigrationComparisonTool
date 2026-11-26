DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS regions;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS supply_inventory;
DROP TABLE IF EXISTS vendor_contracts;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS internal_metrics;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS system_manager_user;

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    region_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE office_locations (
    office_id SERIAL PRIMARY KEY,
    office_name VARCHAR(100),
    region_id INT REFERENCES regions(region_id),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_id INT REFERENCES office_locations(office_id),
    manager_name VARCHAR(100),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(150) UNIQUE,
    hire_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    job_title VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INT DEFAULT 1,
    status_code VARCHAR(20)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(50),
    row_id INT
);

CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    fiscal_year INT,
    allocated_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2),
    remaining_amount NUMERIC(15, 2)
);

CREATE TABLE supply_inventory (
    supply_id SERIAL PRIMARY KEY,
    item_name VARCHAR(150),
    quantity_in_stock INT,
    reorder_threshold INT,
    supplier_id INT
);

CREATE TABLE vendor_contracts (
    contract_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    contract_value NUMERIC(15, 2),
    is_signed BOOLEAN
);

CREATE TABLE product_catalog (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50),
    product_name VARCHAR(255),
    unit_price NUMERIC(12, 2),
    stock_count INT
);

CREATE TABLE internal_metrics (
    metric_id SERIAL PRIMARY KEY,
    metric_name VARCHAR(100),
    metric_value FLOAT,
    recording_date DATE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO system_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO system_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_budgets TO system_manager_user;
GRANT SELECT ON product_catalog TO data_analyst_user;
GRANT SELECT ON supply_inventory TO data_analyst_user;
GRANT SELECT ON audit_logs TO system_manager_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN ssn_masked VARCHAR(15);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN latitude FLOAT;
ALTER TABLE office_locations ADD COLUMN longitude FLOAT;
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE product_catalog ADD COLUMN weight_kg FLOAT;
ALTER TABLE product_catalog ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE product_catalog ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE product_catalog ADD COLUMN storage_zone VARCHAR(10);
ALTER TABLE product_catalog ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE vendor_contracts ADD COLUMN renewal_date DATE;
ALTER TABLE vendor_contracts ADD COLUMN legal_contact VARCHAR(100);
ALTER TABLE vendor_contracts ADD COLUMN compliance_rating INT;
ALTER TABLE vendor_contracts ADD COLUMN penalty_clause_active BOOLEAN;
ALTER TABLE vendor_contracts ADD COLUMN service_level_agreement TEXT;
ALTER TABLE supply_inventory ADD COLUMN last_audit_date DATE;
ALTER TABLE supply_inventory ADD COLUMN storage_location VARCHAR(50);
ALTER TABLE supply_inventory ADD COLUMN unit_of_measure VARCHAR(20);
ALTER TABLE supply_inventory ADD COLUMN shelf_life_days INT;
ALTER TABLE supply_inventory ADD COLUMN vendor_contact_email VARCHAR(150);
ALTER TABLE internal_metrics ADD COLUMN category VARCHAR(50);
ALTER TABLE internal_metrics ADD COLUMN source_system VARCHAR(50);
ALTER TABLE internal_metrics ADD COLUMN confidence_score FLOAT;
ALTER TABLE internal_metrics ADD COLUMN is_public BOOLEAN;
ALTER TABLE internal_metrics ADD COLUMN data_owner VARCHAR(50);
ALTER TABLE regions ADD COLUMN continent VARCHAR(50);
ALTER TABLE regions ADD COLUMN climate_type VARCHAR(50);
ALTER TABLE regions ADD COLUMN time_offset_hours INT;
ALTER TABLE regions ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE regions ADD COLUMN administrative_head VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_tracker TEXT;
ALTER TABLE project_assignments ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INT;
ALTER TABLE audit_logs ADD COLUMN query_text TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN access_level VARCHAR(20);