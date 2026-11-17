DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    total_spend NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    preferences JSON
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    sku VARCHAR(50) UNIQUE,
    name VARCHAR(255),
    price NUMERIC(12, 2),
    stock_quantity INT DEFAULT 0,
    manufacturer VARCHAR(200),
    is_discontinued BOOLEAN DEFAULT FALSE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(15, 2),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    unit_price NUMERIC(12, 2),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(50),
    entity_id INT,
    user_performed VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
GRANT SELECT ON products TO application_user;
GRANT SELECT ON categories TO application_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
INSERT INTO categories (name, description) VALUES ('Electronics', 'Devices and Gadgets');
INSERT INTO categories (name, description) VALUES ('Books', 'Physical and Digital Media');
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'LAP-001', 'Pro Laptop', 1200.00, 50);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (1, 'PHN-002', 'Smart Phone', 800.00, 100);
INSERT INTO products (category_id, sku, name, price, stock_quantity) VALUES (2, 'BOK-001', 'Science Fiction', 15.00, 500);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN dimensions VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN currency VARCHAR(10) DEFAULT 'USD';
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN source_ip VARCHAR(45);
COMMENT ON TABLE customers IS 'Stores central customer account data';
COMMENT ON TABLE orders IS 'Main transactional table for customer orders';
COMMENT ON COLUMN customers.email IS 'Primary contact email address for authentication';
COMMENT ON COLUMN products.price IS 'Unit price in current currency';
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(log_timestamp);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_customers_active ON customers(is_active);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_products_name ON products(name);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_categories_name ON categories(name);
CREATE INDEX idx_audit_logs_event ON audit_logs(event_type);
INSERT INTO audit_logs (event_type, entity_name, entity_id, user_performed, severity_level, source_ip) VALUES ('SETUP', 'SYSTEM', 0, 'admin', 'INFO', '127.0.0.1');
INSERT INTO audit_logs (event_type, entity_name, entity_id, user_performed, severity_level, source_ip) VALUES ('INIT', 'TABLE', 1, 'admin', 'INFO', '127.0.0.1');
INSERT INTO audit_logs (event_type, entity_name, entity_id, user_performed, severity_level, source_ip) VALUES ('INIT', 'TABLE', 2, 'admin', 'INFO', '127.0.0.1');
INSERT INTO audit_logs (event_type, entity_name, entity_id, user_performed, severity_level, source_ip) VALUES ('INIT', 'TABLE', 3, 'admin', 'INFO', '127.0.0.1');
INSERT INTO audit_logs (event_type, entity_name, entity_id, user_performed, severity_level, source_ip) VALUES ('INIT', 'TABLE', 4, 'admin', 'INFO', '127.0.0.1');
INSERT INTO audit_logs (event_type, entity_name, entity_id, user_performed, severity_level, source_ip) VALUES ('INIT', 'TABLE', 5, 'admin', 'INFO', '127.0.0.1');
INSERT INTO audit_logs (event_type, entity_name, entity_id, user_performed, severity_level, source_ip) VALUES ('INIT', 'TABLE', 6, 'admin', 'INFO', '127.0.0.1');
UPDATE customers SET loyalty_points = 100 WHERE is_active = TRUE;
UPDATE products SET stock_quantity = stock_quantity + 10 WHERE stock_quantity < 20;
UPDATE orders SET status = 'COMPLETED' WHERE status = 'PENDING' AND order_date < CURRENT_DATE - INTERVAL '30 days';