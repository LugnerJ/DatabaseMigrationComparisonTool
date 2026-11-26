DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(12, 2) DEFAULT 0.00,
    region VARCHAR(50),
    preferences TEXT
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200),
    sku VARCHAR(50) UNIQUE,
    price DECIMAL(12, 2),
    stock_quantity INTEGER,
    category VARCHAR(100),
    supplier_name VARCHAR(200),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2),
    status VARCHAR(50),
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price DECIMAL(12, 2),
    discount DECIMAL(5, 2),
    subtotal DECIMAL(12, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    severity_level INTEGER
);
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON customers TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO admin_user;
INSERT INTO customers (first_name, last_name, email, region) VALUES ('John', 'Doe', 'john.doe@example.com', 'North');
INSERT INTO customers (first_name, last_name, email, region) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'South');
INSERT INTO products (product_name, sku, price, stock_quantity) VALUES ('Laptop', 'LAP-001', 1200.00, 50);
INSERT INTO products (product_name, sku, price, stock_quantity) VALUES ('Mouse', 'MOU-001', 25.00, 200);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.00, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.00);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 1, 'admin_user', 1);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
INSERT INTO customers (first_name, last_name, email, region, phone_number) VALUES ('Alice', 'Brown', 'alice.b@example.com', 'East', '555-0101');
INSERT INTO customers (first_name, last_name, email, region, phone_number) VALUES ('Bob', 'White', 'bob.w@example.com', 'West', '555-0102');
INSERT INTO products (product_name, sku, price, stock_quantity, description) VALUES ('Keyboard', 'KEY-001', 45.00, 150, 'Mechanical keyboard');
INSERT INTO products (product_name, sku, price, stock_quantity, description) VALUES ('Monitor', 'MON-001', 300.00, 30, '4K Display');
INSERT INTO orders (customer_id, total_amount, status, tracking_number) VALUES (2, 45.00, 'SHIPPED', 'TRK123456');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 2, 1, 25.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 3, 1, 45.00);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'orders', 2, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('UPDATE', 'products', 1, 'admin_user', 2);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('UPDATE', 'products', 2, 'admin_user', 2);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 3, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 4, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 3, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 4, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'order_items', 3, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'order_items', 4, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('UPDATE', 'orders', 1, 'admin_user', 2);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('DELETE', 'products', 1, 'admin_user', 3);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('DELETE', 'customers', 1, 'admin_user', 3);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 5, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 6, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 5, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 6, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'orders', 3, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'order_items', 5, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('UPDATE', 'orders', 2, 'admin_user', 2);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 7, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 8, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 7, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 8, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'orders', 4, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'order_items', 6, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('UPDATE', 'orders', 3, 'admin_user', 2);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('DELETE', 'products', 2, 'admin_user', 3);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('DELETE', 'customers', 2, 'admin_user', 3);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 9, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 10, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 9, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 10, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'orders', 5, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'order_items', 7, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('UPDATE', 'orders', 4, 'admin_user', 2);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('DELETE', 'products', 3, 'admin_user', 3);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('DELETE', 'customers', 3, 'admin_user', 3);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 11, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'customers', 12, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 11, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'products', 12, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'orders', 6, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('INSERT', 'order_items', 8, 'admin_user', 1);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('UPDATE', 'orders', 5, 'admin_user', 2);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('DELETE', 'products', 4, 'admin_user', 3);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, severity_level) VALUES ('DELETE', 'customers', 4, 'admin_user', 3)