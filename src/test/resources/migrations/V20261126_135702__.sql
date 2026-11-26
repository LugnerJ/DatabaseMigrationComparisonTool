DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_data;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS transaction_history;
DROP TABLE IF EXISTS access_control_roles;
DROP TABLE IF EXISTS config_settings;
DROP USER IF EXISTS service_account_user;
CREATE USER service_account_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    parent_dept_id INTEGER,
    region_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_data (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    status_code CHAR(2),
    is_active BOOLEAN DEFAULT TRUE,
    internal_notes TEXT,
    contact_phone VARCHAR(50)
);
CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_data(emp_id),
    review_date DATE,
    rating INTEGER,
    feedback_text TEXT,
    reviewer_id INTEGER,
    next_review_due DATE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_data(emp_id),
    project_code VARCHAR(50),
    allocation_percentage NUMERIC(5, 2),
    start_date DATE,
    end_date DATE,
    assigned_by_id INTEGER
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    user_identifier VARCHAR(100),
    old_value TEXT,
    new_value TEXT,
    severity_level INTEGER
);
CREATE TABLE product_inventory (
    product_id SERIAL PRIMARY KEY,
    sku_code VARCHAR(100) UNIQUE,
    product_name VARCHAR(255),
    stock_quantity INTEGER,
    unit_price NUMERIC(12, 2),
    last_restock_date DATE,
    warehouse_location VARCHAR(200)
);
CREATE TABLE client_contacts (
    client_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255),
    primary_contact_name VARCHAR(255),
    contact_email VARCHAR(255),
    tier_level INTEGER,
    contract_start_date DATE,
    contract_end_date DATE,
    billing_cycle_days INTEGER
);
CREATE TABLE transaction_history (
    tx_id SERIAL PRIMARY KEY,
    tx_reference VARCHAR(100),
    client_id INTEGER REFERENCES client_contacts(client_id),
    amount NUMERIC(15, 2),
    tx_date TIMESTAMP,
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE access_control_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50),
    permission_mask INTEGER,
    created_by VARCHAR(50),
    is_default BOOLEAN
);
CREATE TABLE config_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    env_type VARCHAR(20),
    is_encrypted BOOLEAN,
    last_modified TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON department_hierarchy TO service_account_user;
GRANT SELECT, INSERT, UPDATE ON employee_data TO service_account_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO service_account_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_account_user;
GRANT SELECT, INSERT ON system_audit_logs TO service_account_user;
GRANT SELECT, INSERT, UPDATE ON product_inventory TO service_account_user;
GRANT SELECT, INSERT ON client_contacts TO service_account_user;
GRANT SELECT ON transaction_history TO service_account_user;
GRANT SELECT ON access_control_roles TO service_account_user;
GRANT SELECT, UPDATE ON config_settings TO service_account_user;
ALTER TABLE employee_data ADD COLUMN performance_rating_avg NUMERIC(3, 2);
ALTER TABLE employee_data ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employee_data ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employee_data ADD COLUMN home_office_allowance NUMERIC(10, 2);
ALTER TABLE employee_data ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE product_inventory ADD COLUMN supplier_id INTEGER;
ALTER TABLE product_inventory ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE product_inventory ADD COLUMN requires_refrigeration BOOLEAN;
ALTER TABLE product_inventory ADD COLUMN hazard_rating INTEGER;
ALTER TABLE product_inventory ADD COLUMN tax_rate NUMERIC(4, 3);
ALTER TABLE client_contacts ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE client_contacts ADD COLUMN credit_limit NUMERIC(15, 2);
ALTER TABLE client_contacts ADD COLUMN support_level VARCHAR(50);
ALTER TABLE client_contacts ADD COLUMN preferred_currency VARCHAR(5);
ALTER TABLE client_contacts ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE transaction_history ADD COLUMN currency VARCHAR(5);
ALTER TABLE transaction_history ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE transaction_history ADD COLUMN gateway_transaction_id VARCHAR(100);
ALTER TABLE transaction_history ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE transaction_history ADD COLUMN is_flagged BOOLEAN;