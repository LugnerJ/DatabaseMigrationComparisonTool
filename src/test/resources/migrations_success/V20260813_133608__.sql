DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS sales_user;
DROP ROLE IF EXISTS admin_user;
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    category VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2) NOT NULL,
    shipping_address TEXT,
    tracking_number VARCHAR(100)
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL
);
CREATE USER sales_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO sales_user;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO sales_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO sales_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO sales_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN weight_grams NUMERIC(10, 2);
ALTER TABLE products ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_status VARCHAR(50);
INSERT INTO customers (name, email) VALUES ('John Doe', 'john@example.com');
INSERT INTO customers (name, email) VALUES ('Jane Smith', 'jane@example.com');
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-001', 'Widget A', 19.99, 100);
INSERT INTO products (sku, name, price, stock_quantity) VALUES ('PROD-002', 'Gadget B', 49.99, 50);
INSERT INTO orders (customer_id, total_amount, shipping_address) VALUES (1, 69.98, '123 Maple St');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 19.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 2, 1, 49.99);
UPDATE products SET price = 24.99 WHERE sku = 'PROD-001';
UPDATE customers SET status = 'premium' WHERE email = 'john@example.com';
DELETE FROM order_items WHERE quantity <= 0;
CREATE TABLE audit_logs (id SERIAL PRIMARY KEY, event_desc TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO audit_logs (event_desc) VALUES ('Initialized database structure');
INSERT INTO audit_logs (event_desc) VALUES ('Created sales_user and admin_user');
INSERT INTO audit_logs (event_desc) VALUES ('Populated initial customer data');
INSERT INTO audit_logs (event_desc) VALUES ('Populated initial product data');
INSERT INTO audit_logs (event_desc) VALUES ('Initial order processing complete');
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN operator_name VARCHAR(100);
CREATE TABLE shipping_info (id SERIAL PRIMARY KEY, order_id INTEGER REFERENCES orders(id), carrier VARCHAR(100), estimated_delivery DATE);
INSERT INTO shipping_info (order_id, carrier, estimated_delivery) VALUES (1, 'FedEx', CURRENT_DATE + INTERVAL '3 days');
ALTER TABLE shipping_info ADD COLUMN signature_required BOOLEAN DEFAULT FALSE;
INSERT INTO audit_logs (event_desc, severity_level) VALUES ('Added shipping_info table', 'INFO');
UPDATE customers SET loyalty_points = 100 WHERE id = 1;
UPDATE customers SET loyalty_points = 50 WHERE id = 2;
INSERT INTO audit_logs (event_desc, severity_level) VALUES ('Updated loyalty points', 'LOW');
CREATE TABLE warehouse_locations (id SERIAL PRIMARY KEY, location_name VARCHAR(100), zone_code VARCHAR(10));
INSERT INTO warehouse_locations (location_name, zone_code) VALUES ('Main Warehouse', 'A1');
INSERT INTO warehouse_locations (location_name, zone_code) VALUES ('Secondary Storage', 'B2');
ALTER TABLE products ADD COLUMN location_id INTEGER REFERENCES warehouse_locations(id);
INSERT INTO audit_logs (event_desc) VALUES ('Integration of warehouse management');
INSERT INTO audit_logs (event_desc) VALUES ('Migration completed successfully');
COMMIT;