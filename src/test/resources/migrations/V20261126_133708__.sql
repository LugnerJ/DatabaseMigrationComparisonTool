DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(12, 2) DEFAULT 0.00,
    address_line1 TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    category VARCHAR(100),
    supplier_name VARCHAR(200),
    description TEXT,
    last_restock_date DATE,
    is_discontinued BOOLEAN DEFAULT FALSE,
    min_stock_level INTEGER DEFAULT 10
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(50) NOT NULL,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    notes TEXT
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_amount DECIMAL(12, 2) DEFAULT 0.00,
    subtotal DECIMAL(12, 2) NOT NULL
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO application_user;
GRANT SELECT ON TABLE customers TO report_user;
GRANT SELECT ON TABLE products TO report_user;
GRANT SELECT ON TABLE orders TO report_user;
GRANT SELECT ON TABLE order_items TO report_user;
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO customers (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Laptop', 'LAP-001', 1200.00, 50);
INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Mouse', 'MSE-001', 25.00, 200);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.00, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 1, 1, 1200.00, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (1, 2, 1, 25.00, 25.00);
ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE products ADD COLUMN weight_grams INTEGER;
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE orders ADD COLUMN estimated_delivery DATE;
ALTER TABLE orders ADD COLUMN discount_code VARCHAR(20);
ALTER TABLE order_items ADD COLUMN tax_amount DECIMAL(10, 2);
ALTER TABLE customers RENAME COLUMN address_line1 TO street_address;
ALTER TABLE products RENAME COLUMN stock_quantity TO current_inventory;
ALTER TABLE orders RENAME COLUMN notes TO internal_comments;
INSERT INTO customers (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice.b@provider.net');
INSERT INTO customers (first_name, last_name, email) VALUES ('Bob', 'White', 'bob.w@provider.net');
INSERT INTO products (product_name, sku, unit_price, current_inventory) VALUES ('Keyboard', 'KEY-001', 45.00, 150);
INSERT INTO products (product_name, sku, unit_price, current_inventory) VALUES ('Monitor', 'MON-001', 300.00, 30);
INSERT INTO orders (customer_id, total_amount, status) VALUES (2, 300.00, 'SHIPPED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (2, 4, 1, 300.00, 300.00);
INSERT INTO orders (customer_id, total_amount, status) VALUES (3, 45.00, 'PROCESSING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (3, 3, 1, 45.00, 45.00);
INSERT INTO customers (first_name, last_name, email) VALUES ('Charlie', 'Davis', 'c.davis@webmail.com');
INSERT INTO products (product_name, sku, unit_price, current_inventory) VALUES ('Webcam', 'CAM-001', 80.00, 75);
INSERT INTO orders (customer_id, total_amount, status) VALUES (4, 80.00, 'COMPLETED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (4, 5, 1, 80.00, 80.00);
INSERT INTO customers (first_name, last_name, email) VALUES ('Diana', 'Evans', 'diana.e@webmail.com');
INSERT INTO products (product_name, sku, unit_price, current_inventory) VALUES ('Headset', 'HDS-001', 60.00, 120);
INSERT INTO orders (customer_id, total_amount, status) VALUES (5, 60.00, 'CANCELLED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (5, 6, 1, 60.00, 60.00);
INSERT INTO customers (first_name, last_name, email) VALUES ('Frank', 'Foster', 'f.foster@domain.com');
INSERT INTO products (product_name, sku, unit_price, current_inventory) VALUES ('USB Cable', 'USB-001', 10.00, 500);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 10.00, 'PENDING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (6, 7, 1, 10.00, 10.00);
INSERT INTO customers (first_name, last_name, email) VALUES ('Grace', 'Green', 'g.green@domain.com');
INSERT INTO products (product_name, sku, unit_price, current_inventory) VALUES ('Adapter', 'ADP-001', 15.00, 300);
INSERT INTO orders (customer_id, total_amount, status) VALUES (2, 15.00, 'SHIPPED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (7, 8, 1, 15.00, 15.00);
INSERT INTO customers (first_name, last_name, email) VALUES ('Henry', 'Hall', 'h.hall@service.com');
INSERT INTO products (product_name, sku, unit_price, current_inventory) VALUES ('Battery', 'BAT-001', 5.00, 1000);
INSERT INTO orders (customer_id, total_amount, status) VALUES (3, 5.00, 'PROCESSING');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (8, 9, 1, 5.00, 5.00);
INSERT INTO customers (first_name, last_name, email) VALUES ('Ivy', 'Irons', 'ivy.i@service.com');
INSERT INTO products (product_name, sku, unit_price, current_inventory) VALUES ('Case', 'CAS-001', 40.00, 90);
INSERT INTO orders (customer_id, total_amount, status) VALUES (4, 40.00, 'COMPLETED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (9, 10, 1, 40.00, 40.00);
INSERT INTO customers (first_name, last_name, email) VALUES ('Jack', 'Jones', 'j.jones@tech.com');
INSERT INTO products (product_name, sku, unit_price, current_inventory) VALUES ('Stand', 'STN-001', 20.00, 110);
INSERT INTO orders (customer_id, total_amount, status) VALUES (5, 20.00, 'CANCELLED');
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (10, 11, 1, 20.00, 20.00);
UPDATE customers SET is_active = FALSE WHERE customer_id = 5;
UPDATE products SET current_inventory = 0 WHERE product_id = 2;
UPDATE orders SET status = 'DELIVERED' WHERE order_id = 2;
UPDATE order_items SET discount_amount = 5.00 WHERE order_item_id = 1;
UPDATE customers SET account_balance = 100.00 WHERE customer_id = 1;
UPDATE products SET category = 'Electronics' WHERE product_id = 1;
UPDATE orders SET payment_method = 'Credit Card' WHERE order_id = 1;
UPDATE order_items SET tax_amount = 2.00 WHERE order_item_id = 2;
UPDATE customers SET city = 'New York' WHERE customer_id = 1;
UPDATE products SET brand = 'TechCo' WHERE product_id = 1;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '3 days' WHERE order_id = 1;
UPDATE order_items SET discount_amount = 0.00 WHERE order_item_id = 3;
UPDATE customers SET city = 'Los Angeles' WHERE customer_id = 2;
UPDATE products SET brand = 'Logi' WHERE product_id = 2;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '5 days' WHERE order_id = 2;
UPDATE order_items SET tax_amount = 1.00 WHERE order_item_id = 4;
UPDATE customers SET city = 'Chicago' WHERE customer_id = 3;
UPDATE products SET brand = 'Generic' WHERE product_id = 3;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '2 days' WHERE order_id = 3;
UPDATE order_items SET discount_amount = 0.50 WHERE order_item_id = 5;
UPDATE customers SET city = 'Houston' WHERE customer_id = 4;
UPDATE products SET brand = 'SuperCam' WHERE product_id = 4;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '1 day' WHERE order_id = 4;
UPDATE order_items SET tax_amount = 5.00 WHERE order_item_id = 6;
UPDATE customers SET city = 'Phoenix' WHERE customer_id = 5;
UPDATE products SET brand = 'SafeZone' WHERE product_id = 5;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '7 days' WHERE order_id = 5;
UPDATE order_items SET discount_amount = 0.00 WHERE order_item_id = 7;
UPDATE customers SET city = 'Philadelphia' WHERE customer_id = 6;
UPDATE products SET brand = 'PowerUp' WHERE product_id = 6;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '4 days' WHERE order_id = 6;
UPDATE order_items SET tax_amount = 0.50 WHERE order_item_id = 8;
UPDATE customers SET city = 'San Antonio' WHERE customer_id = 7;
UPDATE products SET brand = 'Connect' WHERE product_id = 7;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '6 days' WHERE order_id = 7;
UPDATE order_items SET discount_amount = 0.25 WHERE order_item_id = 9;
UPDATE customers SET city = 'San Diego' WHERE customer_id = 8;
UPDATE products SET brand = 'Energy' WHERE product_id = 8;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '1 day' WHERE order_id = 8;
UPDATE order_items SET tax_amount = 0.20 WHERE order_item_id = 10;
UPDATE customers SET city = 'Dallas' WHERE customer_id = 9;
UPDATE products SET brand = 'Protect' WHERE product_id = 9;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '2 days' WHERE order_id = 9;
UPDATE order_items SET discount_amount = 1.00 WHERE order_item_id = 1;
UPDATE customers SET city = 'San Jose' WHERE customer_id = 10;
UPDATE products SET brand = 'Steady' WHERE product_id = 10;
UPDATE orders SET estimated_delivery = CURRENT_DATE + INTERVAL '3 days' WHERE order_id = 10;
UPDATE order_items SET tax_amount = 1.00 WHERE order_item_id = 2;