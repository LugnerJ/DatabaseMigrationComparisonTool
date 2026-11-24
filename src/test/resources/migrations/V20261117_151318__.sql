DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_id INTEGER
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_name VARCHAR(255),
    weight_grams INTEGER
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(15, 2),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER UNIQUE REFERENCES customers(id),
    bio TEXT,
    avatar_url TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    preferred_language VARCHAR(10),
    newsletter_subscribed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_identifier VARCHAR(100),
    details TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON customers TO app_user_read;
GRANT SELECT ON categories TO app_user_read;
GRANT SELECT ON products TO app_user_read;
GRANT SELECT ON orders TO app_user_read;
GRANT SELECT ON order_items TO app_user_read;
GRANT SELECT ON users_profiles TO app_user_read;
GRANT SELECT ON audit_logs TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON customers TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON categories TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON products TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_user_write;
GRANT SELECT, INSERT ON audit_logs TO app_user_write;

ALTER TABLE customers ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS estimated_delivery TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer_code VARCHAR(100);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS slug VARCHAR(200);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);

INSERT INTO categories (name, description, slug) VALUES ('Electronics', 'Devices and gadgets', 'electronics');
INSERT INTO categories (name, description, slug) VALUES ('Books', 'Hardcover and softcover books', 'books');
INSERT INTO products (category_id, sku, name, price, stock_quantity, supplier_name) VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 50, 'Global Tech');
INSERT INTO products (category_id, sku, name, price, stock_quantity, supplier_name) VALUES (1, 'ELEC-002', 'Laptop', 1200.00, 20, 'Compute Systems');
INSERT INTO customers (first_name, last_name, email, account_balance) VALUES ('John', 'Doe', 'john.doe@example.com', 150.50);
INSERT INTO customers (first_name, last_name, email, account_balance) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 0.00);
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'pending', 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 699.99);
INSERT INTO users_profiles (customer_id, bio, preferred_language) VALUES (1, 'Frequent buyer', 'en-US');
INSERT INTO audit_logs (table_name, action_type, user_identifier, details) VALUES ('customers', 'INSERT', 'admin', 'Created new customer John Doe');
INSERT INTO audit_logs (table_name, action_type, user_identifier, details) VALUES ('products', 'INSERT', 'admin', 'Added Smartphone to inventory');