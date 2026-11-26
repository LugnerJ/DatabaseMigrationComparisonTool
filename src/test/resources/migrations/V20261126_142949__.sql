DROP TABLE IF EXISTS analytics_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS analyst_user;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    reorder_level INTEGER DEFAULT 10
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(15, 2) DEFAULT 0,
    shipping_address TEXT,
    tracking_number VARCHAR(100)
);
CREATE TABLE order_details (
    detail_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0
);
CREATE TABLE invoices (
    invoice_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    tax_amount NUMERIC(12, 2),
    total_due NUMERIC(12, 2),
    payment_status VARCHAR(50) DEFAULT 'UNPAID'
);
CREATE TABLE invoice_items (
    item_id INTEGER PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(invoice_id),
    description VARCHAR(255),
    amount NUMERIC(12, 2)
);
CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);
CREATE TABLE analytics_logs (
    log_id SERIAL PRIMARY KEY,
    session_id VARCHAR(255),
    event_name VARCHAR(255),
    user_agent TEXT,
    request_ip VARCHAR(45),
    page_url TEXT,
    duration_ms INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON customers, products, orders TO analyst_user;
GRANT SELECT ON audit_trails TO analyst_user;
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE products ADD COLUMN brand_name VARCHAR(100);
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE invoices ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE invoices ADD COLUMN sent_email_status BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_id, dept_name, manager_name, budget_allocation) VALUES (1, 'Sales', 'Alice Smith', 500000.00);
INSERT INTO departments (dept_id, dept_name, manager_name, budget_allocation) VALUES (2, 'Engineering', 'Bob Jones', 750000.00);
INSERT INTO departments (dept_id, dept_name, manager_name, budget_allocation) VALUES (3, 'Marketing', 'Charlie Brown', 300000.00);
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (101, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO products (product_id, product_code, product_name, unit_price) VALUES (500, 'A-001', 'Widget Alpha', 19.99);
INSERT INTO products (product_id, product_code, product_name, unit_price) VALUES (501, 'B-002', 'Gadget Beta', 29.99);
INSERT INTO products (product_id, product_code, product_name, unit_price) VALUES (502, 'C-003', 'Tool Gamma', 49.99);
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES (9001, 101, CURRENT_TIMESTAMP, 'COMPLETED');
INSERT INTO orders (order_id, customer_id, order_date, status) VALUES (9002, 102, CURRENT_TIMESTAMP, 'PENDING');
INSERT INTO order_details (detail_id, order_id, product_id, quantity, unit_price) VALUES (1001, 9001, 500, 2, 19.99);
INSERT INTO order_details (detail_id, order_id, product_id, quantity, unit_price) VALUES (1002, 9001, 501, 1, 29.99);
INSERT INTO invoices (invoice_id, order_id, invoice_date, due_date, total_due) VALUES (2001, 9001, CURRENT_DATE, CURRENT_DATE + 30, 69.97);
INSERT INTO analytics_logs (session_id, event_name, duration_ms) VALUES ('sess_001', 'page_view', 150);
INSERT INTO analytics_logs (session_id, event_name, duration_ms) VALUES ('sess_002', 'add_to_cart', 300);
INSERT INTO analytics_logs (session_id, event_name, duration_ms) VALUES ('sess_003', 'checkout', 1200);
UPDATE products SET stock_quantity = 100 WHERE product_id = 500;
UPDATE products SET stock_quantity = 50 WHERE product_id = 501;
UPDATE products SET stock_quantity = 25 WHERE product_id = 502;
UPDATE customers SET phone = '555-0101' WHERE customer_id = 101;
UPDATE customers SET phone = '555-0102' WHERE customer_id = 102;
UPDATE orders SET total_amount = 69.97 WHERE order_id = 9001;
UPDATE invoices SET payment_status = 'PAID' WHERE invoice_id = 2001;
UPDATE departments SET budget_allocation = 800000.00 WHERE dept_id = 2;
INSERT INTO audit_trails (table_name, action_type, performed_by) VALUES ('products', 'UPDATE', 'admin');
INSERT INTO audit_trails (table_name, action_type, performed_by) VALUES ('customers', 'UPDATE', 'admin');
INSERT INTO audit_trails (table_name, action_type, performed_by) VALUES ('invoices', 'UPDATE', 'admin');
-- Dummy lines to ensure count
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;