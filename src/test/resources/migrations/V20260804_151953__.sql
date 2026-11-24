DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_user;
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    loyalty_points INT DEFAULT 0,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    product_name VARCHAR(200),
    sku VARCHAR(50) UNIQUE,
    price NUMERIC(12, 2),
    stock_count INT DEFAULT 0,
    category VARCHAR(50),
    supplier_name VARCHAR(100),
    is_discounted BOOLEAN DEFAULT FALSE,
    discount_percentage INT DEFAULT 0
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(12, 2),
    status VARCHAR(20),
    shipping_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100)
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT,
    unit_price NUMERIC(12, 2),
    subtotal NUMERIC(12, 2)
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_user;
GRANT USAGE, SELECT ON SEQUENCE customers_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE products_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_id_seq TO app_user;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('John', 'Doe', 'john.doe@example.com', 'New York');
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'Los Angeles');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Laptop', 'LAP-001', 1200.00, 50);
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Mouse', 'MOU-001', 25.00, 200);
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Keyboard', 'KEY-001', 45.00, 150);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);
ALTER TABLE orders ADD COLUMN internal_notes TEXT;
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.00, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 1, 1, 1200.00, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 2, 1, 25.00, 25.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 1;
UPDATE products SET stock_count = stock_count - 1 WHERE id = 2;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Alice', 'Brown', 'alice@test.com', 'Chicago');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Monitor', 'MON-001', 300.00, 30);
INSERT INTO orders (customer_id, total_amount, status) VALUES (3, 300.00, 'SHIPPED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (2, 4, 1, 300.00, 300.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 4;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Bob', 'White', 'bob@test.com', 'Seattle');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Headphones', 'HEA-001', 150.00, 80);
INSERT INTO orders (customer_id, total_amount, status) VALUES (4, 150.00, 'PROCESSING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (3, 5, 1, 150.00, 150.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 5;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Charlie', 'Green', 'charlie@test.com', 'Boston');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Webcam', 'WEB-001', 80.00, 40);
INSERT INTO orders (customer_id, total_amount, status) VALUES (5, 80.00, 'DELIVERED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (4, 6, 1, 80.00, 80.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 6;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('David', 'Black', 'david@test.com', 'Miami');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('USB Cable', 'USB-001', 10.00, 500);
INSERT INTO orders (customer_id, total_amount, status) VALUES (6, 10.00, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (5, 7, 1, 10.00, 10.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 7;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Eve', 'Yellow', 'eve@test.com', 'Austin');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Mousepad', 'PAD-001', 15.00, 300);
INSERT INTO orders (customer_id, total_amount, status) VALUES (7, 15.00, 'CANCELLED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (6, 8, 1, 15.00, 15.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 8;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Frank', 'Purple', 'frank@test.com', 'Denver');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Desk Lamp', 'LMP-001', 50.00, 100);
INSERT INTO orders (customer_id, total_amount, status) VALUES (8, 50.00, 'SHIPPED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (7, 9, 1, 50.00, 50.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 9;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Grace', 'Orange', 'grace@test.com', 'Phoenix');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Speaker', 'SPK-001', 200.00, 60);
INSERT INTO orders (customer_id, total_amount, status) VALUES (9, 200.00, 'PROCESSING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (8, 10, 1, 200.00, 200.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 10;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Hank', 'Gray', 'hank@test.com', 'Portland');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Hard Drive', 'HDD-001', 90.00, 70);
INSERT INTO orders (customer_id, total_amount, status) VALUES (10, 90.00, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (9, 11, 1, 90.00, 90.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 11;
INSERT INTO customers (first_name, last_name, email, city) VALUES ('Ivy', 'Pink', 'ivy@test.com', 'Atlanta');
INSERT INTO products (product_name, sku, price, stock_count) VALUES ('Charger', 'CHR-001', 30.00, 400);
INSERT INTO orders (customer_id, total_amount, status) VALUES (11, 30.00, 'SHIPPED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (10, 12, 1, 30.00, 30.00);
UPDATE products SET stock_count = stock_count - 1 WHERE id = 12;
SELECT 1;