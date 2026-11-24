DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS sales_manager;
DROP ROLE IF EXISTS warehouse_worker;
CREATE ROLE sales_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE warehouse_worker WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INT DEFAULT 0
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description TEXT
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    base_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE product_inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT UNIQUE REFERENCES products(product_id),
    stock_level INT DEFAULT 0,
    warehouse_location VARCHAR(50),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'PENDING'
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE customers ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE customers ADD COLUMN city VARCHAR(100);
ALTER TABLE customers ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE products ADD COLUMN supplier_name VARCHAR(150);
ALTER TABLE products ADD COLUMN discontinued BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE ON customers TO sales_manager;
GRANT SELECT, INSERT, UPDATE ON orders TO sales_manager;
GRANT SELECT, INSERT, UPDATE ON order_items TO sales_manager;
GRANT SELECT ON products TO sales_manager;
GRANT SELECT, UPDATE ON product_inventory TO warehouse_worker;
GRANT SELECT ON products TO warehouse_worker;
GRANT INSERT ON audit_logs TO sales_manager;
GRANT INSERT ON audit_logs TO warehouse_worker;
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Hardcover and softcover books');
INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Smith', 'alice.smith@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com');
INSERT INTO products (category_id, sku, product_name, base_price) VALUES (1, 'ELEC-001', 'Smartphone', 699.99);
INSERT INTO products (category_id, sku, product_name, base_price) VALUES (2, 'BOOK-001', 'Database Design Guide', 45.00);
INSERT INTO product_inventory (product_id, stock_level, warehouse_location) VALUES (1, 150, 'Zone-A');
INSERT INTO product_inventory (product_id, stock_level, warehouse_location) VALUES (2, 500, 'Zone-B');
INSERT INTO orders (customer_id, total_amount) VALUES (1, 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 699.99);
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('orders', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('products', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('customers', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('product_inventory', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('order_items', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('orders', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('products', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('customers', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('categories', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('product_inventory', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('order_items', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('orders', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('products', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('customers', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('categories', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('product_inventory', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('order_items', 'DELETE', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('orders', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('products', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('customers', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('categories', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('product_inventory', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('order_items', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('orders', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('products', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('customers', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('categories', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('product_inventory', 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('order_items', 'UPDATE', 'system');