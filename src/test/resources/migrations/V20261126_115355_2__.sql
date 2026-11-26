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
    email VARCHAR(255),
    phone VARCHAR(20),
    created_at TIMESTAMP,
    status VARCHAR(50),
    notes TEXT,
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2),
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    sku VARCHAR(50) UNIQUE,
    product_name VARCHAR(255),
    description TEXT,
    category VARCHAR(100),
    unit_price NUMERIC(12, 2),
    stock_quantity INTEGER DEFAULT 0,
    min_stock_level INTEGER,
    supplier_name VARCHAR(255),
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(100),
    color VARCHAR(50),
    material VARCHAR(100),
    warranty_months INTEGER,
    created_at TIMESTAMP
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP,
    total_amount NUMERIC(15, 2),
    shipping_address VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    order_status VARCHAR(50),
    payment_method VARCHAR(50),
    is_paid BOOLEAN DEFAULT FALSE,
    tracking_number VARCHAR(100),
    estimated_delivery TIMESTAMP,
    discount_code VARCHAR(50),
    tax_amount NUMERIC(12, 2),
    shipping_cost NUMERIC(10, 2),
    currency CHAR(3)
);
CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    price_at_purchase NUMERIC(12, 2),
    discount_applied NUMERIC(10, 2),
    line_total NUMERIC(15, 2),
    tax_rate NUMERIC(5, 4),
    item_notes TEXT,
    return_eligible BOOLEAN DEFAULT TRUE,
    warranty_start_date DATE,
    shipping_status VARCHAR(50),
    batch_number VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE,
    gift_message TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    user_name VARCHAR(100),
    change_timestamp TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    affected_row_id INTEGER,
    ip_address VARCHAR(45),
    application_name VARCHAR(100),
    session_id VARCHAR(100),
    severity_level VARCHAR(20),
    is_verified BOOLEAN DEFAULT FALSE,
    client_version VARCHAR(50),
    request_id UUID
);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer_id INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS processed_by VARCHAR(100);
GRANT SELECT, INSERT, UPDATE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user;
GRANT SELECT, INSERT ON audit_logs TO service_user;
INSERT INTO customers (customer_id, first_name, last_name, email, created_at) VALUES (1, 'John', 'Doe', 'john.doe@example.com', CURRENT_TIMESTAMP);
INSERT INTO customers (customer_id, first_name, last_name, email, created_at) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', CURRENT_TIMESTAMP);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (101, 'SKU-001', 'Laptop', 1200.00, 50);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (102, 'SKU-002', 'Mouse', 25.50, 200);
INSERT INTO orders (order_id, customer_id, order_date, total_amount, order_status) VALUES (1000, 1, CURRENT_TIMESTAMP, 1225.50, 'PENDING');
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, line_total) VALUES (1, 1000, 101, 1, 1200.00);
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, line_total) VALUES (2, 1000, 102, 1, 25.50);
INSERT INTO audit_logs (table_name, action_type, user_name, change_timestamp) VALUES ('orders', 'INSERT', 'admin', CURRENT_TIMESTAMP);
UPDATE customers SET status = 'ACTIVE' WHERE customer_id = 1;
UPDATE products SET stock_quantity = 49 WHERE product_id = 101;
UPDATE orders SET is_paid = TRUE WHERE order_id = 1000;
UPDATE order_items SET shipping_status = 'SHIPPED' WHERE order_item_id = 1;
UPDATE audit_logs SET is_verified = TRUE WHERE log_id = 1;
ALTER TABLE customers ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE products ALTER COLUMN product_name SET NOT NULL;
ALTER TABLE orders ALTER COLUMN order_date SET NOT NULL;
ALTER TABLE order_items ALTER COLUMN quantity SET NOT NULL;
ALTER TABLE audit_logs ALTER COLUMN action_type SET NOT NULL;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE products ADD COLUMN IF NOT EXISTS reorder_threshold INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS promotional_code VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS error_code VARCHAR(10);
ALTER TABLE customers ALTER COLUMN email SET DEFAULT 'no-reply@domain.com';
ALTER TABLE products ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE orders ALTER COLUMN currency SET DEFAULT 'USD';
ALTER TABLE order_items ALTER COLUMN is_gift SET DEFAULT FALSE;
ALTER TABLE audit_logs ALTER COLUMN severity_level SET DEFAULT 'INFO';
INSERT INTO audit_logs (table_name, action_type, user_name, change_timestamp) VALUES ('products', 'UPDATE', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (table_name, action_type, user_name, change_timestamp) VALUES ('customers', 'UPDATE', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (table_name, action_type, user_name, change_timestamp) VALUES ('orders', 'UPDATE', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (table_name, action_type, user_name, change_timestamp) VALUES ('order_items', 'UPDATE', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (table_name, action_type, user_name, change_timestamp) VALUES ('system', 'MAINTENANCE', 'admin', CURRENT_TIMESTAMP);
COMMIT;