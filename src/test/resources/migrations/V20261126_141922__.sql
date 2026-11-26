DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS service_user_app;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100),
    processed_by VARCHAR(100),
    notes TEXT
);
CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    stock_quantity INTEGER DEFAULT 0,
    unit_price DECIMAL(15, 2) DEFAULT 0.00,
    supplier_name VARCHAR(255),
    warehouse_location VARCHAR(100),
    reorder_level INTEGER DEFAULT 10,
    last_restock_date TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_initiated VARCHAR(100),
    table_affected VARCHAR(100),
    row_id INTEGER,
    details TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    is_critical BOOLEAN DEFAULT FALSE
);
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON customers TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO service_user_app;
GRANT SELECT, INSERT ON inventory_items TO service_user_app;
GRANT INSERT ON audit_logs TO service_user_app;
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE customers ADD COLUMN birth_date DATE;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN discount_amount DECIMAL(15, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN tax_amount DECIMAL(15, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE inventory_items ADD COLUMN weight_kg DECIMAL(10, 3);
ALTER TABLE inventory_items ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE inventory_items ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory_items ADD COLUMN vendor_contact_email VARCHAR(255);
ALTER TABLE inventory_items ADD COLUMN manufacturer_code VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id UUID;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN system_module VARCHAR(100);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO inventory_items (sku, product_name, stock_quantity, unit_price) VALUES ('SKU-001', 'Widget A', 100, 19.99);
INSERT INTO inventory_items (sku, product_name, stock_quantity, unit_price) VALUES ('SKU-002', 'Widget B', 50, 29.99);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 19.99, 'completed');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'customers', 'Created new customer John Doe');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'inventory_items', 'Added initial stock for Widget A');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Placed order for customer 1');
UPDATE customers SET loyalty_points = 100 WHERE customer_id = 1;
UPDATE inventory_items SET stock_quantity = 95 WHERE sku = 'SKU-001';
UPDATE orders SET status = 'shipped' WHERE order_id = 1;
UPDATE customers SET is_active = FALSE WHERE email = 'jane.smith@example.com';
UPDATE inventory_items SET unit_price = 21.99 WHERE sku = 'SKU-001';
UPDATE audit_logs SET is_critical = TRUE WHERE event_type = 'DELETE';
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('UPDATE', 'customers', 'Updated loyalty points for customer 1');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('UPDATE', 'orders', 'Changed status to shipped');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('UPDATE', 'inventory_items', 'Price adjustment for SKU-001');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('UPDATE', 'customers', 'Deactivated account for email jane.smith@example.com');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 1');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 2');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 3');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 4');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 5');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 6');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 7');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 8');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 9');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 10');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 11');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 12');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 13');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 14');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 15');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 16');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 17');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 18');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 19');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 20');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 21');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 22');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 23');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 24');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 25');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 26');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 27');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 28');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 29');
INSERT INTO audit_logs (event_type, table_affected, details) VALUES ('INSERT', 'orders', 'Dummy audit entry 30')