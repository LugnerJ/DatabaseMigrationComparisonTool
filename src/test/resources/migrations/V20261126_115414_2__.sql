DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    loyalty_points INTEGER DEFAULT 0,
    metadata_json TEXT
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    base_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    description TEXT,
    is_discontinued BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50)
);
CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    line_total NUMERIC(12, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100),
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user;
GRANT SELECT, INSERT ON audit_logs TO service_user;
CREATE INDEX idx_customer_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-001', 'Widget A', 19.99, 100);
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-002', 'Widget B', 29.99, 50);
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-003', 'Widget C', 39.99, 25);
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-004', 'Widget D', 49.99, 10);
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-005', 'Widget E', 59.99, 5);
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-006', 'Widget F', 69.99, 0);
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-007', 'Widget G', 79.99, 100);
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-008', 'Widget H', 89.99, 200);
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-009', 'Widget I', 99.99, 300);
INSERT INTO products (sku, product_name, base_price, stock_quantity) VALUES ('PROD-010', 'Widget J', 109.99, 400);
INSERT INTO audit_logs (user_name, table_name, action_type, details) VALUES ('admin', 'customers', 'INSERT', 'Created initial customer');
INSERT INTO audit_logs (user_name, table_name, action_type, details) VALUES ('admin', 'products', 'INSERT', 'Populated initial product inventory');
ALTER TABLE customers ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_tier VARCHAR(20) DEFAULT 'BRONZE';
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_grams INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS manufacturer VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS is_gift BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS discount_applied NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
COMMENT ON TABLE customers IS 'Stores client profile data';
COMMENT ON TABLE products IS 'Inventory list of items available';
COMMENT ON TABLE orders IS 'Primary transactions storage';
COMMENT ON TABLE order_items IS 'Line items for individual orders';
COMMENT ON TABLE audit_logs IS 'System activity records';
UPDATE customers SET loyalty_tier = 'GOLD' WHERE email = 'john.doe@example.com';
UPDATE products SET manufacturer = 'Global Inc' WHERE stock_quantity > 0;
INSERT INTO audit_logs (user_name, table_name, action_type, details) VALUES ('admin', 'migration', 'UPDATE', 'Completed post-creation configuration');
INSERT INTO audit_logs (user_name, table_name, action_type, details) VALUES ('admin', 'migration', 'STATUS', 'Migration finalized successfully');
COMMIT;