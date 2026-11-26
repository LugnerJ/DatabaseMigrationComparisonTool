DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(50),
    manufacturer VARCHAR(100),
    reorder_level INTEGER DEFAULT 10
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING',
    shipping_address VARCHAR(500),
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    line_total DECIMAL(15, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(20),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT INSERT ON audit_logs TO app_user;

GRANT SELECT ON customers TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON audit_logs TO report_user;

ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);

INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('PROD-001', 'Widget A', 19.99, 100, 'Tools');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('PROD-002', 'Widget B', 29.99, 50, 'Tools');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('PROD-003', 'Widget C', 9.99, 200, 'Supplies');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('PROD-004', 'Widget D', 49.99, 20, 'Electronics');
INSERT INTO products (sku, product_name, price, stock_quantity, category) VALUES ('PROD-005', 'Widget E', 5.99, 500, 'Supplies');
INSERT INTO customers (first_name, last_name, email, phone_number) VALUES ('John', 'Doe', 'john.doe@example.com', '555-0101');
INSERT INTO customers (first_name, last_name, email, phone_number) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0102');
INSERT INTO customers (first_name, last_name, email, phone_number) VALUES ('Alice', 'Johnson', 'alice.j@example.com', '555-0103');
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 39.98, 'SHIPPED');
INSERT INTO orders (customer_id, total_amount, status) VALUES (2, 49.99, 'PROCESSING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 2, 19.99, 39.98);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (2, 4, 1, 49.99, 49.99);
INSERT INTO audit_logs (table_name, operation_type, changed_by, old_value, new_value) VALUES ('products', 'INSERT', 'admin', 'NULL', 'Widget A added');
INSERT INTO audit_logs (table_name, operation_type, changed_by, old_value, new_value) VALUES ('customers', 'INSERT', 'admin', 'NULL', 'John Doe registered');

COMMENT ON TABLE customers IS 'Stores client profile data';
COMMENT ON TABLE products IS 'Inventory catalog';
COMMENT ON TABLE orders IS 'Primary transaction records';

ALTER TABLE customers ALTER COLUMN email TYPE VARCHAR(300);
ALTER TABLE products ALTER COLUMN sku TYPE VARCHAR(100);

INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('system', 'MAINTENANCE', 'db_admin');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('system', 'MIGRATION_COMPLETE', 'db_admin');