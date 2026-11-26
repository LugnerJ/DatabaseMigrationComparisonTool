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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active',
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country_code CHAR(2)
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    sku VARCHAR(50) UNIQUE,
    product_name VARCHAR(255),
    unit_price NUMERIC(12, 2),
    stock_quantity INTEGER,
    category VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    weight_kg NUMERIC(8, 3),
    supplier_name VARCHAR(255),
    last_restock_date DATE
);
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(15, 2),
    order_status VARCHAR(50),
    payment_method VARCHAR(50),
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    discount_applied NUMERIC(10, 2),
    tax_amount NUMERIC(10, 2),
    is_shipped BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    unit_price_at_purchase NUMERIC(12, 2),
    line_total NUMERIC(15, 2),
    discount_amount NUMERIC(10, 2),
    notes TEXT,
    is_returned BOOLEAN DEFAULT FALSE,
    return_date TIMESTAMP,
    CONSTRAINT fk_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    operation_context TEXT
);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN gender VARCHAR(10);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN internal_notes TEXT;
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE products ADD COLUMN dimension_x NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN dimension_y NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN dimension_z NUMERIC(8, 2);
ALTER TABLE products ADD COLUMN manufacturing_country VARCHAR(100);
ALTER TABLE orders ADD COLUMN currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE orders ADD COLUMN delivery_instructions TEXT;
ALTER TABLE orders ADD COLUMN estimated_delivery_date DATE;
ALTER TABLE orders ADD COLUMN source_channel VARCHAR(50);
ALTER TABLE orders ADD COLUMN gift_message TEXT;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO service_user;
GRANT SELECT, INSERT ON audit_logs TO service_user;
INSERT INTO customers (customer_id, first_name, last_name, email) VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (1, 'SKU001', 'Widget A', 19.99, 100);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (2, 'SKU002', 'Gadget B', 49.99, 50);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (3, 'SKU003', 'Device C', 99.99, 20);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (4, 'SKU004', 'Tool D', 5.99, 500);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (5, 'SKU005', 'Accessory E', 12.50, 200);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (6, 'SKU006', 'Part F', 2.00, 1000);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (7, 'SKU007', 'Component G', 8.75, 300);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (8, 'SKU008', 'Item H', 15.00, 150);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (9, 'SKU009', 'Module I', 25.00, 75);
INSERT INTO products (product_id, sku, product_name, unit_price, stock_quantity) VALUES (10, 'SKU010', 'Unit J', 35.50, 40);
INSERT INTO orders (order_id, customer_id, total_amount, order_status) VALUES (1, 1, 69.98, 'pending');
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price_at_purchase, line_total) VALUES (1, 1, 1, 1, 19.99, 19.99);
INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price_at_purchase, line_total) VALUES (2, 1, 2, 1, 49.99, 49.99);
INSERT INTO audit_logs (table_name, action_type, changed_by, old_value, new_value) VALUES ('customers', 'INSERT', 'admin', NULL, 'customer_id:1');
INSERT INTO audit_logs (table_name, action_type, changed_by, old_value, new_value) VALUES ('products', 'INSERT', 'admin', NULL, 'sku:SKU001');
INSERT INTO audit_logs (table_name, action_type, changed_by, old_value, new_value) VALUES ('products', 'INSERT', 'admin', NULL, 'sku:SKU002');
INSERT INTO audit_logs (table_name, action_type, changed_by, old_value, new_value) VALUES ('orders', 'INSERT', 'admin', NULL, 'order_id:1');