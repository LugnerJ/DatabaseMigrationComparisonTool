DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_user;
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15,2) DEFAULT 0.00,
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(15,2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg DECIMAL(10,3),
    dimensions VARCHAR(100),
    manufacturer VARCHAR(255)
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    total_amount DECIMAL(15,2) DEFAULT 0.00,
    shipping_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    is_gift BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(15,2) NOT NULL,
    discount DECIMAL(15,2) DEFAULT 0.00,
    tax_amount DECIMAL(15,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
    ip_address VARCHAR(50)
);
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO customers (first_name, last_name, email, account_balance) VALUES ('John', 'Doe', 'john.doe@example.com', 100.00);
INSERT INTO customers (first_name, last_name, email, account_balance) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 250.50);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-001', 'Widget A', 19.99, 100);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-002', 'Gadget B', 49.99, 50);
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'COMPLETED', 69.98);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 19.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 49.99);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS supplier_id INTEGER;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS return_status VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id VARCHAR(100);
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('customers', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('products', 1, 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('orders', 1, 'INSERT', 'system');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('order_items', 1, 'INSERT', 'system');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('order_items', 2, 'INSERT', 'system');
UPDATE customers SET account_balance = account_balance - 10 WHERE id = 1;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 1;
UPDATE orders SET status = 'SHIPPED' WHERE id = 1;
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('customers', 1, 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('products', 1, 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('orders', 1, 'UPDATE', 'system');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('customers', 2, 'INSERT', 'migration_script');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('products', 2, 'INSERT', 'migration_script');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 10, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 11, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 12, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 13, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 14, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 15, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 16, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 17, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 18, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 19, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 20, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 21, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 22, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 23, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 24, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 25, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 26, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 27, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 28, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 29, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 30, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 31, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 32, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 33, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 34, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 35, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 36, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 37, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 38, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 39, 'INSERT', 'self');
INSERT INTO audit_logs (table_name, record_id, action_type, changed_by) VALUES ('audit_logs', 40, 'INSERT', 'self')