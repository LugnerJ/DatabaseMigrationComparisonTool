DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS personnel_records;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS inventory_stock;
DROP TABLE IF EXISTS client_contracts;
DROP TABLE IF EXISTS vendor_relations;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS certification_registry;
DROP USER IF EXISTS audit_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER audit_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    location_code VARCHAR(10) UNIQUE NOT NULL,
    city_name VARCHAR(100),
    country_code CHAR(2),
    is_active BOOLEAN DEFAULT TRUE,
    floor_capacity INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    annual_budget NUMERIC(15, 2),
    fiscal_year INTEGER,
    manager_name VARCHAR(100),
    last_review_date DATE
);

CREATE TABLE personnel_records (
    emp_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES department_budgets(dept_id),
    status_code VARCHAR(20),
    emergency_contact VARCHAR(255),
    remote_access BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_metadata (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200),
    priority_level INTEGER,
    deadline_date DATE,
    owner_emp_id INTEGER REFERENCES personnel_records(emp_id),
    complexity_score FLOAT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES personnel_records(emp_id),
    estimated_hours FLOAT,
    actual_hours FLOAT,
    status_state VARCHAR(50)
);

CREATE TABLE employee_projects (
    rel_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES personnel_records(emp_id),
    project_id INTEGER REFERENCES project_metadata(project_id),
    role_title VARCHAR(100),
    joined_date DATE
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(100),
    action_performed TEXT,
    target_table VARCHAR(50),
    severity_rank INTEGER
);

CREATE TABLE inventory_stock (
    sku_code VARCHAR(50) PRIMARY KEY,
    product_name VARCHAR(255),
    quantity_available INTEGER,
    reorder_threshold INTEGER,
    last_supplier_id INTEGER
);

CREATE TABLE client_contracts (
    contract_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    value_total NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    terms_text TEXT
);

CREATE TABLE vendor_relations (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    service_type VARCHAR(100),
    contract_ref_id INTEGER REFERENCES client_contracts(contract_id)
);

CREATE TABLE salary_history (
    history_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES personnel_records(emp_id),
    base_salary NUMERIC(15, 2),
    effective_date DATE,
    currency_type VARCHAR(3) DEFAULT 'USD'
);

CREATE TABLE certification_registry (
    cert_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES personnel_records(emp_id),
    cert_name VARCHAR(255),
    issue_date DATE,
    expiry_date DATE,
    issuing_body VARCHAR(255)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO audit_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO audit_admin;

ALTER TABLE personnel_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE personnel_records ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE personnel_records ADD COLUMN home_address TEXT;
ALTER TABLE personnel_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE personnel_records ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE office_locations ADD COLUMN latitude FLOAT;
ALTER TABLE office_locations ADD COLUMN longitude FLOAT;
ALTER TABLE office_locations ADD COLUMN climate_zone VARCHAR(50);
ALTER TABLE department_budgets ADD COLUMN region_code VARCHAR(5);
ALTER TABLE department_budgets ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE department_budgets ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE client_contracts ADD COLUMN renewal_option BOOLEAN DEFAULT FALSE;
ALTER TABLE client_contracts ADD COLUMN legal_contact_name VARCHAR(255);
ALTER TABLE client_contracts ADD COLUMN jurisdiction_state VARCHAR(50);
ALTER TABLE inventory_stock ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE inventory_stock ADD COLUMN storage_temp_celsius FLOAT;
ALTER TABLE inventory_stock ADD COLUMN hazardous_material_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE salary_history ADD COLUMN bonus_amount NUMERIC(15, 2);
ALTER TABLE salary_history ADD COLUMN tax_deduction_rate FLOAT;
ALTER TABLE salary_history ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE certification_registry ADD COLUMN cert_level VARCHAR(50);
ALTER TABLE certification_registry ADD COLUMN verify_url TEXT;
ALTER TABLE certification_registry ADD COLUMN is_accredited BOOLEAN DEFAULT TRUE;