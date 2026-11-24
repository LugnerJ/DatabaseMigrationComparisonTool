DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) DEFAULT 0.00,
    stock_quantity INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date DATE DEFAULT CURRENT_DATE,
    loyalty_points INT DEFAULT 0
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    subtotal NUMERIC(12, 2) NOT NULL
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Printed and digital media');
INSERT INTO categories (name, description) VALUES ('Furniture', 'Home and office items');
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 50);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'ELEC-002', 'Laptop', 1200.00, 20);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (2, 'BOOK-001', 'Postgres Deep Dive', 45.00, 100);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('John', 'Doe', 'john.doe@example.com', 150);
INSERT INTO customers (first_name, last_name, email, loyalty_points) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 200);
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'shipped', 744.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 1, 1, 699.99, 699.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 3, 1, 45.00, 45.00);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
ALTER TABLE products ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE products ADD COLUMN discount_rate NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('products', 'INSERT', 'admin', 'Added initial stock for electronics');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('orders', 'INSERT', 'system', 'Generated order for customer 1');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('customers', 'INSERT', 'admin', 'Onboarded new customer');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('categories', 'UPDATE', 'admin', 'Updated furniture slug');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('products', 'UPDATE', 'admin', 'Applied discount to laptop');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('orders', 'UPDATE', 'system', 'Marked order 1 as shipped');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('order_items', 'INSERT', 'system', 'Added item to order 1');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('customers', 'UPDATE', 'admin', 'Adjusted loyalty points');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('products', 'UPDATE', 'admin', 'Restocked smartphone');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('categories', 'INSERT', 'admin', 'Added new category Kitchenware');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('order_items', 'UPDATE', 'admin', 'Updated subtotal calculation');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('orders', 'UPDATE', 'admin', 'Updated billing address');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('products', 'UPDATE', 'admin', 'Updated SKU format');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('customers', 'UPDATE', 'admin', 'Updated phone number');
INSERT INTO audit_logs (table_name, action_type, user_performed, details) VALUES ('products', 'UPDATE', 'admin', 'Updated product status');