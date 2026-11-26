DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS service_user_prod;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE,
    product_name VARCHAR(200),
    price NUMERIC(12, 2),
    stock_quantity INTEGER,
    category VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    supplier_id INTEGER
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    shipping_address TEXT,
    order_status VARCHAR(50)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price NUMERIC(12, 2),
    discount_applied NUMERIC(5, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(50),
    entity_id INTEGER,
    change_type VARCHAR(20),
    performed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);

CREATE USER service_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON customers TO service_user_prod;
GRANT SELECT, INSERT, UPDATE ON products TO service_user_prod;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user_prod;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user_prod;
GRANT SELECT, INSERT ON audit_logs TO service_user_prod;

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN membership_level VARCHAR(50);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE products ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN courier_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN priority_level INTEGER;
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE order_items ADD COLUMN fulfillment_center_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);

INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Robert', 'Brown', 'robert.brown@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Emily', 'Davis', 'emily.davis@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Michael', 'Wilson', 'michael.wilson@example.com');

INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-001', 'Widget A', 10.99, 100);
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-002', 'Widget B', 25.50, 50);
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-003', 'Widget C', 5.00, 500);
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-004', 'Widget D', 100.00, 10);
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-005', 'Widget E', 15.75, 200);

INSERT INTO orders (customer_id, total_amount, order_status) VALUES (1, 35.50, 'PENDING');
INSERT INTO orders (customer_id, total_amount, order_status) VALUES (2, 100.00, 'SHIPPED');
INSERT INTO orders (customer_id, total_amount, order_status) VALUES (3, 25.50, 'PROCESSING');
INSERT INTO orders (customer_id, total_amount, order_status) VALUES (4, 10.99, 'DELIVERED');
INSERT INTO orders (customer_id, total_amount, order_status) VALUES (5, 5.00, 'CANCELLED');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 10.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 24.51);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 4, 1, 100.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 2, 1, 25.50);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (4, 1, 1, 10.99);

COMMENT ON TABLE customers IS 'Stores client profiles and billing details';
COMMENT ON TABLE products IS 'Inventory catalog for retail items';
COMMENT ON TABLE orders IS 'Sales orders processed through the system';
COMMENT ON TABLE order_items IS 'Detailed line items per order';
COMMENT ON TABLE audit_logs IS 'System-wide event logging for compliance';

ALTER TABLE customers ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE products ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE orders ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE order_items ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);

INSERT INTO audit_logs (entity_name, entity_id, change_type, performed_by) VALUES ('SYSTEM', 0, 'INITIALIZE', 'ADMIN');
INSERT INTO audit_logs (entity_name, entity_id, change_type, performed_by) VALUES ('SYSTEM', 0, 'USER_CREATED', 'ADMIN');
INSERT INTO audit_logs (entity_name, entity_id, change_type, performed_by) VALUES ('SYSTEM', 0, 'SCHEMA_LOADED', 'ADMIN');
INSERT INTO audit_logs (entity_name, entity_id, change_type, performed_by) VALUES ('SYSTEM', 0, 'PERMISSIONS_SET', 'ADMIN');
INSERT INTO audit_logs (entity_name, entity_id, change_type, performed_by) VALUES ('SYSTEM', 0, 'INITIAL_DATA_LOAD', 'ADMIN')