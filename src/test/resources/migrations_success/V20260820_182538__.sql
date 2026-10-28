DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS regions CASCADE;

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country_code VARCHAR(3) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    region_id INT REFERENCES regions(region_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(30),
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    registration_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    is_featured BOOLEAN DEFAULT FALSE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 3),
    stock_quantity INT DEFAULT 0,
    discontinued BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(14, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_amount NUMERIC(8, 2) DEFAULT 0.00
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    warehouse_code VARCHAR(20) NOT NULL,
    quantity_on_hand INT NOT NULL,
    reorder_level INT NOT NULL,
    last_restock_date TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INT NOT NULL,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO report_viewer;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO report_viewer;

GRANT SELECT, INSERT, UPDATE, DELETE ON 
    regions, 
    customers, 
    categories, 
    products, 
    orders, 
    order_items, 
    inventory, 
    audit_logs 
TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON 
    regions, 
    customers, 
    categories, 
    products, 
    orders, 
    order_items, 
    inventory, 
    audit_logs 
TO report_viewer;

INSERT INTO regions (region_name, country_code, tax_rate) VALUES
('North America', 'USA', 0.0875),
('Western Europe', 'DEU', 0.1900),
('Asia Pacific', 'JPN', 0.1000);

INSERT INTO customers (region_id, first_name, last_name, email, phone, credit_limit) VALUES
(1, 'Alice', 'Smith', 'alice.smith@example.com', '555-0101', 5000.00),
(2, 'Bob', 'Mueller', 'bob.mueller@example.com', '555-0202', 3500.00),
(3, 'Charlie', 'Tan', 'charlie.tan@example.com', '555-0303', 7500.00);

INSERT INTO categories (category_name, description, is_featured) VALUES
('Electronics', 'Devices, gadgets and electronic components', TRUE),
('Books', 'Physical books and educational literature', FALSE),
('Home & Kitchen', 'Appliances and tools for household usage', TRUE);

INSERT INTO products (category_id, product_code, product_name, unit_price, weight_kg, stock_quantity, details) VALUES
(1, 'ELEC-001', 'Wireless Mouse', 29.99, 0.150, 150, 'Ergonomic wireless mouse with USB receiver'),
(1, 'ELEC-002', 'Mechanical Keyboard', 89.99, 0.950, 75, 'RGB backlit mechanical keyboard with blue switches'),
(2, 'BOOK-001', 'PostgreSQL Deep Dive', 49.99, 0.800, 200, 'Comprehensive guide to advanced PostgreSQL features'),
(3, 'HOME-001', 'Coffee Maker', 129.99, 2.500, 40, 'Programmable drip coffee maker with thermal carafe');

INSERT INTO orders (customer_id, order_status, shipping_address, billing_address, total_amount) VALUES
(1, 'COMPLETED', '123 Maple St, Springfield, USA', '123 Maple St, Springfield, USA', 119.98),
(2, 'PROCESSING', 'Hauptstr 45, Berlin, DEU', 'Hauptstr 45, Berlin, DEU', 49.99),
(3, 'SHIPPED', '88 Orchard Rd, Singapore, JPN', '88 Orchard Rd, Singapore, JPN', 129.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount) VALUES
(1, 1, 2, 29.99, 0.00),
(1, 2, 1, 89.99, 10.00),
(2, 3, 1, 49.99, 0.00),
(3, 4, 1, 129.99, 0.00);

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, reorder_level, last_restock_date) VALUES
(1, 'WH-NORTH', 100, 20, CURRENT_TIMESTAMP),
(2, 'WH-NORTH', 50, 10, CURRENT_TIMESTAMP),
(3, 'WH-CENTRAL', 180, 30, CURRENT_TIMESTAMP),
(4, 'WH-SOUTH', 30, 5, CURRENT_TIMESTAMP);

INSERT INTO audit_logs (table_name, operation_type, record_id, old_data, new_data) VALUES
('products', 'INSERT', 1, NULL, 'Product ELEC-001 created'),
('products', 'INSERT', 2, NULL, 'Product ELEC-002 created'),
('orders', 'INSERT', 1, NULL, 'Order ID 1 created');

ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE inventory ADD COLUMN bin_location VARCHAR(20);

UPDATE customers SET loyalty_points = 150 WHERE customer_id = 1;
UPDATE customers SET loyalty_points = 80 WHERE customer_id = 2;
UPDATE customers SET loyalty_points = 300 WHERE customer_id = 3;

UPDATE products SET manufacturer = 'TechCorp' WHERE product_id IN (1, 2);
UPDATE products SET manufacturer = 'OReilly' WHERE product_id = 3;
UPDATE products SET manufacturer = 'HomeGoodies' WHERE product_id = 4;

UPDATE inventory SET bin_location = 'A-12-3' WHERE inventory_id = 1;
UPDATE inventory SET bin_location = 'A-12-4' WHERE inventory_id = 2;
UPDATE inventory SET bin_location = 'B-04-1' WHERE inventory_id = 3;
UPDATE inventory SET bin_location = 'C-09-2' WHERE inventory_id = 4;

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM orders;
SELECT SUM(total_amount) FROM orders;