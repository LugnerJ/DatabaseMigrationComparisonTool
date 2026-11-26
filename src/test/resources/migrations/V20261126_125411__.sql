DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(200),
    sku VARCHAR(50) UNIQUE,
    price DECIMAL(12, 2),
    stock_quantity INTEGER,
    category VARCHAR(100),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2),
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    order_status VARCHAR(50)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price DECIMAL(12, 2),
    discount DECIMAL(10, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    target_table VARCHAR(50),
    target_id INTEGER,
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO customers (first_name, last_name, email, status) VALUES ('John', 'Doe', 'john.doe@example.com', 'active');
INSERT INTO customers (first_name, last_name, email, status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'active');
INSERT INTO customers (first_name, last_name, email, status) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 'inactive');
INSERT INTO products (name, sku, price, stock_quantity, category) VALUES ('Laptop', 'LAP-001', 1200.00, 50, 'Electronics');
INSERT INTO products (name, sku, price, stock_quantity, category) VALUES ('Mouse', 'MOU-001', 25.00, 200, 'Electronics');
INSERT INTO products (name, sku, price, stock_quantity, category) VALUES ('Keyboard', 'KEY-001', 45.00, 150, 'Electronics');
INSERT INTO orders (customer_id, total_amount, payment_method, order_status) VALUES (1, 1225.00, 'Credit Card', 'shipped');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.00);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE products ADD COLUMN weight DECIMAL(8, 2);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN tax_amount DECIMAL(10, 2) DEFAULT 0.00;
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('INSERT', 'customers', 1, 'admin', 'Created new customer John Doe');
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('INSERT', 'products', 1, 'admin', 'Added new product Laptop');
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('INSERT', 'orders', 1, 'admin', 'Placed new order for customer 1');
UPDATE customers SET loyalty_points = 100 WHERE customer_id = 1;
UPDATE products SET stock_quantity = 49 WHERE product_id = 1;
UPDATE products SET stock_quantity = 199 WHERE product_id = 2;
INSERT INTO customers (first_name, last_name, email, status, loyalty_points) VALUES ('Bob', 'Wilson', 'bob.wilson@example.com', 'active', 50);
INSERT INTO customers (first_name, last_name, email, status, loyalty_points) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 'active', 20);
INSERT INTO customers (first_name, last_name, email, status, loyalty_points) VALUES ('Eve', 'Miller', 'eve.miller@example.com', 'active', 75);
INSERT INTO products (name, sku, price, stock_quantity, category, description) VALUES ('Monitor', 'MON-001', 300.00, 30, 'Electronics', '4K Ultra HD');
INSERT INTO products (name, sku, price, stock_quantity, category, description) VALUES ('Desk', 'DSK-001', 150.00, 10, 'Furniture', 'Ergonomic Standing Desk');
INSERT INTO products (name, sku, price, stock_quantity, category, description) VALUES ('Chair', 'CHR-001', 200.00, 15, 'Furniture', 'Mesh Office Chair');
INSERT INTO orders (customer_id, total_amount, payment_method, order_status, tracking_number) VALUES (2, 300.00, 'PayPal', 'pending', 'TRK100001');
INSERT INTO orders (customer_id, total_amount, payment_method, order_status, tracking_number) VALUES (3, 450.00, 'Credit Card', 'processing', 'TRK100002');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 4, 1, 300.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 5, 1, 150.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 6, 1, 200.00);
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('UPDATE', 'customers', 1, 'admin', 'Updated loyalty points');
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('INSERT', 'customers', 4, 'admin', 'Registered Bob');
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('INSERT', 'customers', 5, 'admin', 'Registered Charlie');
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('INSERT', 'products', 4, 'admin', 'Added Monitor');
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('INSERT', 'products', 5, 'admin', 'Added Desk');
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('INSERT', 'orders', 2, 'admin', 'Order for Jane');
UPDATE products SET price = 280.00 WHERE product_id = 4;
UPDATE orders SET order_status = 'completed' WHERE order_id = 1;
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('UPDATE', 'products', 4, 'admin', 'Reduced Monitor Price');
INSERT INTO audit_logs (event_type, target_table, target_id, performed_by, details) VALUES ('UPDATE', 'orders', 1, 'admin', 'Order 1 completed');