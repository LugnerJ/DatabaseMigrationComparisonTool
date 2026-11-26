DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS product_variants;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS users_base;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_base (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    preferences TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    depth_level INTEGER DEFAULT 0,
    description TEXT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    base_price DECIMAL(12, 2) NOT NULL,
    tax_rate DECIMAL(5, 4) DEFAULT 0.0000,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_variants (
    variant_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    variant_name VARCHAR(100),
    sku_extension VARCHAR(20),
    weight_kg DECIMAL(8, 3),
    stock_count INTEGER DEFAULT 0
);

CREATE TABLE inventory_items (
    inventory_id SERIAL PRIMARY KEY,
    variant_id INTEGER REFERENCES product_variants(variant_id),
    warehouse_location VARCHAR(100),
    aisle_number INTEGER,
    shelf_number INTEGER,
    last_restock_date DATE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_base(user_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2),
    shipping_address TEXT,
    order_status VARCHAR(50),
    tracking_number VARCHAR(100)
);

CREATE TABLE customer_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_base(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    birth_date DATE,
    loyalty_points INTEGER DEFAULT 0
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

ALTER TABLE users_base ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE products ADD COLUMN brand_name VARCHAR(255);
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE categories ADD COLUMN slug VARCHAR(150);
ALTER TABLE inventory_items ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE customer_profiles ADD COLUMN membership_tier VARCHAR(20);
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE users_base ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;

GRANT SELECT, INSERT, UPDATE, DELETE ON users_base TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_variants TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_items TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;

GRANT SELECT ON users_base TO report_viewer;
GRANT SELECT ON products TO report_viewer;
GRANT SELECT ON product_variants TO report_viewer;
GRANT SELECT ON inventory_items TO report_viewer;
GRANT SELECT ON orders TO report_viewer;
GRANT SELECT ON customer_profiles TO report_viewer;
GRANT SELECT ON categories TO report_viewer;
GRANT SELECT ON audit_logs TO report_viewer;

INSERT INTO categories (category_name, depth_level, slug) VALUES ('Electronics', 1, 'electronics');
INSERT INTO categories (category_name, depth_level, slug) VALUES ('Books', 1, 'books');
INSERT INTO categories (category_name, depth_level, slug) VALUES ('Home Decor', 1, 'home-decor');
INSERT INTO products (product_sku, product_name, base_price, brand_name) VALUES ('ELEC-001', 'Smartphone', 699.99, 'TechBrand');
INSERT INTO products (product_sku, product_name, base_price, brand_name) VALUES ('BOOK-001', 'Programming Postgres', 49.99, 'TechPub');
INSERT INTO products (product_sku, product_name, base_price, brand_name) VALUES ('HOME-001', 'Table Lamp', 25.50, 'HomeStyle');
INSERT INTO audit_logs (table_name, action_type, performed_by, severity_level, details) VALUES ('products', 'INSERT', 'admin', 1, 'Initial data load');
INSERT INTO audit_logs (table_name, action_type, performed_by, severity_level, details) VALUES ('categories', 'INSERT', 'admin', 1, 'Initial categories load');
INSERT INTO users_base (username, email, account_status) VALUES ('admin_user', 'admin@sys.local', 'active');
INSERT INTO customer_profiles (user_id, first_name, last_name, membership_tier) VALUES (1, 'System', 'Administrator', 'Gold');