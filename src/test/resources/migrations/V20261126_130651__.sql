DROP TABLE IF EXISTS app_audit_logs;
DROP TABLE IF EXISTS app_user_profiles;
DROP TABLE IF EXISTS app_orders;
DROP TABLE IF EXISTS app_products;
DROP TABLE IF EXISTS app_categories;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE
);
CREATE TABLE app_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES app_categories(category_id),
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT,
    billing_address TEXT
);
CREATE TABLE app_user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    birth_date DATE,
    bio TEXT,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);
ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE app_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE app_products ADD COLUMN weight_grams INTEGER;
ALTER TABLE app_products ADD COLUMN manufacturer VARCHAR(200);
ALTER TABLE app_orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE app_orders ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE app_categories ADD COLUMN display_order INTEGER;
ALTER TABLE app_categories ADD COLUMN slug VARCHAR(150);
ALTER TABLE app_user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE app_user_profiles ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE app_audit_logs ADD COLUMN ip_address VARCHAR(45);
GRANT SELECT, INSERT, UPDATE ON app_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON app_products TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON app_orders TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON app_categories TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON app_user_profiles TO service_app_user;
GRANT SELECT, INSERT ON app_audit_logs TO service_app_user;
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Electronics', 'electronics', 1);
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Books', 'books', 2);
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Home', 'home', 3);
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Garden', 'garden', 4);
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Automotive', 'automotive', 5);
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Sports', 'sports', 6);
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Toys', 'toys', 7);
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Beauty', 'beauty', 8);
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Health', 'health', 9);
INSERT INTO app_categories (category_name, slug, display_order) VALUES ('Clothing', 'clothing', 10);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Laptop', 'LAP-001', 999.99, 50, 1);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Smartphone', 'PHO-002', 499.99, 100, 1);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Monitor', 'MON-003', 199.99, 30, 1);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Keyboard', 'KEY-004', 49.99, 200, 1);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Mouse', 'MOU-005', 29.99, 300, 1);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Novel', 'NOV-006', 19.99, 1000, 2);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Cookbook', 'COO-007', 24.99, 500, 2);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Chair', 'CHA-008', 89.99, 20, 3);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Lamp', 'LAM-009', 39.99, 150, 3);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Shovel', 'SHO-010', 15.99, 75, 4);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('T-Shirt', 'TSH-011', 19.99, 1000, 10);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Jeans', 'JEA-012', 49.99, 500, 10);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Jacket', 'JAC-013', 89.99, 200, 10);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Hat', 'HAT-014', 15.99, 400, 10);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Socks', 'SOC-015', 5.99, 2000, 10);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Vitamins', 'VIT-016', 29.99, 300, 9);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Soap', 'SOA-017', 4.99, 1000, 8);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Ball', 'BAL-018', 19.99, 500, 6);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Doll', 'DOL-019', 24.99, 300, 7);
INSERT INTO app_products (product_name, sku, price, stock_quantity, category_id) VALUES ('Oil', 'OIL-020', 12.99, 100, 5);