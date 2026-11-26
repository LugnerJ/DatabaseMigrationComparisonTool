DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS regions;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS warehouse_manager;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE warehouse_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE regions (
    region_id INTEGER PRIMARY KEY,
    region_name VARCHAR(255) NOT NULL,
    iso_code VARCHAR(10)
);
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id)
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    price DECIMAL(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE inventory (
    inventory_id INTEGER PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    stock_level INTEGER DEFAULT 0,
    warehouse_location VARCHAR(100),
    last_updated TIMESTAMP WITH TIME ZONE
);
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    region_id INTEGER REFERENCES regions(region_id),
    signup_date DATE
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2),
    status VARCHAR(50)
);
CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price DECIMAL(12, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    db_user VARCHAR(100)
);
GRANT SELECT ON regions TO analyst_user;
GRANT SELECT ON categories TO analyst_user;
GRANT SELECT ON products TO analyst_user;
GRANT SELECT ON customers TO analyst_user;
GRANT SELECT ON orders TO analyst_user;
GRANT SELECT ON order_items TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON inventory TO warehouse_manager;
GRANT SELECT ON products TO warehouse_manager;
GRANT SELECT ON categories TO warehouse_manager;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN weight DECIMAL(10, 3);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(200);
ALTER TABLE products ADD COLUMN sku_code VARCHAR(50);
ALTER TABLE products ADD COLUMN storage_temp_celsius DECIMAL(5, 2);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE customers ADD COLUMN mailing_address TEXT;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER;
ALTER TABLE customers ADD COLUMN preferred_contact_method VARCHAR(20);
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE orders ADD COLUMN billing_address TEXT;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN expected_delivery DATE;
ALTER TABLE order_items ADD COLUMN tax_amount DECIMAL(10, 2);
ALTER TABLE order_items ADD COLUMN discount_applied DECIMAL(10, 2);
ALTER TABLE order_items ADD COLUMN return_status BOOLEAN;
ALTER TABLE order_items ADD COLUMN warranty_months INTEGER;
ALTER TABLE audit_logs ADD COLUMN log_description TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN affected_row_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE regions ADD COLUMN timezone VARCHAR(50);
ALTER TABLE regions ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE regions ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE regions ADD COLUMN tax_rate DECIMAL(5, 4);
ALTER TABLE regions ADD COLUMN is_active BOOLEAN;
ALTER TABLE inventory ADD COLUMN min_stock_threshold INTEGER;
ALTER TABLE inventory ADD COLUMN max_stock_threshold INTEGER;
ALTER TABLE inventory ADD COLUMN last_audit_date DATE;
ALTER TABLE inventory ADD COLUMN bin_location VARCHAR(50);
ALTER TABLE inventory ADD COLUMN reorder_point INTEGER;
ALTER TABLE categories ADD COLUMN description TEXT;
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE categories ADD COLUMN meta_title VARCHAR(255);
ALTER TABLE categories ADD COLUMN meta_description TEXT;
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);
INSERT INTO regions (region_id, region_name, iso_code, timezone, contact_person, currency_code, tax_rate, is_active) VALUES (1, 'North America', 'NA', 'UTC-5', 'John Doe', 'USD', 0.0825, TRUE);
INSERT INTO categories (category_id, category_name, parent_category_id, description, display_order) VALUES (1, 'Electronics', NULL, 'Gadgets and hardware', 1);
INSERT INTO products (product_id, product_name, category_id, price, weight, manufacturer, sku_code) VALUES (101, 'Laptop', 1, 999.99, 2.500, 'TechCorp', 'LT-101');
INSERT INTO customers (customer_id, first_name, last_name, email, region_id, signup_date, loyalty_points) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', 1, '2023-01-01', 500);
INSERT INTO inventory (inventory_id, product_id, stock_level, warehouse_location, min_stock_threshold, max_stock_threshold) VALUES (1, 101, 50, 'Aisle-1-Shelf-A', 10, 200);
INSERT INTO orders (order_id, customer_id, total_amount, status, shipping_address) VALUES (1001, 1, 999.99, 'Pending', '123 Maple St');
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price, tax_amount) VALUES (1, 1001, 101, 1, 999.99, 82.50);
INSERT INTO audit_logs (table_name, action_type, log_description, severity_level, db_user) VALUES ('orders', 'INSERT', 'Created new order', 'INFO', 'admin');