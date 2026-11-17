DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE,
    product_name VARCHAR(255),
    description TEXT,
    price NUMERIC(12, 2),
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    manufacturer VARCHAR(150),
    weight_kg NUMERIC(8, 2),
    dimensions VARCHAR(50),
    warranty_months INTEGER
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(15, 2),
    shipping_address TEXT,
    tracking_number VARCHAR(100),
    payment_method VARCHAR(50),
    is_gift BOOLEAN DEFAULT FALSE,
    tax_amount NUMERIC(12, 2),
    discount_amount NUMERIC(12, 2),
    notes TEXT
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price NUMERIC(12, 2),
    tax_rate NUMERIC(5, 4),
    line_total NUMERIC(15, 2),
    discount_percent NUMERIC(5, 2),
    returned BOOLEAN DEFAULT FALSE,
    return_date TIMESTAMP,
    warehouse_id INTEGER,
    batch_number VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO customers (first_name, last_name, email, account_balance) VALUES ('John', 'Doe', 'john.doe@example.com', 150.50);
INSERT INTO customers (first_name, last_name, email, account_balance) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 200.75);
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-001', 'Widget A', 19.99, 100);
INSERT INTO products (sku, product_name, price, stock_quantity) VALUES ('PROD-002', 'Gadget B', 49.99, 50);
INSERT INTO orders (customer_id, status, total_amount) VALUES (1, 'PENDING', 19.99);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES (1, 1, 1, 19.99, 19.99);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE customers ADD COLUMN last_login TIMESTAMP;
ALTER TABLE products ADD COLUMN supplier_id INTEGER;
ALTER TABLE products ADD COLUMN reorder_level INTEGER;
ALTER TABLE products ADD COLUMN shelf_life_days INTEGER;
ALTER TABLE products ADD COLUMN image_url VARCHAR(500);
ALTER TABLE orders ADD COLUMN courier_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN expected_delivery_date TIMESTAMP;
ALTER TABLE orders ADD COLUMN payment_transaction_id VARCHAR(255);
ALTER TABLE orders ADD COLUMN internal_memo TEXT;
ALTER TABLE order_items ADD COLUMN gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE order_items ADD COLUMN quality_check_passed BOOLEAN;
ALTER TABLE order_items ADD COLUMN technician_id INTEGER;
ALTER TABLE order_items ADD COLUMN bin_location VARCHAR(20);
INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Johnson', 'alice.j@test.com');
INSERT INTO products (sku, product_name, price) VALUES ('PROD-999', 'Bulk Item', 5.00);
INSERT INTO orders (customer_id, status) VALUES (2, 'SHIPPED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 2, 2, 49.99);
UPDATE customers SET loyalty_points = 10 WHERE customer_id = 1;
UPDATE products SET stock_quantity = 99 WHERE sku = 'PROD-001';
UPDATE orders SET status = 'COMPLETED' WHERE order_id = 1;
UPDATE order_items SET gift_wrap = TRUE WHERE order_item_id = 1;
INSERT INTO customers (first_name, last_name, email) VALUES ('Bob', 'Builder', 'bob@build.com');
INSERT INTO products (sku, product_name, price) VALUES ('PROD-003', 'Hammer', 12.50);
INSERT INTO orders (customer_id, status) VALUES (3, 'CANCELLED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 3, 1, 12.50);
UPDATE customers SET account_balance = 500.00 WHERE customer_id = 3;
UPDATE products SET reorder_level = 10 WHERE sku = 'PROD-003';
UPDATE orders SET total_amount = 12.50 WHERE order_id = 3;
UPDATE order_items SET bin_location = 'A-1' WHERE order_item_id = 3;
INSERT INTO customers (first_name, last_name, email) VALUES ('Charlie', 'Brown', 'cbrown@peanuts.com');
INSERT INTO products (sku, product_name, price) VALUES ('PROD-004', 'Baseball', 8.99);
INSERT INTO orders (customer_id, status) VALUES (4, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (4, 4, 3, 8.99);
UPDATE customers SET loyalty_points = 50 WHERE customer_id = 4;
UPDATE products SET shelf_life_days = 365 WHERE sku = 'PROD-004';
UPDATE orders SET payment_method = 'CREDIT_CARD' WHERE order_id = 4;
UPDATE order_items SET quality_check_passed = TRUE WHERE order_item_id = 4;
INSERT INTO customers (first_name, last_name, email) VALUES ('Dora', 'Explorer', 'dora@map.com');
INSERT INTO products (sku, product_name, price) VALUES ('PROD-005', 'Map', 2.00);
INSERT INTO orders (customer_id, status) VALUES (5, 'COMPLETED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (5, 5, 1, 2.00);
UPDATE customers SET secondary_email = 'dora@explore.com' WHERE customer_id = 5;
UPDATE products SET supplier_id = 101 WHERE sku = 'PROD-005';
UPDATE orders SET courier_name = 'FastShip' WHERE order_id = 5;
UPDATE order_items SET technician_id = 999 WHERE order_item_id = 5;
INSERT INTO customers (first_name, last_name, email) VALUES ('Eve', 'Adams', 'eve@garden.com');
INSERT INTO products (sku, product_name, price) VALUES ('PROD-006', 'Apple', 0.50);
INSERT INTO orders (customer_id, status) VALUES (1, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (6, 6, 10, 0.50);
UPDATE customers SET last_login = CURRENT_TIMESTAMP WHERE customer_id = 1;
UPDATE products SET image_url = 'http://img.com/apple.jpg' WHERE sku = 'PROD-006';
UPDATE orders SET internal_memo = 'Handle with care' WHERE order_id = 6;
UPDATE order_items SET bin_location = 'B-5' WHERE order_item_id = 6;
INSERT INTO customers (first_name, last_name, email) VALUES ('Frank', 'Castle', 'frank@punisher.com');
INSERT INTO products (sku, product_name, price) VALUES ('PROD-007', 'Utility Belt', 250.00);
INSERT INTO orders (customer_id, status) VALUES (2, 'COMPLETED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (7, 7, 1, 250.00);
UPDATE customers SET loyalty_points = 500 WHERE customer_id = 2;
UPDATE products SET reorder_level = 1 WHERE sku = 'PROD-007';
UPDATE orders SET tracking_number = 'TRK99887766' WHERE order_id = 7;
UPDATE order_items SET quality_check_passed = TRUE WHERE order_item_id = 7;
INSERT INTO customers (first_name, last_name, email) VALUES ('Grace', 'Hopper', 'grace@cobol.org');
INSERT INTO products (sku, product_name, price) VALUES ('PROD-008', 'Mainframe', 5000.00);
INSERT INTO orders (customer_id, status) VALUES (3, 'SHIPPED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (8, 8, 1, 5000.00);
UPDATE customers SET account_balance = 10000.00 WHERE customer_id = 3;
UPDATE products SET supplier_id = 555 WHERE sku = 'PROD-008';
UPDATE orders SET expected_delivery_date = CURRENT_TIMESTAMP + INTERVAL '5 days' WHERE order_id = 8;
UPDATE order_items SET technician_id = 1001 WHERE order_item_id = 8;