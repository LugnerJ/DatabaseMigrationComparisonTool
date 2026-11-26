DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    profile_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    parent_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_public BOOLEAN DEFAULT TRUE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    description TEXT,
    price NUMERIC(15, 2) DEFAULT 0.00,
    stock_quantity INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status TEXT NOT NULL,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(15, 2) NOT NULL,
    discount NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT NOT NULL,
    user_id INTEGER REFERENCES users(user_id),
    table_name TEXT,
    record_id INTEGER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO categories (name) VALUES ('Electronics'), ('Books'), ('Home');
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('P001', 'Laptop', 999.99, 10), ('P002', 'Monitor', 199.99, 50);
INSERT INTO orders (user_id, status, total_amount) VALUES (1, 'PENDING', 1199.98);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 999.99), (1, 2, 1, 199.99);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('CREATE_ORDER', 1, 'orders', 1);
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE products ADD COLUMN brand TEXT;
ALTER TABLE products ADD COLUMN weight NUMERIC(10, 2);
ALTER TABLE orders ADD COLUMN tracking_number TEXT;
ALTER TABLE orders ADD COLUMN payment_method TEXT;
ALTER TABLE categories ADD COLUMN slug TEXT;
ALTER TABLE categories ADD COLUMN display_order INTEGER;
UPDATE products SET brand = 'Generic' WHERE brand IS NULL;
UPDATE orders SET status = 'COMPLETED' WHERE status = 'PENDING';
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('UPDATE_PRODUCT', 1, 'products', 1);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('UPDATE_PRODUCT', 1, 'products', 2);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('UPDATE_CATEGORY', 1, 'categories', 1);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('UPDATE_CATEGORY', 1, 'categories', 2);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('UPDATE_CATEGORY', 1, 'categories', 3);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('UPDATE_ORDER', 1, 'orders', 1);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('UPDATE_USER', 1, 'users', 1);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('LOGIN', 1, 'users', 1);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('LOGOUT', 1, 'users', 1);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('PASSWORD_CHANGE', 1, 'users', 1);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('PROFILE_UPDATE', 1, 'users', 1);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 0);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 1);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 2);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 3);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 4);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 5);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 6);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 7);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 8);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 9);
INSERT INTO audit_logs (event_type, user_id, table_name, record_id) VALUES ('VIEW_REPORT', 1, 'reports', 10)