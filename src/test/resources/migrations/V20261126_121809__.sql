DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    name VARCHAR(200),
    description TEXT,
    price NUMERIC(12, 2),
    stock_count INTEGER
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(12, 2)
);
CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price NUMERIC(12, 2)
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(50)
);
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john@example.com');
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (2, 'Jane', 'Smith', 'jane@example.com');
INSERT INTO products (product_id, name, description, price, stock_count) VALUES (1, 'Laptop', 'High-end gaming laptop', 1500.00, 10);
INSERT INTO products (product_id, name, description, price, stock_count) VALUES (2, 'Mouse', 'Wireless ergonomic mouse', 25.00, 50);
INSERT INTO products (product_id, name, description, price, stock_count) VALUES (3, 'Keyboard', 'Mechanical keyboard', 80.00, 30);
INSERT INTO orders (order_id, customer_id, order_date, status, total_amount) VALUES (1, 1, CURRENT_TIMESTAMP, 'COMPLETED', 1525.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1, 1500.00);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price) VALUES (2, 1, 2, 1, 25.00);
GRANT SELECT, INSERT, UPDATE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user;
GRANT SELECT, INSERT ON audit_logs TO service_user;
ALTER TABLE customers ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE customers ADD COLUMN city VARCHAR(100);
ALTER TABLE customers ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE products ADD COLUMN category VARCHAR(50);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE products ADD COLUMN weight NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE orders ADD COLUMN shipping_address VARCHAR(500);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE order_items ADD COLUMN discount NUMERIC(10, 2);
ALTER TABLE order_items ADD COLUMN tax_amount NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN client_info VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN processed_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN additional_metadata TEXT;
ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN referer_url VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN response_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE products ADD COLUMN discount_price NUMERIC(12, 2);
ALTER TABLE products ADD COLUMN is_featured BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN rating NUMERIC(3, 2);
ALTER TABLE products ADD COLUMN review_count INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN courier_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN delivery_notes TEXT;
ALTER TABLE orders ADD COLUMN gift_message TEXT;
ALTER TABLE orders ADD COLUMN invoice_number VARCHAR(50);
ALTER TABLE order_items ADD COLUMN return_status VARCHAR(50);
ALTER TABLE order_items ADD COLUMN shipment_date TIMESTAMP;
ALTER TABLE order_items ADD COLUMN package_weight NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE audit_logs ADD COLUMN query_params TEXT;
ALTER TABLE audit_logs ADD COLUMN db_node_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN execution_plan TEXT;
ALTER TABLE audit_logs ADD COLUMN cpu_usage_percent NUMERIC(5, 2);
ALTER TABLE audit_logs ADD COLUMN memory_usage_mb INTEGER;
ALTER TABLE audit_logs ADD COLUMN disk_io_reads INTEGER;
ALTER TABLE audit_logs ADD COLUMN disk_io_writes INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN deadlock_detected BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN lock_wait_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN schema_version VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN login_attempts INTEGER;
ALTER TABLE audit_logs ADD COLUMN is_success BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN source_module VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN log_priority INTEGER;
ALTER TABLE audit_logs ADD COLUMN alert_triggered BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN recipient_email VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN notification_timestamp TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN ack_user VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ack_timestamp TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN comments TEXT;
ALTER TABLE audit_logs ADD COLUMN tags TEXT;
ALTER TABLE audit_logs ADD COLUMN retention_days INTEGER;
ALTER TABLE audit_logs ADD COLUMN archive_path VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN purged_date TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN remote_server_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN checksum VARCHAR(256);
ALTER TABLE audit_logs ADD COLUMN validation_result VARCHAR(50)