DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS migration_app_user;
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0,
    address_street TEXT,
    address_city VARCHAR(100),
    address_zip VARCHAR(20)
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    unit_price NUMERIC(15, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    supplier_id INTEGER,
    min_stock_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    last_restock_date TIMESTAMP,
    internal_code UUID DEFAULT gen_random_uuid()
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount NUMERIC(15, 2) DEFAULT 0.00,
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    discount_applied NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    payment_method VARCHAR(50),
    notes TEXT
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price_at_time NUMERIC(15, 2) NOT NULL,
    line_total NUMERIC(15, 2) NOT NULL,
    returned_quantity INTEGER DEFAULT 0,
    shipping_status VARCHAR(50)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO migration_app_user;
GRANT SELECT, INSERT ON audit_logs TO migration_app_user;
INSERT INTO customers (first_name, last_name, email, address_city) VALUES ('John', 'Doe', 'john.doe@example.com', 'New York');
INSERT INTO customers (first_name, last_name, email, address_city) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Los Angeles');
INSERT INTO products (sku, name, unit_price, stock_quantity) VALUES ('PROD-001', 'Widget A', 19.99, 100);
INSERT INTO products (sku, name, unit_price, stock_quantity) VALUES ('PROD-002', 'Widget B', 29.99, 50);
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'COMPLETED', 49.98);
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (1, 1, 1, 19.99, 19.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (1, 2, 1, 29.99, 29.99);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN preferences_newsletter BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3);
ALTER TABLE orders ADD COLUMN estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN priority_level INTEGER DEFAULT 1;
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('customers', 1, 'UPDATE', 'migration_admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('products', 1, 'INSERT', 'migration_admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('orders', 1, 'INSERT', 'migration_admin');
UPDATE customers SET account_balance = 100.50 WHERE id = 1;
UPDATE products SET stock_quantity = 99 WHERE sku = 'PROD-001';
UPDATE orders SET status = 'SHIPPED' WHERE id = 1;
UPDATE order_items SET shipping_status = 'DELIVERED' WHERE order_id = 1;
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('customers', 1, 'UPDATE_BALANCE', 'system');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('products', 1, 'UPDATE_STOCK', 'system');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('orders', 1, 'UPDATE_STATUS', 'system');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('order_items', 1, 'UPDATE_SHIPPING', 'system');
COMMIT;