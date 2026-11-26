DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS client_profiles;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS application_settings;
DROP USER IF EXISTS admin_user_prod;
DROP USER IF EXISTS auditor_user_prod;
CREATE USER admin_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255),
    hire_date DATE,
    department_code VARCHAR(10),
    salary_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE client_profiles (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    contact_person VARCHAR(200),
    industry_sector VARCHAR(100),
    annual_revenue NUMERIC(20, 2),
    region_code VARCHAR(5),
    contract_start_date DATE,
    notes TEXT
);
CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku_code VARCHAR(50) UNIQUE,
    product_name VARCHAR(255),
    quantity_in_stock INTEGER,
    warehouse_location VARCHAR(100),
    reorder_threshold INTEGER,
    last_restock_date TIMESTAMP
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    milestone_description TEXT,
    target_date DATE,
    completion_status VARCHAR(50),
    assigned_manager_id INTEGER,
    priority_level INTEGER
);
CREATE TABLE financial_records (
    record_id SERIAL PRIMARY KEY,
    account_number VARCHAR(30),
    transaction_date TIMESTAMP,
    debit_amount NUMERIC(20, 2),
    credit_amount NUMERIC(20, 2),
    transaction_type VARCHAR(50),
    reference_id VARCHAR(100)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    user_identifier VARCHAR(100),
    timestamp_recorded TIMESTAMP,
    affected_table VARCHAR(100),
    raw_payload TEXT
);
CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(200),
    purchase_cost NUMERIC(20, 2),
    depreciation_rate REAL,
    maintenance_interval_days INTEGER,
    last_inspection_date DATE
);
CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    parameter_key VARCHAR(100),
    parameter_value TEXT,
    is_encrypted BOOLEAN,
    environment_scope VARCHAR(50)
);
CREATE TABLE access_logs (
    session_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    login_timestamp TIMESTAMP,
    logout_timestamp TIMESTAMP,
    remote_host VARCHAR(50)
);
CREATE TABLE application_settings (
    setting_id SERIAL PRIMARY KEY,
    setting_group VARCHAR(100),
    setting_name VARCHAR(100),
    setting_value TEXT,
    updated_at TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON employee_records TO admin_user_prod;
GRANT SELECT, INSERT, UPDATE ON client_profiles TO admin_user_prod;
GRANT SELECT, INSERT, UPDATE ON inventory_items TO admin_user_prod;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO admin_user_prod;
GRANT SELECT, INSERT, UPDATE ON financial_records TO admin_user_prod;
GRANT SELECT ON audit_logs TO auditor_user_prod;
GRANT SELECT ON access_logs TO auditor_user_prod;
GRANT SELECT ON department_assets TO auditor_user_prod;
GRANT SELECT ON system_configurations TO auditor_user_prod;
GRANT SELECT ON application_settings TO auditor_user_prod;
ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE client_profiles ADD COLUMN secondary_contact VARCHAR(200);
ALTER TABLE client_profiles ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN supplier_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN budget_allocated NUMERIC(20, 2);
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE financial_records ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE financial_records ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE audit_logs ADD COLUMN ip_address_source VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE department_assets ADD COLUMN custodian_name VARCHAR(150);
ALTER TABLE department_assets ADD COLUMN acquisition_method VARCHAR(50);
ALTER TABLE system_configurations ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE system_configurations ADD COLUMN is_readonly BOOLEAN;
ALTER TABLE access_logs ADD COLUMN user_agent_string TEXT;
ALTER TABLE access_logs ADD COLUMN session_token VARCHAR(255);
ALTER TABLE application_settings ADD COLUMN description TEXT;
ALTER TABLE application_settings ADD COLUMN version_number INTEGER;
INSERT INTO system_configurations (parameter_key, parameter_value, is_encrypted, environment_scope) VALUES ('MAX_CONN', '100', FALSE, 'PRODUCTION');
INSERT INTO system_configurations (parameter_key, parameter_value, is_encrypted, environment_scope) VALUES ('ENCRYPTION_KEY', 'SECRET_VAL_99', TRUE, 'PRODUCTION');
INSERT INTO application_settings (setting_group, setting_name, setting_value, updated_at) VALUES ('UI', 'THEME', 'DARK', CURRENT_TIMESTAMP);
INSERT INTO application_settings (setting_group, setting_name, setting_value, updated_at) VALUES ('UI', 'FONT', 'ROBOTO', CURRENT_TIMESTAMP);