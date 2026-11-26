DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_reader;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER,
    active_flag BOOLEAN
);
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(20),
    registration_date DATE,
    loyalty_points INTEGER DEFAULT 0
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255),
    unit_price NUMERIC(12, 2),
    stock_quantity INTEGER,
    supplier_info TEXT,
    last_updated TIMESTAMP
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE,
    total_amount NUMERIC(15, 2),
    status VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT
);
CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    price_at_purchase NUMERIC(12, 2),
    tax_rate NUMERIC(5, 4)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    table_name VARCHAR(100),
    old_value TEXT,
    new_value TEXT,
    changed_by VARCHAR(100),
    event_timestamp TIMESTAMP
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_user;
GRANT SELECT ON TABLE categories TO app_user;
GRANT SELECT ON TABLE departments TO app_user;
GRANT SELECT ON TABLE audit_logs TO app_user;
GRANT SELECT ON TABLE customers TO report_reader;
GRANT SELECT ON TABLE orders TO report_reader;
GRANT SELECT ON TABLE order_items TO report_reader;
GRANT SELECT ON TABLE products TO report_reader;
GRANT SELECT ON TABLE categories TO report_reader;
GRANT SELECT ON TABLE departments TO report_reader;
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN account_tier VARCHAR(20) DEFAULT 'BRONZE';
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN carrier_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN delivery_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(255);
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE categories ADD COLUMN icon_path VARCHAR(500);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Sales', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Engineering', 'Building B', 1200000.00);
INSERT INTO categories (category_id, name, description, active_flag) VALUES (1, 'Electronics', 'Gadgets and devices', TRUE);
INSERT INTO categories (category_id, name, description, active_flag) VALUES (2, 'Books', 'Printed materials', TRUE);
INSERT INTO customers (customer_id, first_name, last_name, email, registration_date) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2023-01-01');
INSERT INTO customers (customer_id, first_name, last_name, email, registration_date) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2023-02-15');
INSERT INTO products (product_id, category_id, product_name, unit_price, stock_quantity) VALUES (101, 1, 'Laptop', 999.99, 50);
INSERT INTO products (product_id, category_id, product_name, unit_price, stock_quantity) VALUES (102, 1, 'Mouse', 25.50, 200);
INSERT INTO products (product_id, category_id, product_name, unit_price, stock_quantity) VALUES (201, 2, 'History of Rome', 35.00, 100);
INSERT INTO orders (order_id, customer_id, order_date, total_amount, status) VALUES (1001, 1, CURRENT_TIMESTAMP, 1025.49, 'PENDING');
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, price_at_purchase) VALUES (5001, 1001, 101, 1, 999.99);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, price_at_purchase) VALUES (5002, 1001, 102, 1, 25.50);
INSERT INTO audit_logs (event_name, table_name, changed_by, event_timestamp) VALUES ('INITIALIZE', 'ALL', 'SYSTEM', CURRENT_TIMESTAMP)