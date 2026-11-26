DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(12, 2) DEFAULT 0.00,
    address_line_1 TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    category VARCHAR(100),
    description TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'pending',
    shipping_address TEXT,
    notes TEXT
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price_at_time DECIMAL(12, 2) NOT NULL,
    line_total DECIMAL(12, 2)
);
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_user;
INSERT INTO customers (first_name, last_name, email, account_balance) VALUES ('John', 'Doe', 'john.doe@example.com', 100.50);
INSERT INTO customers (first_name, last_name, email, account_balance) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 250.75);
INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Laptop', 'LAP-001', 1200.00, 10);
INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Mouse', 'MSE-001', 25.00, 50);
INSERT INTO products (product_name, sku, unit_price, stock_quantity) VALUES ('Keyboard', 'KBD-001', 45.00, 30);
INSERT INTO orders (customer_id, total_amount, status) VALUES (1, 1225.00, 'completed');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (1, 1, 1, 1200.00, 1200.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (1, 2, 1, 25.00, 25.00);
ALTER TABLE customers ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE products ADD COLUMN discount_rate DECIMAL(5, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE orders ADD COLUMN tracking_number VARCHAR(100);
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Alice', 'Brown', 'alice@example.com', 50.00, '555-0101');
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Bob', 'White', 'bob@example.com', 0.00, '555-0102');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Monitor', 'MON-001', 300.00, 15, 'TechCorp');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Cable', 'CBL-001', 10.00, 100, 'WireWorks');
INSERT INTO orders (customer_id, total_amount, status, payment_method) VALUES (2, 300.00, 'shipped', 'Credit Card');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (2, 4, 1, 300.00, 300.00);
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Charlie', 'Green', 'charlie@example.com', 10.00, '555-0103');
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Diana', 'Black', 'diana@example.com', 5.00, '555-0104');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Webcam', 'CAM-001', 80.00, 20, 'OpticPro');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Speaker', 'SPK-001', 60.00, 25, 'SoundWave');
INSERT INTO orders (customer_id, total_amount, status, payment_method) VALUES (3, 60.00, 'pending', 'PayPal');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (3, 6, 1, 60.00, 60.00);
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Eve', 'Purple', 'eve@example.com', 100.00, '555-0105');
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Frank', 'Yellow', 'frank@example.com', 200.00, '555-0106');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Headset', 'HDS-001', 120.00, 15, 'AudioLux');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Stand', 'STD-001', 30.00, 40, 'DeskPro');
INSERT INTO orders (customer_id, total_amount, status, payment_method) VALUES (4, 120.00, 'processing', 'Debit Card');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (4, 7, 1, 120.00, 120.00);
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Grace', 'Gray', 'grace@example.com', 500.00, '555-0107');
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Hank', 'Blue', 'hank@example.com', 50.00, '555-0108');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Lamp', 'LMP-001', 40.00, 60, 'LightUp');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Chair', 'CHR-001', 200.00, 5, 'ComfortSeat');
INSERT INTO orders (customer_id, total_amount, status, payment_method) VALUES (5, 200.00, 'shipped', 'Credit Card');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (5, 9, 1, 200.00, 200.00);
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Ivy', 'Red', 'ivy@example.com', 0.00, '555-0109');
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Jack', 'Pink', 'jack@example.com', 300.00, '555-0110');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Desk', 'DSK-001', 500.00, 2, 'WoodCraft');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Rug', 'RUG-001', 150.00, 10, 'HomeDecor');
INSERT INTO orders (customer_id, total_amount, status, payment_method) VALUES (6, 500.00, 'pending', 'PayPal');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (6, 11, 1, 500.00, 500.00);
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Kelly', 'Orange', 'kelly@example.com', 25.00, '555-0111');
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Liam', 'Teal', 'liam@example.com', 75.00, '555-0112');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Mirror', 'MRR-001', 85.00, 12, 'GlassWorks');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Clock', 'CLK-001', 55.00, 18, 'TimeKeep');
INSERT INTO orders (customer_id, total_amount, status, payment_method) VALUES (7, 85.00, 'completed', 'Credit Card');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (7, 13, 1, 85.00, 85.00);
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Mia', 'Gold', 'mia@example.com', 40.00, '555-0113');
INSERT INTO customers (first_name, last_name, email, account_balance, phone_number) VALUES ('Noah', 'Silver', 'noah@example.com', 60.00, '555-0114');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Box', 'BOX-001', 5.00, 500, 'PackAll');
INSERT INTO products (product_name, sku, unit_price, stock_quantity, supplier_name) VALUES ('Tape', 'TPE-001', 2.00, 300, 'PackAll');
INSERT INTO orders (customer_id, total_amount, status, payment_method) VALUES (8, 5.00, 'completed', 'Debit Card');
INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_time, line_total) VALUES (8, 15, 1, 5.00, 5.00);
UPDATE customers SET loyalty_points = 10 WHERE customer_id = 1;
UPDATE customers SET loyalty_points = 20 WHERE customer_id = 2;
UPDATE products SET discount_rate = 0.05 WHERE category = 'Electronics';
UPDATE products SET discount_rate = 0.10 WHERE category = 'Office';
ALTER TABLE order_items ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE orders ADD COLUMN internal_ref VARCHAR(20);
UPDATE orders SET internal_ref = 'REF-' || order_id::text WHERE order_id > 0;
ALTER TABLE products ADD COLUMN shelf_location VARCHAR(10);
UPDATE products SET shelf_location = 'A-1' WHERE product_id < 5;
UPDATE products SET shelf_location = 'B-2' WHERE product_id >= 5;
UPDATE customers SET address_line_1 = '123 Maple St' WHERE customer_id = 1;
UPDATE customers SET city = 'New York' WHERE customer_id = 1;
UPDATE customers SET zip_code = '10001' WHERE customer_id = 1;
UPDATE customers SET address_line_1 = '456 Oak Ave' WHERE customer_id = 2;
UPDATE customers SET city = 'Los Angeles' WHERE customer_id = 2;
UPDATE customers SET zip_code = '90001' WHERE customer_id = 2;
UPDATE customers SET address_line_1 = '789 Pine Rd' WHERE customer_id = 3;
UPDATE customers SET city = 'Chicago' WHERE customer_id = 3;
UPDATE customers SET zip_code = '60601' WHERE customer_id = 3;
UPDATE customers SET address_line_1 = '101 Cedar Ln' WHERE customer_id = 4;
UPDATE customers SET city = 'Houston' WHERE customer_id = 4;
UPDATE customers SET zip_code = '77001' WHERE customer_id = 4;
UPDATE customers SET address_line_1 = '202 Birch Dr' WHERE customer_id = 5;
UPDATE customers SET city = 'Phoenix' WHERE customer_id = 5;
UPDATE customers SET zip_code = '85001' WHERE customer_id = 5;
UPDATE customers SET address_line_1 = '303 Elm St' WHERE customer_id = 6;
UPDATE customers SET city = 'Philadelphia' WHERE customer_id = 6;
UPDATE customers SET zip_code = '19101' WHERE customer_id = 6;
UPDATE customers SET address_line_1 = '404 Willow Way' WHERE customer_id = 7;
UPDATE customers SET city = 'San Antonio' WHERE customer_id = 7;
UPDATE customers SET zip_code = '78201' WHERE customer_id = 7;
UPDATE customers SET address_line_1 = '505 Aspen Ct' WHERE customer_id = 8;
UPDATE customers SET city = 'San Diego' WHERE customer_id = 8;
UPDATE customers SET zip_code = '92101' WHERE customer_id = 8;
UPDATE customers SET address_line_1 = '606 Spruce Pl' WHERE customer_id = 9;
UPDATE customers SET city = 'Dallas' WHERE customer_id = 9;
UPDATE customers SET zip_code = '75201' WHERE customer_id = 9;
UPDATE customers SET address_line_1 = '707 Walnut Ter' WHERE customer_id = 10;
UPDATE customers SET city = 'San Jose' WHERE customer_id = 10;
UPDATE customers SET zip_code = '95101' WHERE customer_id = 10;
UPDATE customers SET address_line_1 = '808 Poplar Blvd' WHERE customer_id = 11;
UPDATE customers SET city = 'Austin' WHERE customer_id = 11;
UPDATE customers SET zip_code = '73301' WHERE customer_id = 11;
UPDATE customers SET address_line_1 = '909 Ash Dr' WHERE customer_id = 12;
UPDATE customers SET city = 'Jacksonville' WHERE customer_id = 12;
UPDATE customers SET zip_code = '32201' WHERE customer_id = 12;
UPDATE customers SET address_line_1 = '111 Cherry Ln' WHERE customer_id = 13;
UPDATE customers SET city = 'Fort Worth' WHERE customer_id = 13;
UPDATE customers SET zip_code = '76101' WHERE customer_id = 13;
UPDATE customers SET address_line_1 = '222 Holly St' WHERE customer_id = 14;
UPDATE customers SET city = 'Columbus' WHERE customer_id = 14;
UPDATE customers SET zip_code = '43201' WHERE customer_id = 14;
UPDATE customers SET address_line_1 = '333 Ivy Blvd' WHERE customer_id = 15;
UPDATE customers SET city = 'Charlotte' WHERE customer_id = 15;
UPDATE customers SET zip_code = '28201' WHERE customer_id = 15;
UPDATE customers SET address_line_1 = '444 Oak St' WHERE customer_id = 16;
UPDATE customers SET city = 'San Francisco' WHERE customer_id = 16;
UPDATE customers SET zip_code = '94101' WHERE customer_id = 16;
UPDATE customers SET loyalty_points = loyalty_points + 5 WHERE customer_id > 0;
UPDATE orders SET tracking_number = 'TRK-' || (order_id + 1000)::text WHERE order_id > 0;
UPDATE products SET category = 'Office' WHERE product_id IN (1, 3, 5, 7, 9);
UPDATE products SET category = 'Electronics' WHERE product_id IN (2, 4, 6, 8, 10);
UPDATE products SET category = 'Other' WHERE category IS NULL;
UPDATE orders SET notes = 'Fragile item' WHERE status = 'shipped';
UPDATE orders SET notes = 'Priority shipping' WHERE status = 'processing';
UPDATE orders SET notes = 'Customer request' WHERE status = 'pending';
COMMIT;