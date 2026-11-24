DROP TABLE IF EXISTS analytics_reports;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS service_account_read;
DROP USER IF EXISTS service_account_write;
CREATE USER service_account_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES company_departments(department_id),
    account_status VARCHAR(20),
    last_login TIMESTAMP,
    preferences_theme VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE product_catalog (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name TEXT NOT NULL,
    description TEXT,
    base_price NUMERIC(12, 2),
    stock_quantity INT DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES product_catalog(product_id),
    warehouse_location VARCHAR(100),
    quantity_in_stock INT,
    min_threshold INT,
    batch_number VARCHAR(50),
    expiry_date DATE,
    received_date TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id INT,
    action_performed TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    severity_level INT
);
CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id INT REFERENCES user_profiles(user_id),
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    logout_time TIMESTAMP,
    session_token VARCHAR(255),
    is_valid BOOLEAN DEFAULT TRUE
);
CREATE TABLE analytics_reports (
    report_id SERIAL PRIMARY KEY,
    report_name VARCHAR(200),
    generated_by INT REFERENCES user_profiles(user_id),
    report_data TEXT,
    report_type VARCHAR(50),
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_read;
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_account_write;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_account_write;
GRANT SELECT, INSERT, UPDATE ON product_catalog TO service_account_write;
GRANT SELECT, INSERT, UPDATE ON inventory_items TO service_account_write;
GRANT SELECT, INSERT ON audit_logs TO service_account_write;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO service_account_write;
GRANT SELECT, INSERT ON analytics_reports TO service_account_write;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN region_code VARCHAR(5);
ALTER TABLE product_catalog ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE product_catalog ADD COLUMN supplier_id INT;
ALTER TABLE company_departments ADD COLUMN floor_number INT;
ALTER TABLE inventory_items ADD COLUMN warehouse_zone CHAR(1);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
INSERT INTO company_departments (department_name, manager_name, budget_limit, floor_number) VALUES ('Logistics', 'John Doe', 500000.00, 2);
INSERT INTO company_departments (department_name, manager_name, budget_limit, floor_number) VALUES ('Sales', 'Jane Smith', 750000.00, 1);
INSERT INTO user_profiles (username, email, department_id, account_status, preferences_theme, internal_code, region_code) VALUES ('admin_user', 'admin@corp.local', 1, 'active', 'dark', 'A001', 'US');
INSERT INTO product_catalog (sku, product_name, description, base_price, stock_quantity, manufacturer) VALUES ('SKU-100', 'Office Chair', 'Ergonomic chair', 150.00, 50, 'FurnitureCo');
INSERT INTO product_catalog (sku, product_name, description, base_price, stock_quantity, manufacturer) VALUES ('SKU-200', 'Desk Lamp', 'LED light', 25.00, 200, 'BrightLight');
INSERT INTO inventory_items (product_id, warehouse_location, quantity_in_stock, min_threshold, batch_number, warehouse_zone) VALUES (1, 'Zone-A', 50, 10, 'B-999', 'A');
INSERT INTO audit_logs (user_id, action_performed, severity_level, transaction_id) VALUES (1, 'Login Attempt', 1, 'TXN-001');
INSERT INTO user_sessions (user_id, session_token) VALUES (1, 'TOKEN-XYZ-123');
INSERT INTO analytics_reports (report_name, generated_by, report_type) VALUES ('Q3 Financials', 1, 'Finance');
UPDATE product_catalog SET base_price = 160.00 WHERE sku = 'SKU-100';
UPDATE user_profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE company_departments SET budget_limit = 550000.00 WHERE department_name = 'Logistics';
INSERT INTO audit_logs (user_id, action_performed, severity_level, transaction_id) VALUES (1, 'Price Update', 2, 'TXN-002');
INSERT INTO audit_logs (user_id, action_performed, severity_level, transaction_id) VALUES (1, 'Budget Update', 2, 'TXN-003');
ALTER TABLE user_profiles ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN shelf_number INT;
ALTER TABLE product_catalog ADD COLUMN warranty_months INT;
ALTER TABLE analytics_reports ADD COLUMN status VARCHAR(20);
UPDATE analytics_reports SET status = 'completed' WHERE report_name = 'Q3 Financials';
UPDATE user_profiles SET mfa_enabled = TRUE WHERE username = 'admin_user';
INSERT INTO audit_logs (user_id, action_performed, severity_level, transaction_id) VALUES (1, 'MFA Configured', 3, 'TXN-004');
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE user_sessions ADD COLUMN user_agent TEXT;
ALTER TABLE inventory_items ADD COLUMN shelf_code VARCHAR(10);
ALTER TABLE product_catalog ADD COLUMN weight_kg NUMERIC(8, 2);
UPDATE product_catalog SET weight_kg = 12.5 WHERE sku = 'SKU-100';
INSERT INTO audit_logs (user_id, action_performed, severity_level, transaction_id) VALUES (1, 'Weight Update', 1, 'TXN-005');