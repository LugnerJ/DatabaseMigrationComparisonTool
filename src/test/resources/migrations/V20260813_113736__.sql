DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_service_user;
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    membership_level INTEGER DEFAULT 1
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(500) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT,
    billing_address TEXT
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(10, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_user;
INSERT INTO customers (first_name, last_name, email, membership_level) VALUES ('John', 'Doe', 'john.doe@example.com', 2);
INSERT INTO customers (first_name, last_name, email, membership_level) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1);
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-001', 'High-End Laptop', 1500.00, 50);
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-002', 'Wireless Mouse', 25.50, 200);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1525.50, 'COMPLETED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1500.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 25.50);
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('CREATE', 'orders', 1, 'system', 'Initial order placement');
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN dimensions VARCHAR(100);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
UPDATE customers SET loyalty_points = 100 WHERE id = 1;
UPDATE products SET stock_quantity = 49 WHERE sku = 'PROD-001';
UPDATE orders SET tracking_number = 'TRK99887766' WHERE id = 1;
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('UPDATE', 'customers', 1, 'admin', 'Updated loyalty points');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('UPDATE', 'products', 1, 'system', 'Reduced stock quantity');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('UPDATE', 'orders', 1, 'system', 'Added tracking number');
INSERT INTO customers (first_name, last_name, email, membership_level, phone_number) VALUES ('Alice', 'Brown', 'alice@test.com', 3, '555-0101');
INSERT INTO products (sku, product_name, price, stock_quantity, supplier_id) VALUES ('PROD-003', 'Keyboard', 45.00, 100, 10);
INSERT INTO orders (customer_id, total_amount, status, payment_method) VALUES (2, 45.00, 'PENDING', 'CREDIT_CARD');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 3, 1, 45.00);
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('CREATE', 'customers', 3, 'web-form', 'User registration');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('CREATE', 'orders', 2, 'web-checkout', 'User checkout');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('INSERT', 'order_items', 3, 'web-checkout', 'Added item to order');
UPDATE products SET price = 42.00 WHERE sku = 'PROD-003';
UPDATE customers SET phone_number = '555-9999' WHERE id = 2;
UPDATE orders SET status = 'PROCESSING' WHERE id = 2;
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('UPDATE', 'products', 3, 'admin', 'Price adjustment');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('UPDATE', 'customers', 2, 'user', 'Updated contact info');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description) VALUES ('UPDATE', 'orders', 2, 'admin', 'Order status update');
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE order_items ADD COLUMN returned BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';
UPDATE customers SET preferred_language = 'en' WHERE id = 1;
UPDATE customers SET preferred_language = 'fr' WHERE id = 2;
UPDATE products SET is_discontinued = FALSE WHERE sku = 'PROD-001';
UPDATE orders SET notes = 'Fragile item' WHERE id = 1;
UPDATE order_items SET returned = FALSE WHERE id = 1;
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('SYSTEM', 'config', 0, 'root', 'Applied schema updates', 'NOTICE');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('MAINTENANCE', 'customers', 0, 'cron', 'Cleanup old sessions', 'DEBUG');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('SECURITY', 'customers', 1, 'admin', 'Password reset', 'WARNING');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('GENERAL', 'orders', 2, 'system', 'Batch processing', 'INFO');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('GENERAL', 'order_items', 3, 'system', 'Data validation', 'INFO');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('MAINTENANCE', 'products', 3, 'cron', 'Stock reconciliation', 'DEBUG');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('ALERT', 'orders', 1, 'monitoring', 'Delay detected', 'CRITICAL');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('GENERAL', 'customers', 3, 'system', 'Newsletter sent', 'INFO');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('GENERAL', 'products', 2, 'system', 'Update price list', 'INFO');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by, description, severity_level) VALUES ('GENERAL', 'orders', 2, 'system', 'Email confirmation', 'INFO')