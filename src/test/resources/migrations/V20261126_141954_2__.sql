DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS read_only_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    registration_date DATE DEFAULT CURRENT_DATE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    is_premium BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    reorder_level INTEGER DEFAULT 10
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO read_only_user;

ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE products ADD COLUMN IF NOT EXISTS supplier_id INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS warehouse_location VARCHAR(50);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS delivery_estimate DATE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS budget_allocated NUMERIC(18, 2);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level INTEGER DEFAULT 1;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);

INSERT INTO departments (name, code, manager_name, budget_allocated, building_code) VALUES ('Human Resources', 'HR', 'Jane Doe', 50000.00, 'B1');
INSERT INTO departments (name, code, manager_name, budget_allocated, building_code) VALUES ('Information Technology', 'IT', 'John Smith', 250000.00, 'B2');
INSERT INTO departments (name, code, manager_name, budget_allocated, building_code) VALUES ('Finance', 'FIN', 'Alice Brown', 150000.00, 'B1');
INSERT INTO departments (name, code, manager_name, budget_allocated, building_code) VALUES ('Operations', 'OPS', 'Bob White', 300000.00, 'B3');
INSERT INTO departments (name, code, manager_name, budget_allocated, building_code) VALUES ('Marketing', 'MKT', 'Charlie Green', 100000.00, 'B2');

INSERT INTO products (sku, name, price, stock_quantity, category, weight_kg) VALUES ('PROD-001', 'Ergonomic Chair', 299.99, 50, 'Furniture', 15.5);
INSERT INTO products (sku, name, price, stock_quantity, category, weight_kg) VALUES ('PROD-002', 'Mechanical Keyboard', 120.00, 200, 'Electronics', 1.2);
INSERT INTO products (sku, name, price, stock_quantity, category, weight_kg) VALUES ('PROD-003', 'Wireless Mouse', 45.00, 500, 'Electronics', 0.2);
INSERT INTO products (sku, name, price, stock_quantity, category, weight_kg) VALUES ('PROD-004', 'Monitor Stand', 75.50, 100, 'Furniture', 2.5);
INSERT INTO products (sku, name, price, stock_quantity, category, weight_kg) VALUES ('PROD-005', 'USB-C Cable', 15.00, 1000, 'Accessories', 0.1);

INSERT INTO customers (first_name, last_name, email, phone, account_balance, is_premium) VALUES ('Alice', 'Vance', 'alice@example.com', '555-0101', 120.50, TRUE);
INSERT INTO customers (first_name, last_name, email, phone, account_balance, is_premium) VALUES ('Bob', 'Dylan', 'bob@example.com', '555-0102', 0.00, FALSE);
INSERT INTO customers (first_name, last_name, email, phone, account_balance, is_premium) VALUES ('Charlie', 'Day', 'charlie@example.com', '555-0103', 500.00, TRUE);
INSERT INTO customers (first_name, last_name, email, phone, account_balance, is_premium) VALUES ('Diana', 'Prince', 'diana@example.com', '555-0104', 25.00, FALSE);
INSERT INTO customers (first_name, last_name, email, phone, account_balance, is_premium) VALUES ('Eve', 'Adams', 'eve@example.com', '555-0105', 75.00, FALSE);

INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (1, 299.99, 'SHIPPED', '123 Maple St');
INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (2, 45.00, 'PENDING', '456 Oak Ave');
INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (3, 120.00, 'DELIVERED', '789 Pine Rd');
INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (4, 15.00, 'CANCELLED', '321 Elm St');
INSERT INTO orders (customer_id, total_amount, status, shipping_address) VALUES (5, 90.00, 'SHIPPED', '654 Birch Ln');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 299.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 3, 1, 45.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 2, 1, 120.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (4, 5, 1, 15.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (5, 3, 2, 45.00);

INSERT INTO audit_logs (table_name, action_type, changed_by, old_value, new_value, severity_level) VALUES ('customers', 'UPDATE', 'admin', 'balance: 100', 'balance: 120.50', 2);
INSERT INTO audit_logs (table_name, action_type, changed_by, old_value, new_value, severity_level) VALUES ('products', 'INSERT', 'admin', NULL, 'sku: PROD-001', 1);
INSERT INTO audit_logs (table_name, action_type, changed_by, old_value, new_value, severity_level) VALUES ('orders', 'UPDATE', 'system', 'status: PENDING', 'status: SHIPPED', 2);
INSERT INTO audit_logs (table_name, action_type, changed_by, old_value, new_value, severity_level) VALUES ('departments', 'INSERT', 'admin', NULL, 'name: HR', 1);
INSERT INTO audit_logs (table_name, action_type, changed_by, old_value, new_value, severity_level) VALUES ('order_items', 'INSERT', 'system', NULL, 'qty: 1', 1);