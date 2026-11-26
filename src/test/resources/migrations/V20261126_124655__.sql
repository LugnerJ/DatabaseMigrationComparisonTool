DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS service_user;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    total_lifetime_spend DECIMAL(15, 2) DEFAULT 0.00
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(50),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'pending',
    shipping_address TEXT,
    billing_address TEXT,
    tax_amount DECIMAL(10, 2),
    shipping_cost DECIMAL(10, 2),
    grand_total DECIMAL(15, 2)
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(10, 2) DEFAULT 0.00,
    line_total DECIMAL(15, 2)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(50),
    entity_id INTEGER,
    operation_type VARCHAR(10),
    user_name VARCHAR(50),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO service_user;
GRANT SELECT, INSERT ON audit_logs TO service_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;
ALTER TABLE customers ADD COLUMN region_code VARCHAR(10);
ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE customers ADD COLUMN loyalty_tier VARCHAR(20);
ALTER TABLE products ADD COLUMN weight_grams DECIMAL(10, 2);
ALTER TABLE products ADD COLUMN dimensions_cm VARCHAR(50);
ALTER TABLE products ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(50);
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(30);
ALTER TABLE orders ADD COLUMN courier_name VARCHAR(50);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
ALTER TABLE orders ADD COLUMN delivery_notes TEXT;
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE order_items ADD COLUMN item_status VARCHAR(20);
ALTER TABLE order_items ADD COLUMN gift_wrap_option BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN return_reason TEXT;
ALTER TABLE order_items ADD COLUMN replacement_id INTEGER;
ALTER TABLE order_items ADD COLUMN internal_note TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
INSERT INTO products (sku, product_name, price, stock_quantity, category, weight_grams) VALUES ('SKU001', 'Widget A', 10.00, 100, 'Tools', 50.00);
INSERT INTO products (sku, product_name, price, stock_quantity, category, weight_grams) VALUES ('SKU002', 'Widget B', 20.00, 50, 'Tools', 100.00);
INSERT INTO products (sku, product_name, price, stock_quantity, category, weight_grams) VALUES ('SKU003', 'Widget C', 30.00, 25, 'Tools', 150.00);
INSERT INTO products (sku, product_name, price, stock_quantity, category, weight_grams) VALUES ('SKU004', 'Widget D', 40.00, 10, 'Tools', 200.00);
INSERT INTO products (sku, product_name, price, stock_quantity, category, weight_grams) VALUES ('SKU005', 'Widget E', 50.00, 5, 'Tools', 250.00);
INSERT INTO customers (first_name, last_name, email, region_code, loyalty_tier) VALUES ('John', 'Doe', 'john@example.com', 'US-NY', 'Gold');
INSERT INTO customers (first_name, last_name, email, region_code, loyalty_tier) VALUES ('Jane', 'Smith', 'jane@example.com', 'US-CA', 'Silver');
INSERT INTO customers (first_name, last_name, email, region_code, loyalty_tier) VALUES ('Bob', 'Brown', 'bob@example.com', 'US-TX', 'Bronze');
INSERT INTO customers (first_name, last_name, email, region_code, loyalty_tier) VALUES ('Alice', 'White', 'alice@example.com', 'US-WA', 'Gold');
INSERT INTO customers (first_name, last_name, email, region_code, loyalty_tier) VALUES ('Charlie', 'Black', 'charlie@example.com', 'US-FL', 'Silver');
INSERT INTO orders (customer_id, status, grand_total, currency_code) VALUES (1, 'completed', 100.00, 'USD');
INSERT INTO orders (customer_id, status, grand_total, currency_code) VALUES (2, 'processing', 50.00, 'USD');
INSERT INTO orders (customer_id, status, grand_total, currency_code) VALUES (3, 'shipped', 75.00, 'USD');
INSERT INTO orders (customer_id, status, grand_total, currency_code) VALUES (4, 'pending', 120.00, 'USD');
INSERT INTO orders (customer_id, status, grand_total, currency_code) VALUES (5, 'cancelled', 0.00, 'USD');