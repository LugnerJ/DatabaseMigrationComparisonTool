DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    profile_bio TEXT,
    preferences_theme VARCHAR(50),
    language_code VARCHAR(10)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    display_order INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    unit_price NUMERIC(12, 2) DEFAULT 0.00,
    stock_quantity INTEGER DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_grams NUMERIC(10, 2),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    release_date DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(100),
    tracking_number VARCHAR(100),
    estimated_delivery DATE
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    line_total NUMERIC(15, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT,
    status_code INTEGER,
    severity_level VARCHAR(20)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_user;

GRANT SELECT ON TABLE users TO auditor_user;
GRANT SELECT ON TABLE products TO auditor_user;
GRANT SELECT ON TABLE orders TO auditor_user;
GRANT SELECT ON TABLE order_items TO auditor_user;
GRANT SELECT ON TABLE audit_logs TO auditor_user;
GRANT SELECT ON TABLE categories TO auditor_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE products ADD COLUMN color VARCHAR(50);
ALTER TABLE products ADD COLUMN material VARCHAR(100);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE products ADD COLUMN origin_country VARCHAR(100);
ALTER TABLE products ADD COLUMN packaging_type VARCHAR(100);
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(12, 2);
ALTER TABLE orders ADD COLUMN shipping_fee NUMERIC(12, 2);
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_product_sku ON products(sku);
CREATE INDEX idx_order_user ON orders(user_id);
CREATE INDEX idx_order_date ON orders(order_date);
CREATE INDEX idx_audit_log_date ON audit_logs(performed_at);
CREATE INDEX idx_category_name ON categories(category_name);
CREATE INDEX idx_product_category ON products(category_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_user_active ON users(is_active);
CREATE INDEX idx_products_discontinued ON products(is_discontinued);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_audit_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_table_name ON audit_logs(table_name);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);
CREATE INDEX idx_products_manufacturer ON products(manufacturer);
CREATE INDEX idx_orders_tracking ON orders(tracking_number);
CREATE INDEX idx_audit_severity ON audit_logs(severity_level);
CREATE INDEX idx_users_created_at ON users(created_at)