DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS audit_records;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS client_contracts;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS application_settings;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    manager_email VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    assigned_user_id INT REFERENCES user_profiles(user_id),
    task_name VARCHAR(500),
    priority_level INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(50),
    message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    completion_percentage INT,
    target_date DATE
);

CREATE TABLE audit_records (
    audit_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    performed_by VARCHAR(100),
    impacted_table VARCHAR(100),
    change_details TEXT
);

CREATE TABLE product_inventory (
    product_id SERIAL PRIMARY KEY,
    sku_code VARCHAR(50) UNIQUE,
    product_description TEXT,
    stock_count INT,
    restock_threshold INT
);

CREATE TABLE client_contracts (
    contract_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255),
    contract_start_date DATE,
    contract_end_date DATE,
    annual_value NUMERIC(15, 2)
);

CREATE TABLE invoice_items (
    item_id SERIAL PRIMARY KEY,
    contract_id INT REFERENCES client_contracts(contract_id),
    item_name VARCHAR(255),
    unit_price NUMERIC(12, 2),
    quantity INT
);

CREATE TABLE application_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    last_updated_by VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON company_departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON system_logs TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_inventory TO app_admin;
GRANT SELECT, INSERT, UPDATE ON client_contracts TO app_admin;
GRANT SELECT, INSERT, UPDATE ON invoice_items TO app_admin;
GRANT SELECT ON application_settings TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO company_departments (department_name, manager_email, budget_allocation) VALUES ('Engineering', 'eng@company.com', 500000.00);
INSERT INTO company_departments (department_name, manager_email, budget_allocation) VALUES ('Marketing', 'mkt@company.com', 250000.00);
INSERT INTO company_departments (department_name, manager_email, budget_allocation) VALUES ('Human Resources', 'hr@company.com', 100000.00);
INSERT INTO company_departments (department_name, manager_email, budget_allocation) VALUES ('Finance', 'fin@company.com', 300000.00);
INSERT INTO company_departments (department_name, manager_email, budget_allocation) VALUES ('Sales', 'sales@company.com', 400000.00);

INSERT INTO application_settings (setting_key, setting_value, last_updated_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO application_settings (setting_key, setting_value, last_updated_by) VALUES ('max_connections', '100', 'admin');
INSERT INTO application_settings (setting_key, setting_value, last_updated_by) VALUES ('theme', 'dark', 'system');
INSERT INTO application_settings (setting_key, setting_value, last_updated_by) VALUES ('language', 'en', 'system');
INSERT INTO application_settings (setting_key, setting_value, last_updated_by) VALUES ('timezone', 'UTC', 'admin');

ALTER TABLE user_profiles ADD COLUMN internal_rank INT DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN status_label VARCHAR(50);
ALTER TABLE audit_records ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE product_inventory ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE client_contracts ADD COLUMN renewal_status BOOLEAN;
ALTER TABLE invoice_items ADD COLUMN discount_percent INT;

INSERT INTO system_logs (log_level, message, session_id) VALUES ('INFO', 'Migration sequence initialized', 'SESS_001');
INSERT INTO system_logs (log_level, message, session_id) VALUES ('INFO', 'Tables created successfully', 'SESS_001');
INSERT INTO system_logs (log_level, message, session_id) VALUES ('INFO', 'Users permissions granted', 'SESS_001');
INSERT INTO system_logs (log_level, message, session_id) VALUES ('INFO', 'Initial data injected', 'SESS_001');
INSERT INTO system_logs (log_level, message, session_id) VALUES ('INFO', 'System audit trail activated', 'SESS_001');