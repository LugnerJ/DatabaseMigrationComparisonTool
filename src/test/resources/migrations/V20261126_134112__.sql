DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS app_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    manufacturer VARCHAR(100),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_method VARCHAR(50),
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT INSERT ON audit_logs TO app_user;

GRANT SELECT ON customers TO report_user;
GRANT SELECT ON products TO report_user;
GRANT SELECT ON orders TO report_user;
GRANT SELECT ON order_items TO report_user;
GRANT SELECT ON audit_logs TO report_user;

INSERT INTO customers (first_name, last_name, email, city) VALUES ('John', 'Doe', 'john.doe@example.com', 'New York');
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'London');
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-001', 'Widget A', 19.99, 100);
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-002', 'Widget B', 25.50, 50);

INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'COMPLETED', 19.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 19.99);

INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, old_value, new_value) 
VALUES ('INSERT', 'customers', 1, 'admin', NULL, '{"first_name": "John"}');

INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, old_value, new_value) 
VALUES ('INSERT', 'customers', 2, 'admin', NULL, '{"first_name": "Jane"}');

ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE products ADD COLUMN description TEXT;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

UPDATE customers SET phone_number = '555-0101' WHERE customer_id = 1;
UPDATE customers SET phone_number = '555-0102' WHERE customer_id = 2;
UPDATE products SET description = 'High quality widget' WHERE sku = 'PROD-001';
UPDATE products SET description = 'Standard widget' WHERE sku = 'PROD-002';
UPDATE orders SET payment_method = 'CREDIT_CARD' WHERE order_id = 1;

INSERT INTO audit_logs (event_type, table_name, record_id, changed_by, ip_address) VALUES ('UPDATE', 'customers', 1, 'admin', '127.0.0.1');

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_products_sku ON products(sku);

ALTER TABLE customers ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'PENDING';
ALTER TABLE order_items ALTER COLUMN quantity SET DEFAULT 1;

COMMENT ON TABLE customers IS 'Store customer profile information';
COMMENT ON TABLE products IS 'Catalogue of available inventory';
COMMENT ON TABLE orders IS 'Recorded sales transactions';
COMMENT ON TABLE order_items IS 'Detailed lines for each order';
COMMENT ON TABLE audit_logs IS 'History of changes';

INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('MAINTENANCE', 'system', 0, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('SCHEMA_UPDATE', 'all', 0, 'admin');

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM audit_logs;

DELETE FROM audit_logs WHERE record_id = 0;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE sku = 'PROD-001';
UPDATE customers SET account_balance = account_balance + 19.99 WHERE customer_id = 1;

ALTER TABLE orders ADD COLUMN shipping_cost NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;

INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('FINAL_MIGRATION_STEP', 'structure', 99, 'admin')