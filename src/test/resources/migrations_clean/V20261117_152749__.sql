DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'customer',
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0,
    phone_number VARCHAR(20),
    address TEXT,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) DEFAULT 0.00,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_id INTEGER,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0500,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    min_stock_level INTEGER DEFAULT 10,
    max_stock_level INTEGER DEFAULT 1000,
    reorder_point INTEGER DEFAULT 20,
    manufacturer VARCHAR(255),
    weight_grams NUMERIC(10, 2)
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'USD',
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    is_gift BOOLEAN DEFAULT FALSE,
    gift_message TEXT,
    payment_method VARCHAR(50),
    processed_at TIMESTAMP,
    shipped_at TIMESTAMP,
    delivery_date TIMESTAMP,
    notes TEXT
);
CREATE TABLE user_sessions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    session_token VARCHAR(512) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    device_type VARCHAR(50),
    is_valid BOOLEAN DEFAULT TRUE
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    entity_id INTEGER,
    action_type VARCHAR(50),
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    request_id VARCHAR(100),
    severity_level VARCHAR(20)
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT ON user_sessions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT SELECT ON users TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON audit_logs TO report_user;
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(255);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN discount_price NUMERIC(12, 2);
ALTER TABLE products ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN vat_amount NUMERIC(12, 2);
ALTER TABLE orders ADD COLUMN discount_amount NUMERIC(12, 2);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@system.local', 'admin');
INSERT INTO products (sku, name, price) VALUES ('PROD-001', 'Widget A', 19.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-002', 'Gadget B', 29.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-003', 'Tool C', 49.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-004', 'Item D', 9.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-005', 'Part E', 5.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-006', 'Gear F', 15.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-007', 'Device G', 99.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-008', 'Component H', 3.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-009', 'Accessory I', 12.99);
INSERT INTO products (sku, name, price) VALUES ('PROD-010', 'Element J', 22.99);
INSERT INTO audit_logs (entity_name, action_type, severity_level) VALUES ('System', 'Initialization', 'INFO');
INSERT INTO audit_logs (entity_name, action_type, severity_level) VALUES ('Database', 'Migration', 'INFO');
UPDATE products SET stock_quantity = 100 WHERE sku = 'PROD-001';
UPDATE products SET stock_quantity = 50 WHERE sku = 'PROD-002';
UPDATE products SET stock_quantity = 20 WHERE sku = 'PROD-003';
UPDATE products SET stock_quantity = 200 WHERE sku = 'PROD-004';
UPDATE products SET stock_quantity = 500 WHERE sku = 'PROD-005';
UPDATE products SET stock_quantity = 75 WHERE sku = 'PROD-006';
UPDATE products SET stock_quantity = 30 WHERE sku = 'PROD-007';
UPDATE products SET stock_quantity = 1000 WHERE sku = 'PROD-008';
UPDATE products SET stock_quantity = 150 WHERE sku = 'PROD-009';
UPDATE products SET stock_quantity = 60 WHERE sku = 'PROD-010';