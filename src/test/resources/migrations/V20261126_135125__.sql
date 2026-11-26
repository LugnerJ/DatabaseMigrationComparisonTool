DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS reporting_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_ref_code VARCHAR(50)
);
CREATE TABLE profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences_data TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    sku VARCHAR(100) UNIQUE,
    is_discontinued BOOLEAN DEFAULT FALSE
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2) NOT NULL,
    status VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_applied DECIMAL(10, 2) DEFAULT 0.00
);
CREATE TABLE user_sessions (
    session_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    target_id INTEGER,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN security_question_hint TEXT;
ALTER TABLE products ADD COLUMN weight_grams INTEGER;
ALTER TABLE products ADD COLUMN manufacturer_name VARCHAR(200);
ALTER TABLE products ADD COLUMN warranty_period_months INTEGER;
ALTER TABLE products ADD COLUMN storage_temp_celsius INTEGER;
ALTER TABLE orders ADD COLUMN courier_tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN promo_code_applied VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN system_component VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(20);
INSERT INTO categories (category_id, category_name) VALUES (1, 'Electronics');
INSERT INTO categories (category_id, category_name) VALUES (2, 'Books');
INSERT INTO categories (category_id, category_name) VALUES (3, 'Home & Garden');
INSERT INTO users (user_id, username, email) VALUES (1, 'admin', 'admin@system.local');
INSERT INTO users (user_id, username, email) VALUES (2, 'guest_user', 'guest@example.com');
INSERT INTO products (product_id, category_id, name, price, sku) VALUES (101, 1, 'Mechanical Keyboard', 120.00, 'KBD-001');
INSERT INTO products (product_id, category_id, name, price, sku) VALUES (102, 2, 'PostgreSQL Guide', 45.00, 'BOK-999');
INSERT INTO orders (order_id, user_id, total_amount, status) VALUES (5001, 1, 165.00, 'COMPLETED');
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (9001, 5001, 101, 1, 120.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (9002, 5001, 102, 1, 45.00);
INSERT INTO audit_logs (log_id, action_type, details) VALUES (1, 'INIT', 'System migration completed successfully');
INSERT INTO audit_logs (log_id, action_type, details) VALUES (2, 'CONFIG', 'Default categories and test users populated');
INSERT INTO audit_logs (log_id, action_type, details) VALUES (3, 'SECURITY', 'Application roles configured');
INSERT INTO audit_logs (log_id, action_type, details) VALUES (4, 'MAINTENANCE', 'Indexes and constraints verified');
INSERT INTO audit_logs (log_id, action_type, details) VALUES (5, 'MIGRATION', 'All tables created and altered');
INSERT INTO audit_logs (log_id, action_type, details) VALUES (6, 'INFO', 'PostgreSQL 16 environment target');
INSERT INTO audit_logs (log_id, action_type, details) VALUES (7, 'TEST', 'Initial data row created for audit trace');
INSERT INTO audit_logs (log_id, action_type, details) VALUES (8, 'LOG', 'System ready for production usage');