DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS service_account_read;
DROP ROLE IF EXISTS service_account_write;
CREATE ROLE service_account_read WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE service_account_write WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE
);
CREATE TABLE product_categories (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    parent_id INTEGER REFERENCES product_categories(id)
);
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50)
);
CREATE TABLE inventory_items (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    quantity INTEGER DEFAULT 0,
    unit_price NUMERIC(12, 2)
);
CREATE TABLE system_settings (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    bio TEXT,
    avatar_url TEXT,
    preferences JSON
);
CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY,
    user_id INTEGER NOT NULL,
    login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    user_id INTEGER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('HR', 'HRD');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO employees (department_id, full_name, email, salary, hire_date) VALUES (1, 'Alice Smith', 'alice@company.com', 85000, '2020-01-15');
INSERT INTO employees (department_id, full_name, email, salary, hire_date) VALUES (1, 'Bob Jones', 'bob@company.com', 92000, '2019-05-20');
INSERT INTO employees (department_id, full_name, email, salary, hire_date) VALUES (2, 'Charlie Brown', 'charlie@company.com', 75000, '2021-03-10');
INSERT INTO product_categories (title) VALUES ('Electronics');
INSERT INTO product_categories (title) VALUES ('Books');
INSERT INTO product_categories (title) VALUES ('Home Decor');
INSERT INTO customers (username, email) VALUES ('user_one', 'user1@test.com');
INSERT INTO customers (username, email) VALUES ('user_two', 'user2@test.com');
INSERT INTO inventory_items (sku, name, quantity, unit_price) VALUES ('LAP-001', 'Laptop', 50, 1200.00);
INSERT INTO inventory_items (sku, name, quantity, unit_price) VALUES ('MOU-001', 'Mouse', 200, 25.50);
INSERT INTO system_settings (config_key, config_value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (config_key, config_value) VALUES ('max_connections', '100');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_account_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_account_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_account_read;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_account_write;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE inventory_items ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE departments ADD COLUMN budget NUMERIC(15, 2);
ALTER TABLE system_settings ADD COLUMN created_by VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE user_sessions ADD COLUMN user_agent TEXT;
ALTER TABLE product_categories ADD COLUMN display_order INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN supplier_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE system_settings ADD COLUMN environment VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE user_sessions ADD COLUMN is_expired BOOLEAN DEFAULT FALSE;
ALTER TABLE product_categories ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE customers ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN reorder_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE system_settings ADD COLUMN read_only_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE user_sessions ADD COLUMN device_type VARCHAR(50);
ALTER TABLE product_categories ADD COLUMN meta_description TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE customers ADD COLUMN credit_limit NUMERIC(12, 2);
ALTER TABLE orders ADD COLUMN is_fulfilled BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN min_stock_threshold INTEGER;
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE system_settings ADD COLUMN cache_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN avatar_path VARCHAR(500);
ALTER TABLE user_sessions ADD COLUMN expires_at TIMESTAMP;
ALTER TABLE product_categories ADD COLUMN slug VARCHAR(255);