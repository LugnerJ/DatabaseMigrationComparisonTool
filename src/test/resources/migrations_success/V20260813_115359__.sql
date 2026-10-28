DROP TABLE IF EXISTS analytics_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    membership_level VARCHAR(50) DEFAULT 'BRONZE'
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    total_amount NUMERIC(15, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'PENDING',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_inventory (
    sku VARCHAR(50) PRIMARY KEY,
    product_name VARCHAR(200),
    stock_count INTEGER DEFAULT 0,
    price NUMERIC(12, 2),
    warehouse_location VARCHAR(10)
);

CREATE TABLE user_sessions (
    session_id UUID PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    login_time TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE analytics_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_data TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON customers TO service_app;
GRANT SELECT, INSERT, UPDATE ON orders TO service_app;
GRANT SELECT, INSERT ON user_sessions TO service_app;
GRANT SELECT ON product_inventory TO service_app;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON analytics_logs TO reporting_user;

INSERT INTO customers (username, email, membership_level) VALUES ('alice_dev', 'alice@example.com', 'GOLD');
INSERT INTO customers (username, email, membership_level) VALUES ('bob_manager', 'bob@example.com', 'SILVER');
INSERT INTO customers (username, email, membership_level) VALUES ('charlie_guest', 'charlie@example.com', 'BRONZE');

INSERT INTO product_inventory (sku, product_name, stock_count, price, warehouse_location) VALUES ('SKU-001', 'Widget A', 100, 19.99, 'WH-01');
INSERT INTO product_inventory (sku, product_name, stock_count, price, warehouse_location) VALUES ('SKU-002', 'Gadget B', 50, 49.99, 'WH-02');

INSERT INTO orders (customer_id, total_amount, status) SELECT id, 59.97, 'COMPLETED' FROM customers WHERE username = 'alice_dev';
INSERT INTO orders (customer_id, total_amount, status) SELECT id, 19.99, 'PENDING' FROM customers WHERE username = 'bob_manager';

INSERT INTO analytics_logs (event_type, event_data) VALUES ('LOGIN', 'User logged in from IP 192.168.1.1');
INSERT INTO analytics_logs (event_type, event_data) VALUES ('PURCHASE', 'User performed transaction ID 1001');

ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);

CREATE INDEX idx_customers_username ON customers(username);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_product_sku ON product_inventory(sku);

UPDATE customers SET preferred_language = 'EN' WHERE username = 'alice_dev';
UPDATE customers SET preferred_language = 'FR' WHERE username = 'bob_manager';

INSERT INTO analytics_logs (event_type, event_data) VALUES ('MIGRATION_COMPLETED', 'Schema initialized successfully');

SELECT count(*) FROM customers;
SELECT count(*) FROM orders;
SELECT sum(total_amount) FROM orders;

ALTER TABLE customers ADD COLUMN internal_notes TEXT;
ALTER TABLE product_inventory ADD COLUMN last_restocked TIMESTAMP;

INSERT INTO analytics_logs (event_type, event_data) VALUES ('SYSTEM_UPDATE', 'Added additional meta columns');

COMMIT;

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_trail (table_name, operation) VALUES ('customers', 'UPDATE');
INSERT INTO audit_trail (table_name, operation) VALUES ('orders', 'INSERT');

COMMIT;

CREATE TABLE temp_report_storage (
    id SERIAL PRIMARY KEY,
    report_name VARCHAR(100),
    report_content TEXT,
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

INSERT INTO temp_report_storage (report_name, report_content) VALUES ('Monthly_Sales', 'Report Data Placeholder');
COMMIT;